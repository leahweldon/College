# Code for (a)(i) Data Visualization:
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

# View first few rows to confirm data is loaded correctly
print("First few rows of the dataset:")
print(df.head())


# Extract features and target values
X1 = df.iloc[:, 0]  # First feature (Feature 1 - x-axis)
X2 = df.iloc[:, 1]  # Second feature (Feature 2 - y-axis)
X = np.column_stack((X1, X2))  # Combine the two features into a matrix
y = df.iloc[:, 2]   # Target values (±1)


# Visualise data with a 2D scatter plot
plt.figure(figsize=(8, 6))


# Plot points 
plt.scatter(X1[y == 1], X2[y == 1], color='blue', marker='+', label='Target = +1')
plt.scatter(X1[y == -1], X2[y == -1], color='red', marker='o', label='Target = -1')


# Adding labels, title, and legend
plt.xlabel('Feature 1 (X1)')
plt.ylabel('Feature 2 (X2)')
plt.title('2D Scatter Plot of Features with Target Labels')
plt.legend(loc='upper right')


plt.show()


#  Code for (a) (ii) Logistic Regression Model:
import pandas as pd
from sklearn.linear_model import LogisticRegression

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

# Defining features and target
X1 = df.iloc[:, 0]
X2 = df.iloc[:, 1]
X = pd.DataFrame({'X1': X1, 'X2': X2})
y = df.iloc[:, 2]

# Training the logistic regression model
model = LogisticRegression()
model.fit(X, y)

# Output 
print(f"Intercept: {model.intercept_}")
print(f"Coefficients: {model.coef_}")



#  Code for (a) (iii) Logistic Regression Predictions and Decision Boundary
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from sklearn.linear_model import LogisticRegression


df = pd.read_csv('week2_dataset.csv', header=None, comment='#')


X1 = df.iloc[:, 0]
X2 = df.iloc[:, 1]
X = np.column_stack((X1, X2))
y = df.iloc[:, 2]


# Training logistic regression model
model = LogisticRegression()
model.fit(X, y)


# Getting model parameters
intercept = model.intercept_[0]
coefficients = model.coef_[0]


# Predicting target values
y_pred = model.predict(X)


# Plot data
plt.scatter(X1[y == 1], X2[y == 1], color='orange', marker='o', label='Target = +1')
plt.scatter(X1[y == -1], X2[y == -1], color='red', marker='o', label='Target = -1')
plt.scatter(X1[y_pred == 1], X2[y_pred == 1], color='green', marker='x', label='Predicted = +1')
plt.scatter(X1[y_pred == -1], X2[y_pred == -1], color='purple', marker='x', label='Predicted = -1')


# Plot decision boundary
x_values = np.linspace(min(X1), max(X1), 100)
decision_boundary = -(intercept + coefficients[0] * x_values) / coefficients[1]
plt.plot(x_values, decision_boundary, color='black', linestyle='--', label='Decision Boundary')


# Finalise plot
plt.xlabel('Feature 1 (X1)')
plt.ylabel('Feature 2 (X2)')
plt.legend(loc='best')
plt.title('Logistic Regression: Predictions and Decision Boundary')
plt.show()


#  Code for (b) (i): Linear SVM Classifiers for Different Penalty Values
import pandas as pd
import numpy as np
from sklearn.svm import LinearSVC

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

# Extracting features and target
X1 = df.iloc[:, 0]
X2 = df.iloc[:, 1]
X = np.column_stack((X1, X2))
y = df.iloc[:, 2]

# Defining C values to test
C_values = [0.001, 1, 100]

# Training and storing models
for C in C_values:
    svm_model = LinearSVC(C=C, max_iter=10000)
    svm_model.fit(X, y)
    
    # Output
    print(f"SVM with C={C}:")
    print(f"Intercept: {svm_model.intercept_}")
    print(f"Coefficients: {svm_model.coef_}")


#  Code for (b) (ii): Predictions and Decision Boundaries for Different C Values
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from sklearn.svm import LinearSVC

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

# Extracting features and target values
X1 = df.iloc[:, 0]  # Feature 1
X2 = df.iloc[:, 1]  # Feature 2
X = np.column_stack((X1, X2))
y = df.iloc[:, 2]   # Target values

# Defining C values
C_values = [0.001, 1, 100]
models = {}

# Training and storing models for different values of C
for C in C_values:
    svm_model = LinearSVC(C=C, max_iter=10000)
    svm_model.fit(X, y)
    models[C] = svm_model

# Plot actual and predicted values for each C
for C in C_values:
    model = models[C]
    y_pred = model.predict(X)
    
    plt.figure(figsize=(8, 6))

    # Plot values
    plt.scatter(X1[y == 1], X2[y == 1], color='blue', marker='o', s=50, label='Actual +1')
    plt.scatter(X1[y == -1], X2[y == -1], color='red', marker='s', s=50, label='Actual -1')
    plt.scatter(X1[y_pred == 1], X2[y_pred == 1], color='green', marker='x', s=100, label='Predicted +1')
    plt.scatter(X1[y_pred == -1], X2[y_pred == -1], color='purple', marker='x', s=100, label='Predicted -1')

    # Plot decision boundary
    x_values = np.linspace(min(X1), max(X1), 100)
    decision_boundary = -(model.intercept_[0] + model.coef_[0][0] * x_values) / model.coef_[0][1]
    plt.plot(x_values, decision_boundary, color='black', linestyle='--', linewidth=2, label='Decision Boundary')

    # Labels and legend
    plt.title(f'SVM Predictions and Decision Boundary (C = {C})')
    plt.xlabel('Feature 1 (X1)')
    plt.ylabel('Feature 2 (X2)')
    plt.legend(loc='best')
    plt.show()

#  Code for (c) (i): Logistic Regression with Additional Features
import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

# Extracting features and target values
X1 = df.iloc[:, 0]  # Feature 1
X2 = df.iloc[:, 1]  # Feature 2
y = df.iloc[:, 2]   # Target values

# Creating additional features - squares of the original features
X1_squared = X1**2
X2_squared = X2**2

# Combining original features with the new
X = np.column_stack((X1, X2, X1_squared, X2_squared))

# Training model
model = LogisticRegression()
model.fit(X, y)

# Output 
intercept = model.intercept_[0]
coefficients = model.coef_[0]

print(f"Intercept: {intercept}")
print(f"Coefficients: {coefficients}")

#  Code for (c) (ii): Predictions with Additional Features 
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.linear_model import LogisticRegression

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

# Extracting features and target values
X1 = df.iloc[:, 0]  # Feature 1
X2 = df.iloc[:, 1]  # Feature 2
y = df.iloc[:, 2]   # Target values

# Create additional features
X1_squared = X1**2
X2_squared = X2**2

# Combine 
X = np.column_stack((X1, X2, X1_squared, X2_squared))

# Train model
model = LogisticRegression()
model.fit(X, y)

# Predic target values
y_pred = model.predict(X)

# Plot values
plt.figure(figsize=(8, 6))
plt.scatter(X1[y == 1], X2[y == 1], color='blue', marker='o', label='Actual +1')
plt.scatter(X1[y == -1], X2[y == -1], color='red', marker='s', label='Actual -1')
plt.scatter(X1[y_pred == 1], X2[y_pred == 1], color='green', marker='x', label='Predicted +1')
plt.scatter(X1[y_pred == -1], X2[y_pred == -1], color='purple', marker='d', label='Predicted -1')

plt.xlabel('Feature 1 (X1)')
plt.ylabel('Feature 2 (X2)')
plt.title('Predictions with Additional Features (X1, X2 Squared)')
plt.legend(loc='best')
plt.show()

# Code for (c) (iii): Comparison with Baseline Predictor
import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression
import matplotlib.pyplot as plt

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

# Extracting features and target values
X1 = df.iloc[:, 0]  # Feature 1
X2 = df.iloc[:, 1]  # Feature 2
y = df.iloc[:, 2]   # Target values

# Create additional features
X1_squared = X1**2
X2_squared = X2**2

# Combine 
X = np.column_stack((X1, X2, X1_squared, X2_squared))

# Train model
model = LogisticRegression()
model.fit(X, y)

# Predict target values
y_pred = model.predict(X)

# Calculating accuracy of logistic regression model
model_accuracy = np.mean(y_pred == y)
print(f"Logistic Regression Model Accuracy: {model_accuracy:.2f}")

# Determining the most common class in the target values
most_common_class = y.mode()[0]

# Create a baseline predictor that predicts the most common class for all instances
y_baseline_pred = np.full_like(y, most_common_class)

# Calculate accuracy of baseline predictor
baseline_accuracy = np.mean(y_baseline_pred == y)
print(f"Baseline Accuracy (most common class = {most_common_class}): {baseline_accuracy:.2f}")

# Plot values
plt.figure(figsize=(8, 6))
plt.scatter(X1[y == 1], X2[y == 1], color='blue', marker='o', label='Actual +1')
plt.scatter(X1[y == -1], X2[y == -1], color='red', marker='s', label='Actual -1')
plt.scatter(X1[y_pred == 1], X2[y_pred == 1], color='green', marker='x', label='Predicted +1')
plt.scatter(X1[y_pred == -1], X2[y_pred == -1], color='purple', marker='d', label='Predicted -1')

plt.xlabel('Feature 1 (X1)')
plt.ylabel('Feature 2 (X2)')
plt.title('Logistic Regression Predictions with Additional Features (X1, X2 Squared)')
plt.legend(loc='best')
plt.show()

# Code for (c) (iv): Plotting the Classifier Decision Boundary
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.linear_model import LogisticRegression

df = pd.read_csv('week2_dataset.csv', header=None, comment='#')

X1 = df.iloc[:, 0].values  
X2 = df.iloc[:, 1].values 
y = df.iloc[:, 2].values 

print(X1.shape)
print(X2.shape)
print(y.shape)

# Create additional features 
X1_squared = X1**2
X2_squared = X2**2

# Combine
X = np.column_stack((X1, X2, X1_squared, X2_squared))

# Train model
model = LogisticRegression()
model.fit(X, y)

y_pred = model.predict(X)

# Coefficients from trained model
theta_0 = model.intercept_[0]
theta_1, theta_2, theta_3, theta_4 = model.coef_[0]

# Define the decision boundary by solving quadratic equation
def decision_boundary(X1):
    # Solve for X2 using the quadratic formula
    A = theta_4
    B = theta_2
    C = theta_0 + theta_1 * X1 + theta_3 * (X1 ** 2)
    
    discriminant = B**2 - 4 * A * C
    if discriminant >= 0:
        X2_pos = (-B + np.sqrt(discriminant)) / (2 * A)
        X2_neg = (-B - np.sqrt(discriminant)) / (2 * A)
        return X2_pos, X2_neg
    else:
        return np.nan, np.nan

# Generate values for X1
X1_vals = np.linspace(X1.min(), X1.max(), 500)
X2_pos_vals = []
X2_neg_vals = []

# Calculate X2 values
for X1_val in X1_vals:
    X2_pos, X2_neg = decision_boundary(X1_val)
    X2_pos_vals.append(X2_pos)
    X2_neg_vals.append(X2_neg)

# Convert to numpy arrays 
X2_pos_vals = np.array(X2_pos_vals)
X2_neg_vals = np.array(X2_neg_vals)

# Plot 
plt.figure(figsize=(8, 6))
plt.scatter(X1[y == 1], X2[y == 1], color='blue', marker='o', label='Actual +1')
plt.scatter(X1[y == -1], X2[y == -1], color='red', marker='s', label='Actual -1')
plt.scatter(X1[y_pred == 1], X2[y_pred == 1], color='green', marker='x', label='Predicted +1')
plt.scatter(X1[y_pred == -1], X2[y_pred == -1], color='purple', marker='d', label='Predicted -1')

# Plot decision boundary
plt.plot(X1_vals, X2_pos_vals, 'k--', label='Decision Boundary (+)')
plt.plot(X1_vals, X2_neg_vals, 'k--', label='Decision Boundary (-)')

# Restrict the y-axis to focus on the actual data
plt.ylim(-1, 1)

plt.xlabel('Feature 1 (X1)')
plt.ylabel('Feature 2 (X2)')
plt.title('Logistic Regression Decision Boundary with Additional Features')
plt.legend(loc='best')
plt.show()
