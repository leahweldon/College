
# STU22004 – Applied Probability I

Coursework completed for **STU22004 – Applied Probability I** during Year 2 of Computer Science at **Trinity College Dublin**.

## Overview

This module developed practical skills in applied probability, statistical modelling and computational simulation, using mathematical analysis, Microsoft Excel and R to investigate random processes and probabilistic outcomes.

The coursework explores probability distributions, random variables, expected values, variance, independent events and Monte Carlo methods. Laboratory exercises apply these concepts through spreadsheet-based calculations, while a collaborative group project investigates probability problems using analytical reasoning and simulation.

The repository contains three laboratory workbooks and a group-project report, alongside the R implementation and mathematical workings for my individual contribution.

## Topics Covered

- Probability theory and statistical modelling
- Discrete random variables and probability distributions
- Expected values, variance and standard deviation
- Independence, conditional probability and random events
- Probability calculations and data analysis using Excel
- Monte Carlo simulation and repeated random experiments
- Bernoulli trials and fair-coin processes
- Random walks and absorbing boundary conditions
- Gambler's ruin and probability of eventual success
- Simulation-based estimation and comparison with analytical results
- Random sampling and computational experimentation
- Interpretation of simulation outcomes and statistical estimates

## Technology

- **Languages:** R
- **Tools:** Microsoft Excel and RStudio
- **Testing and Analysis:** Spreadsheet calculations, Monte Carlo experiments and analytical probability calculations
- **Techniques:** Random sampling, simulation, statistical estimation and mathematical modelling

## Repository Contents

### Laboratory Exercises

| Lab | Workbook | Focus |
|---|---|---|
| 1 – Applied Probability | [`Applied-Probability-Lab-1.xlsx`](Labs/Lab-01/Applied-Probability-Lab-1.xlsx) | Spreadsheet-based probability calculations and analysis |
| 2 – Applied Probability | [`ST2004_lab2.xlsx`](Labs/Lab-02/ST2004_lab2.xlsx) | Applied probability exercises and numerical calculations |
| 3 – Applied Probability | [`ST2004_lab3.xlsx`](Labs/Lab-03/ST2004_lab3.xlsx) | Probability modelling and spreadsheet-based problem solving |

### Group Project – Monte Carlo Simulation

The group project investigated four probability problems through mathematical analysis and computational experimentation:

1. **Dice-roll simulation:** Estimating the number of rolls required to observe every possible outcome.
2. **Matching events in shuffled cards:** Studying the distribution of positional matches in a randomly ordered deck.
3. **Gambler's ruin:** Estimating the probability of reaching a target balance or ending a game within a specified number of coin flips.
4. **Coin-tossing strategies:** Analysing competing sequences of heads and tails and their associated winning probabilities.

The project was completed collaboratively, with individual responsibility for different questions.

| Resource | Files | Description |
|---|---|---|
| Group Report | [`ST2004-Group-Report.pdf`](Group-Project/ST2004-Group-Report.pdf) | Complete collaborative report containing mathematical derivations, R simulations, results and individual author attribution |
| Question 3 – R Simulation | [`Gamblers-Ruin-Simulation.R`](Group-Project/Question-03/Gamblers-Ruin-Simulation.R) | My Monte Carlo implementation of the gambler's ruin experiment |
| Question 3 – Mathematical Analysis | [`Question-3-Working.docx`](Group-Project/Question-03/Question-3-Working.docx) | Supporting mathematical reasoning and written analysis for my assigned question |

#### Individual Contribution - Gambler's Ruin

My contribution focused on a fair-coin gambling process in which a player begins with $20 and wins or loses $10 per flip, continuing until their balance reaches either $0 or $100.

The investigation combined mathematical reasoning with an R-based Monte Carlo simulation to estimate:

- The probability of eventually reaching the $100 target.
- The probability of the game terminating within ten coin flips.

The theoretical probability of reaching the target is 0.2. The original simulation used 100,000 repeated games to estimate the relevant probabilities and compare the results with mathematical expectations.

The original coursework implementation and written analysis are preserved in the [`Question-03/`](Group-Project/Question-03/) directory.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** STU22004 – Applied Probability I  
**Academic Year:** 2022–2023  
**Year:** 2

## Archive Note

The laboratory workbooks and group-project materials are retained as part of the original coursework archive. The group report credits the individual contributors, and the separate Question 3 files identify my own work.

---

> This repository is maintained as a personal academic archive. The coursework reflects the concepts studied and implementations developed during the module.
