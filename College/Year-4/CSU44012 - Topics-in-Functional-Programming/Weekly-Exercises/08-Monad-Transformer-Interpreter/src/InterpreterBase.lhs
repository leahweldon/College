> {-# LANGUAGE MultiParamTypeClasses, TypeSynonymInstances, FlexibleInstances #-}

> module InterpreterBase (
>     Val(..),
>     Expr(..),
>     Statement(..),
>     eval,
>     exec,
>     runRun,
>     exampleProgram
> ) where

> import Prelude hiding (lookup)
> import qualified Data.Map as Map
> import Control.Monad.Identity
> import Control.Monad.Except
> import Control.Monad.Reader
> import Control.Monad.State
> import Control.Monad.Writer

{-------------------------------------------------------------------}
{- The pure expression language                                    -}
{-------------------------------------------------------------------}

> data Val = I Int | B Bool
>            deriving (Eq, Show)

> data Expr = Const Val
>      | Add Expr Expr | Sub Expr Expr  | Mul Expr Expr | Div Expr Expr
>      | And Expr Expr | Or Expr Expr | Not Expr 
>      | Eq Expr Expr | Gt Expr Expr | Lt Expr Expr
>      | Var String
>    deriving (Eq, Show)

> type Name = String 
> type Env = Map.Map Name Val
> type Store = Map.Map Name Val

> type Eval a = ReaderT Env (ExceptT String Identity) a
> type Run a = ReaderT Env (ExceptT String (StateT Store (WriterT [String] Identity))) a

> runEval :: Env -> Eval a -> Either String a
> runEval env ex = runIdentity (runExceptT (runReaderT ex env))

> runRun :: Env -> Store -> Run a -> ((Either String a, Store), [String])
> runRun env store run = runIdentity $ runWriterT $ runStateT (runExceptT (runReaderT run env)) store

> lookupVar :: Name -> Run Val
> lookupVar name = do
>     store <- get
>     case Map.lookup name store of
>         Just val -> return val
>         Nothing -> throwError ("Unknown variable: " ++ name)

{-------------------------------------------------------------------}
{- Expression evaluation functions                                 -}
{-------------------------------------------------------------------}

> evali :: (Int -> Int -> Int) -> Expr -> Expr -> Run Val
> evali op e0 e1 = do
>     e0' <- eval e0
>     e1' <- eval e1
>     case (e0', e1') of
>         (I i0, I i1) -> return $ I (i0 `op` i1)
>         _ -> throwError "Type error in arithmetic expression"

> evalb :: (Bool -> Bool -> Bool) -> Expr -> Expr -> Run Val
> evalb op e0 e1 = do
>     e0' <- eval e0
>     e1' <- eval e1
>     case (e0', e1') of
>         (B b0, B b1) -> return $ B (b0 `op` b1)
>         _ -> throwError "Type error in boolean expression"

> evalib :: (Int -> Int -> Bool) -> Expr -> Expr -> Run Val
> evalib op e0 e1 = do
>     e0' <- eval e0
>     e1' <- eval e1
>     case (e0', e1') of
>         (I i0, I i1) -> return $ B (i0 `op` i1)
>         _ -> throwError "Type error in arithmetic-to-boolean operation"

> eval :: Expr -> Run Val
> eval (Const v) = return v
> eval (Add e0 e1) = evali (+) e0 e1
> eval (Sub e0 e1) = evali (-) e0 e1
> eval (Mul e0 e1) = evali (*) e0 e1
> eval (Div e0 e1) = evali div e0 e1
> eval (And e0 e1) = evalb (&&) e0 e1
> eval (Or e0 e1) = evalb (||) e0 e1
> eval (Not e0) = do
>     e0' <- eval e0
>     case e0' of
>         B b -> return $ B (not b)
>         _ -> throwError "Type error in Not operation"
> eval (Eq e0 e1) = evalib (==) e0 e1
> eval (Gt e0 e1) = evalib (>) e0 e1
> eval (Lt e0 e1) = evalib (<) e0 e1
> eval (Var name) = lookupVar name

{-------------------------------------------------------------------}
{- Statement execution functions                                   -}
{-------------------------------------------------------------------}

> data Statement
>     = Assign Name Expr
>     | If Expr Statement Statement
>     | While Expr Statement
>     | Print Expr
>     | Seq Statement Statement
>     | Try Statement Statement
>     | Pass
>     deriving (Eq, Show)

> exec :: Statement -> Run ()
> exec (Assign name expr) = do
>     val <- eval expr
>     modify (\st -> Map.insert name val st)
>     tell ["Assign: " ++ name ++ " = " ++ show val]

> exec (If cond thenStmt elseStmt) = do
>     val <- eval cond
>     case val of
>         B True -> do
>             tell ["If: condition True"]
>             exec thenStmt
>         B False -> do
>             tell ["If: condition False"]
>             exec elseStmt
>         _ -> throwError "Condition must be a boolean"

> exec (While cond body) = do
>     val <- eval cond
>     case val of
>         B True -> do
>             tell ["While: condition True"]
>             exec body
>             exec (While cond body)
>         B False -> tell ["While: condition False"]
>         _ -> throwError "Condition must be a boolean"

> exec (Print expr) = do
>     val <- eval expr
>     tell ["Print: " ++ show val]

> exec (Seq stmt1 stmt2) = do
>     exec stmt1
>     exec stmt2

> exec (Try stmt1 stmt2) = do
>     result <- catchError (exec stmt1 >> return True) (const (return False))
>     if result then tell ["Try: succeeded"] else do
>         tell ["Try: failed"]
>         exec stmt2

> exec Pass = tell ["Pass"]

{-------------------------------------------------------------------}
{- Example Program                                                 -}
{-------------------------------------------------------------------}

> exampleProgram :: Statement
> exampleProgram =
>     Seq
>         (Assign "x" (Const (I 10)))
>         (Seq
>             (While (Gt (Var "x") (Const (I 0)))
>                 (Seq
>                     (Print (Var "x"))
>                     (Assign "x" (Sub (Var "x") (Const (I 1))))
>                 )
>             )
>             (Print (Const (B True)))
>         )
