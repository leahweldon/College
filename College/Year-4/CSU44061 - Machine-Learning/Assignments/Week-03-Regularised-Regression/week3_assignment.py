# Code for (i)(a) Visualising the Dataset Using a 3D Scatter Plot
import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D

# Load dataset
data = np.loadtxt('week3.csv', delimiter=',', skiprows=1)
X = data[:, :2]  # First two columns are features
y = data[:, 2]   # Third column is target

# Plot 3D scatter plot
fig = plt.figure()
ax = fig.add_subplot(111, projection='3d')

# Scatter plot
ax.scatter(X[:, 0], X[:, 1], y)

ax.set_xlabel('Feature 1')
ax.set_ylabel('Feature 2')
ax.set_zlabel('Target')
plt.show()

# Code for (i)(b) Training Lasso Regression Models with Polynomial Features
import numpy as np
from sklearn.preprocessing import PolynomialFeatures
from sklearn.linear_model import Lasso
import matplotlib.pyplot as plt

# Load dataset
data = np.loadtxt('week3.csv', delimiter=',', skiprows=1)
X = data[:, :2]  # First two columns as features
y = data[:, 2]   # Third column as the target

# Add polynomial features up to degree 5
poly = PolynomialFeatures(degree=5)
X_poly = poly.fit_transform(X)  # Generate all polynomial combinations of the two features up to degree 5

# Train Lasso regression models for different values of C (converted to alpha)
C_values = [0.1, 1, 10, 100, 1000]  # Range of C values to try
alphas = [1/(2*C) for C in C_values]  # Convert C values to sklearn's alpha

# Store model parameters for each C value
lasso_models = {}

# Train and store models
for alpha, C in zip(alphas, C_values):
    model = Lasso(alpha=alpha, max_iter=10000)
    model.fit(X_poly, y)
    lasso_models[C] = model

    # Print parameters
    print(f"\nModel parameters for C = {C} (alpha = {alpha}):")
    for i, coef in enumerate(model.coef_):
        feature_name = poly.get_feature_names_out()[i]
        print(f"  {feature_name}: {coef}")

#Code for (i)(c) Lasso Model Predictions on a Grid of Feature Values
import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D
from sklearn.preprocessing import PolynomialFeatures
from sklearn.linear_model import Lasso

data = np.loadtxt('week3.csv', delimiter=',', skiprows=1)
X = data[:, :2]  # First two columns as features
y = data[:, 2]   # Third column as the target

# Adding polynomial features up to degree 5
poly = PolynomialFeatures(degree=5)
X_poly = poly.fit_transform(X)

# Range of C values
C_values = [10, 100, 1000]
alphas = [1/(2*C) for C in C_values]

# Train Lasso models
lasso_models = {}
for alpha, C in zip(alphas, C_values):
    model = Lasso(alpha=alpha, max_iter=10000)
    model.fit(X_poly, y)
    lasso_models[C] = model

# Generate predictions on a grid of feature values
grid = np.linspace(-1.5, 1.5, 100)  
Xtest = np.array([[i, j] for i in grid for j in grid])
Xtest_poly = poly.transform(Xtest)  

# Plot predictions for each value of C and compare with training data
fig = plt.figure(figsize=(12, 10))

for idx, C in enumerate(C_values, 1):
    ax = fig.add_subplot(2, 2, idx, projection='3d')

    # Generate predictions
    ypred = lasso_models[C].predict(Xtest_poly)

    # Plot predicted surface
    Xtest_grid = Xtest[:, 0].reshape(100, 100)
    Ytest_grid = Xtest[:, 1].reshape(100, 100)
    Ztest_grid = ypred.reshape(100, 100)

    ax.plot_surface(Xtest_grid, Ytest_grid, Ztest_grid, color='blue', alpha=0.5)

    # Scatter plot of training data
    ax.scatter(X[:, 0], X[:, 1], y, color='red', label='Training data')

    ax.set_title(f'Lasso Predictions for C = {C}')
    ax.set_xlabel('Feature 1')
    ax.set_ylabel('Feature 2')
    ax.set_zlabel('Target')

plt.tight_layout()
plt.show()

# Code for (i)(d) Managing the Trade-off Between Underfitting and Overfitting
import numpy as np
from sklearn.preprocessing import PolynomialFeatures
from sklearn.linear_model import Lasso
from sklearn.metrics import mean_squared_error
import matplotlib.pyplot as plt

# Load dataset
data = np.loadtxt('week3.csv', delimiter=',', skiprows=1)
X = data[:, :2]  # First two columns as features
y = data[:, 2]   # Third column is the target

# Adding polynomial features up to degree 5
poly = PolynomialFeatures(degree=5)
X_poly = poly.fit_transform(X)

# Range of C values
C_values = [10, 100, 1000]  # These are the C values we are testing

# Train Lasso models
lasso_models = {}
for C in C_values:
    alpha = 1 / (2 * C)
    model = Lasso(alpha=alpha, max_iter=10000)
    model.fit(X_poly, y)
    lasso_models[C] = model

# Calculate RMSE for each model
rmse_values = {}
for C in C_values:
    y_pred = lasso_models[C].predict(X_poly)
    rmse = np.sqrt(mean_squared_error(y, y_pred))
    rmse_values[C] = rmse
    print(f"RMSE for C = {C}: {rmse}")

# Plotting RMSE vs C
plt.figure()
plt.plot(C_values, list(rmse_values.values()), marker='o')
plt.xscale('log')
plt.xlabel('C (log scale)')
plt.ylabel('RMSE')
plt.title('RMSE vs C')
plt.show()
# Code for (i)(e) Ridge Regression and Comparison with Lasso Regression
import numpy as np
import matplotlib.pyplot as plt
from mpl_toolkits.mplot3d import Axes3D
from sklearn.preprocessing import PolynomialFeatures
from sklearn.linear_model import Ridge

# Load dataset
data = np.loadtxt('week3.csv', delimiter=',', skiprows=1)
X = data[:, :2]  # First two columns as features
y = data[:, 2]   # Third column is the target

# Adding polynomial features up to degree 5
poly = PolynomialFeatures(degree=5)
X_poly = poly.fit_transform(X)

# Range of C values
C_values = [10, 100, 1000]

# Train Ridge Regression models
ridge_models = {}
for C in C_values:
    model = Ridge(alpha=1/(2*C), max_iter=10000)
    model.fit(X_poly, y)
    ridge_models[C] = model

    # Print model parameters for each C value
    print(f"\nRidge Regression model parameters for C = {C}:")
    for i, coef in enumerate(model.coef_):
        feature_name = poly.get_feature_names_out()[i]
        print(f"  {feature_name}: {coef}")

# Generate predictions on a grid of feature values
grid = np.linspace(-1.5, 1.5, 100)  # Grid beyond the range of the dataset features
Xtest = np.array([[i, j] for i in grid for j in grid])
Xtest_poly = poly.transform(Xtest)  # Transform grid points with polynomial features

# Plot predictions 
fig = plt.figure(figsize=(12, 10))

for idx, C in enumerate(C_values, 1):
    ax = fig.add_subplot(2, 2, idx, projection='3d')

    # Generate predictions for Ridge
    ypred_ridge = ridge_models[C].predict(Xtest_poly)

    # Plot predicted surface for Ridge
    Xtest_grid = Xtest[:, 0].reshape(100, 100)
    Ytest_grid = Xtest[:, 1].reshape(100, 100)
    Ztest_grid_ridge = ypred_ridge.reshape(100, 100)

    ax.plot_surface(Xtest_grid, Ytest_grid, Ztest_grid_ridge, color='blue', alpha=0.5)

    ax.scatter(X[:, 0], X[:, 1], y, color='red', label='Training data')
    ax.set_title(f'Ridge Predictions for C = {C}')
    ax.set_xlabel('Feature 1')
    ax.set_ylabel('Feature 2')
    ax.set_zlabel('Target')

plt.tight_layout()
plt.show()
# Code for (ii)(a) 5-Fold Cross-Validation and Impact of C on Lasso Regression
import numpy as np
import matplotlib.pyplot as plt
from sklearn.linear_model import Lasso
from sklearn.preprocessing import PolynomialFeatures
from sklearn.model_selection import cross_val_score, KFold
from sklearn.metrics import mean_squared_error

# Load dataset
data = np.loadtxt('week3.csv', delimiter=',', skiprows=1)
X = data[:, :2]  # First two columns as features
y = data[:, 2]   # Third column is the target

# Add polynomial features up to degree 5
poly = PolynomialFeatures(degree=5)
X_poly = poly.fit_transform(X)

# Range of C values 
C_values = [0.1, 1, 10, 100, 1000]

# Initialize lists to store mean and standard deviation of error for each C
mean_errors = []
std_errors = []

# 5-fold cross-validation setup
kf = KFold(n_splits=5, shuffle=True, random_state=42)

# Perform 5-fold cross-validation for each value of C
for C in C_values:
    alpha = 1 / (2 * C)  # Convert C to alpha for Lasso
    model = Lasso(alpha=alpha, max_iter=10000)
    
    # Perform cross-validation, using negative mean squared error
    cv_scores = -cross_val_score(model, X_poly, y, cv=kf, scoring='neg_mean_squared_error')
    
    # Calculate mean and standard deviation of errors
    mean_errors.append(np.mean(cv_scores))
    std_errors.append(np.std(cv_scores))

# Plot 
plt.figure()
plt.errorbar(C_values, mean_errors, yerr=std_errors, fmt='-o', capsize=5)
plt.xscale('log')  # Use log scale for C
plt.xlabel('C (log scale)')
plt.ylabel('Mean Prediction Error (MSE)')
plt.title('Mean and Standard Deviation of Prediction Error vs C (Lasso)')
plt.show()

# Code for (ii)(c) 5-Fold Cross-Validation to Select C for Ridge Regression
import numpy as np
import matplotlib.pyplot as plt
from sklearn.linear_model import Ridge
from sklearn.preprocessing import PolynomialFeatures
from sklearn.model_selection import cross_val_score, KFold
from sklearn.metrics import mean_squared_error

data = np.loadtxt('week3.csv', delimiter=',', skiprows=1)
X = data[:, :2]  # First two columns as features
y = data[:, 2]   # Third column is the target

# Adding polynomial features up to degree 5
poly = PolynomialFeatures(degree=5)
X_poly = poly.fit_transform(X)

# Define range of C values
C_values = [0.1, 1, 10, 100, 1000]

# Initialize lists to store mean and standard deviation of error for each C
mean_errors = []
std_errors = []

# 5-fold cross-validation setup
kf = KFold(n_splits=5, shuffle=True, random_state=42)

# Perform 5-fold cross-validation for each value of C
for C in C_values:
    alpha = 1 / (2 * C)  # Convert C to alpha for Ridge
    model = Ridge(alpha=alpha, max_iter=10000)
    
    # Perform cross-validation, using negative mean squared error 
    cv_scores = -cross_val_score(model, X_poly, y, cv=kf, scoring='neg_mean_squared_error')
    
    # Calculate mean and standard deviation of errors
    mean_errors.append(np.mean(cv_scores))
    std_errors.append(np.std(cv_scores))

# Plot 
plt.figure()
plt.errorbar(C_values, mean_errors, yerr=std_errors, fmt='-o', capsize=5)
plt.xscale('log')  # Use log scale for C
plt.xlabel('C (log scale)')
plt.ylabel('Mean Prediction Error (MSE)')
plt.title('Mean and Standard Deviation of Prediction Error vs C (Ridge)')
plt.show()
