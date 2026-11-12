//1. Method to check if 'pre' is a prefix of 'str'
method isPrefix(pre: string, str: string) returns (res:bool)
{
     if pre == ""{                               //empty string always a prefix
          res := true;
     }
     else if |pre| > |str| {                     //if pre longer than str, cannot be a prefix
          res := false;
     }
     else {                                      // then check if first part of str matches pre
          res := str[0..|pre|] == pre;
     }

     }

//2. Method to check if 'str' contains 'sub'
method isSubstring(sub: string, str: string) returns (res: bool)
{
    res := false;  // init result to false
    var i := 0;    //start iterating over 'str'

    while i <= |str| - |sub|                  // loop through 'str' until remaining part shorter than 'sub'
    {
        var isPref := isPrefix(sub, str[i..]);          // store the result of calling 'isPrefix'

        if isPref {                                    // check if 'sub' is a prefix of substring starting at index i
            res := true;  // if a match is found, set the result to true
            return;       
        }
        i := i + 1;  // move to next index
    }
}

//3. Method to check if str1 and str2 have a common substring of length k
method haveCommonKSubstring(k: nat, str1: string, str2: string) returns(found: bool){
     found := false;          //initialise found to false
     var i := 0;              // iterating over str1

     while i <= |str1| - k    // loop through str1 and check all substrings of length 'k'
     {
          var subStr := str1[i..i+k];  // extract the substring
          var isSub := isSubstring(subStr, str2);  // check if it is a substring

          if isSub{    // check if said substring exists in str2
               found := true;           
               return;
          }
          i := i +1;   //increment index
     }
}


// 4. Method to find length of longest common substring of str1 and str2
method maxCommonSubstringLength(str1: string, str2: string) returns (len:nat){
     len:= 0; //init len to zero (common substring of length 0 always exists)
     var k :=1; // next check with substring of length 1

     while k <= |str1| && k <= |str2|{       // loop through all possible substring lengths up to length of str1 AND str2
          var commKsub := haveCommonKSubstring(k, str1, str2);

          if commKsub{
                    len :=k;

          }
          k := k +1;
     }
}

