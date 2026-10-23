n_stay <- 0 # Initializing stay to be 0
n_switch <- 0 # Initializing switch to be 0
n_randomswitch <- 0 # Initializing random switch to be 0

for ( i in 1:100) { # Creating a for loop to conduct 100 games
  door <- c(1,2,3)  # Creating a vector named door that contains the numbers 1, 2 and 3

  cardoor <- sample(door,1) # Selecting a random door to have the	car behind it
  choice <- sample(door,1) # Randomly selecting the contestants choice of door 
  goatdoors <- setdiff(door, cardoor) # Creating a new vector that holds the values corresponding to goats 
  reveal_options <- setdiff(goatdoors, choice) # Identifying the options we have for the reveal 
  if (choice == cardoor) { # If the contestants chooses the car door
    reveal <- sample(reveal_options,1) # Reveal one of the options
  } else { # if choice isn't the car door
    reveal <- reveal_options # Then reveal the options
  }
  remaining_doors <-setdiff(door, reveal) # A vector that identifies the two remaining unrevealed doors
  newchoice <- setdiff(remaining_doors, choice) #A variable  that records the final choice of door if the contestant switches
  randomchoice <- sample(remaining_doors, 1) #
  
  if(randomchoice == cardoor){ #If the random choice picks the car door
    n_randomswitch <- n_randomswitch + 1 # Then add one to the random switch counter
  }
  if (choice == cardoor) { # If the choice is the car door
    n_stay <- n_stay + 1 # Then add one to the stay counter
  }
  
  if (newchoice == cardoor) { # If the new choice is now the car door
    n_switch <- n_switch + 1 # Then add one to the switch counter
  }
}
print(n_stay/100) # This prints the probability of the contestant staying 
print(n_switch/100) # This prints the probability of the contestant switching
print(n_randomswitch/100) # This prints the probability of the contestant randomly switching

