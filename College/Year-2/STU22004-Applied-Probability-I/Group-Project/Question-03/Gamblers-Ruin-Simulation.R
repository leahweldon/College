winInTenFlips = 0  # Setting all value to 0
numberOfWins = 0
probabilityOfWinning = 0
probabilityOfWinningInTen = 0

for ( i in 1:100000) {  # We had to chose the number of times we want flip the coin, the higher the number the more accurate the result will be
  initial = 20   # The initial amount of money we begin with
  count = 0  # A counter to keep track of how many flips of the coin have been made regardless of if we land on heads or tails
  while (initial > 0 && initial < 100)  # While the amount of money we have is less than 0 and less that 100, (the amount we aim to get) we flip the coin
  {
    flip = rbinom(1, 1, 0.5)   # rbinom function is used to simulate a series of Bernoulli trials and return the results, we only want the coin to be 
                               # flipped once, have the values 0-1 (1 denoting a win and 0 a lose) and a 0.5 chance of either occurring making it a fair coin
    count = count + 1          # A coin has been flipped so we must add 1 to our counter to keep track of the number of total flips 
    if (flip == 1)      # If we get the result 1, it symbolizes landing on a head, hence we win that coin flip
    {
      initial = initial + 10 # We add $10 to our initial value of money
    }
    else if (flip == 0) # If we get the result 0, it symbolizes landing on a tails, hence we lose that coin flip
    {
    initial = initial - 10 # We subtract $10 from our initial value of money
    }
  }
  if ( count <= 10)   # We are testing to see the probability the game ends in 10 flips, hence we are checking to see if counter if below or equal to 10
  {
   winInTenFlips = winInTenFlips + 1 # If we are less than or equal to 10 flips of the coin then we add 1 
  }
  if ( initial == 100)  # if our initial value is equal to 100 we have won 
  {
   numberOfWins = numberOfWins + 1
  }
}
# Now we must check our win rate probability overall
probabilityOfWinning = numberOfWins/100000 # To find our probability of winning we divide our number of wins be how many times we flipped the coin, in this case 100000

# Now we can check to see the probability the game ends within 10 flips of the coin
probabilityOfWinningInTen = winInTenFlips/100000

#Results
print(probabilityOfWinning)
print(probabilityOfWinningInTen)

