#Reading in the csv file Lab1.csv using code
Lab1<-read.csv(file="Lab1.csv", header=TRUE)
Lab1_false<-read.csv(file="Lab1.csv", header=FALSE)

#See summary statistics for the variable EARN
summary(Lab1$EARN)

#See frequencies of the variable Job.class
table(Lab1$`Job class`) 

#See a three-way cross-tabulation of the proportions of variables Educ, Gender and Job.Class
ftable(Lab1$EDUC, Lab1$Gender, Lab1$`Job class`)

# A basic histogram of the variable EARN
hist(Lab1$EARN) 

# A basic boxplot of the variable EARN by EDUC
boxplot(Lab1$EARN~Lab1$EDUC) 

#A new variable AGE_500 that is equal to Age divided by 500
Lab1$AGE_500 = Lab1$AGE/500

#A scatter plot with AGE_500 on the x-axis and EARN on the y-axis
plot(Lab1$AGE_500, Lab1$EARN) 
