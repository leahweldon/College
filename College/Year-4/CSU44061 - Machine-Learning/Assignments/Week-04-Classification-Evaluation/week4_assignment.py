#Code for (i)(a) Polynomial Feature Augmentation and Logistic Regression with L2 Penalty
# Firstly Code to split you the file into two datasets
import pandas as pd

# Read file and split based on headers starting with '#'
with open('week4.csv', 'r') as file:
    data = file.read()

lines = data.splitlines()

# Find indices where datasets start
start_indices = [i for i, line in enumerate(lines) if line.startswith('#')]

# Extract the two datasets
dataset1 = lines[start_indices[0] + 1:start_indices[1]]
dataset2 = lines[start_indices[1] + 1:]

def to_dataframe(dataset):
    data = [list(map(float, row.split(','))) for row in dataset]
    return pd.DataFrame(data, columns=['Feature 1', 'Feature 2', 'Target'])

df1 = to_dataframe(dataset1)
df2 = to_dataframe(dataset2)

# Save each dataset into separate CSV files
df1.to_csv('dataset1.csv', index=False)
df2.to_csv('dataset2.csv', index=False)

# Code Block 1: Cross-Validation for Polynomial Degree and C Parameter Selection Using Logistic Regression

import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import cross_val_score, GridSearchCV
from sklearn.preprocessing import PolynomialFeatures, StandardScaler
from sklearn.pipeline import Pipeline
import matplotlib.pyplot as plt

# Load dataset1, skipping rows starting with '#'
data = pd.read_csv('dataset1.csv', comment='#', header=0)

# Split into features (X) and target (y)
X = data.iloc[:, :-1].values  # First two columns are features
y = data.iloc[:, -1].values   # Last column is the target

# Convert to float to avoid string issues
X = X.astype(float)
y = y.astype(float)

# Define range of polynomial orders and C values to consider
polynomial_orders = range(1, 6)
C_values = np.logspace(-3, 3, 7)
# Create a pipeline for PolynomialFeatures and Logistic Regression with L2 penalty
def create_pipeline(degree):
    return Pipeline([
        ('poly', PolynomialFeatures(degree=degree)),
        ('scaler', StandardScaler()),  # Standardize features
        ('log_reg', LogisticRegression(penalty='l2', solver='lbfgs', max_iter=10000))
    ])

# Perform Grid Search w/ Cross-Validation
param_grid = {
    'poly__degree': polynomial_orders,
    'log_reg__C': C_values
}

# GridSearchCV to select best polynomial order and C using cross-validation
grid_search = GridSearchCV(create_pipeline(1), param_grid, cv=5, scoring='accuracy', n_jobs=1)
grid_search.fit(X, y)

# Get best parameters
best_params = grid_search.best_params_
best_score = grid_search.best_score_

print(f"Best Polynomial Degree: {best_params['poly__degree']}")
print(f"Best C Value: {best_params['log_reg__C']}")
print(f"Best Cross-Validation Accuracy: {best_score}")

# Cross-validation plots
mean_scores = grid_search.cv_results_['mean_test_score']
std_scores = grid_search.cv_results_['std_test_score']
degrees_C_combinations = grid_search.cv_results_['param_poly__degree']

# Plot cross-validation accuracy w/ error bars
plt.errorbar(degrees_C_combinations, mean_scores, yerr=std_scores, fmt='o', label='Accuracy with error bars')
plt.xlabel('Polynomial Degree and C Values')
plt.ylabel('Mean Accuracy')
plt.title('Cross-Validation Results')
plt.show()

# Code Block 2: Plotting Decision Boundaries Using Best Polynomial Degree and C Parameter
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from sklearn.preprocessing import PolynomialFeatures
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split
from sklearn.pipeline import make_pipeline

# Load the dataset 
try:
    data = pd.read_csv('dataset1.csv', comment='#', header=0)
    print("Dataset loaded successfully.")
except pd.errors.ParserError as e:
    print("Error loading dataset:", e)
    exit()

print(data.head())

# Split the data into features (X) and target (y)
X = data.iloc[:, :2].values  # First two columns are features
y = data.iloc[:, 2].values   # Third column is the target

# Split the dataset into training and test sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Using the best degree and C value found earlier
best_degree = 1
best_C = 0.001

# Create a new Logistic Regression model with the best parameters
model = make_pipeline(PolynomialFeatures(best_degree), 
                      LogisticRegression(C=best_C, penalty='l2', solver='lbfgs'))

# Fit the model on the training data
model.fit(X_train, y_train)

# Create a meshgrid to plot the decision boundary
x_min, x_max = X_train[:, 0].min() - 1, X_train[:, 0].max() + 1
y_min, y_max = X_train[:, 1].min() - 1, X_train[:, 1].max() + 1
xx, yy = np.meshgrid(np.arange(x_min, x_max, 0.01),
                     np.arange(y_min, y_max, 0.01))

# Predict on the grid
Z = model.predict(np.c_[xx.ravel(), yy.ravel()])
Z = Z.reshape(xx.shape)

# Plotting the decision boundary and the training data
plt.contourf(xx, yy, Z, alpha=0.8)
plt.scatter(X_train[:, 0], X_train[:, 1], c=y_train, edgecolors='k', marker='o', s=100)
plt.title("Decision Boundary with Training Data")
plt.xlabel("Feature 1")
plt.ylabel("Feature 2")
plt.show()

# Code for (i)(b) kNN Classifier with Cross-Validation for Dataset 1
import numpy as np
import pandas as pd
from sklearn.model_selection import GridSearchCV, train_test_split
from sklearn.neighbors import KNeighborsClassifier
from sklearn.preprocessing import StandardScaler
import matplotlib.pyplot as plt

# Load dataset1, skipping rows starting with '#'
data = pd.read_csv('dataset1.csv', comment='#', header=0)
print("Dataset loaded successfully.")
print(data.head())

# Split into features (X) and target (y)
X = data.iloc[:, :-1].values  # First two columns are features
y = data.iloc[:, -1].values   # Last column is the target

# Convert to float to avoid string issues
X = X.astype(float)
y = y.astype(float)

# Standardise the features (important for kNN)
scaler = StandardScaler()
X = scaler.fit_transform(X)

# Split the dataset into training and test sets (optional, can be used later for evaluation)
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Define the range of k values to search for
k_values = list(range(1, 21))  # k from 1 to 20

# Create the kNN model
knn = KNeighborsClassifier()

# Set up GridSearchCV to find the best k using cross-validation
param_grid = {'n_neighbors': k_values}
grid_search = GridSearchCV(knn, param_grid, cv=5, scoring='accuracy', n_jobs=1)

# Fit the grid search to the data
grid_search.fit(X, y)

# Get the best k and the best accuracy score
best_k = grid_search.best_params_['n_neighbors']
best_score = grid_search.best_score_

print(f"Best k Value: {best_k}")
print(f"Best Cross-Validation Accuracy: {best_score}")

# Plot cross-validation results for different values of k
mean_scores = grid_search.cv_results_['mean_test_score']
std_scores = grid_search.cv_results_['std_test_score']

plt.errorbar(k_values, mean_scores, yerr=std_scores, fmt='o', label='Accuracy with error bars')
plt.xlabel('k Value (Number of Neighbors)')
plt.ylabel('Mean Accuracy')
plt.title('kNN Cross-Validation Results')
plt.show()

# Now let's plot the decision boundary using the best k value

# Fit the model with the best k
best_knn = KNeighborsClassifier(n_neighbors=best_k)
best_knn.fit(X_train, y_train)

# Create a meshgrid to plot the decision boundary
x_min, x_max = X_train[:, 0].min() - 1, X_train[:, 0].max() + 1
y_min, y_max = X_train[:, 1].min() - 1, X_train[:, 1].max() + 1
xx, yy = np.meshgrid(np.arange(x_min, x_max, 0.01),
                     np.arange(y_min, y_max, 0.01))

# Predict on the grid
Z = best_knn.predict(np.c_[xx.ravel(), yy.ravel()])
Z = Z.reshape(xx.shape)

# Plotting the decision boundary and the training data
plt.contourf(xx, yy, Z, alpha=0.8)
plt.scatter(X_train[:, 0], X_train[:, 1], c=y_train, edgecolors='k', marker='o', s=100)
plt.title(f"Decision Boundary with kNN (k={best_k})")
plt.xlabel("Feature 1")
plt.ylabel("Feature 2")
plt.show()

# Code for (i)(c) Confusion Matrices for Logistic Regression, kNN, and Baseline Classifiers
import numpy as np
import pandas as pd
from sklearn.metrics import confusion_matrix
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.neighbors import KNeighborsClassifier
from sklearn.dummy import DummyClassifier
from sklearn.preprocessing import PolynomialFeatures
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler

# Load Dataset 1
data = pd.read_csv('dataset1.csv', comment='#', header=0)

# Split into features (X) and target (y)
X = data.iloc[:, :-1].values  # First two columns are features
y = data.iloc[:, -1].values   # Last column is the target

# Split the dataset into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Logistic Regression with best parameters (as per previous results)
best_degree = 1
best_C = 0.001
log_reg_model = make_pipeline(PolynomialFeatures(best_degree), StandardScaler(), 
                              LogisticRegression(C=best_C, penalty='l2', solver='lbfgs', max_iter=10000))
log_reg_model.fit(X_train, y_train)
y_pred_log_reg = log_reg_model.predict(X_test)

# kNN Classifier with best parameters (as per previous results)
best_k = 17
knn_model = KNeighborsClassifier(n_neighbors=best_k)
knn_model.fit(X_train, y_train)
y_pred_knn = knn_model.predict(X_test)

# Baseline Classifier 1: Always predicts the most frequent class
most_frequent_clf = DummyClassifier(strategy='most_frequent')
most_frequent_clf.fit(X_train, y_train)
y_pred_most_frequent = most_frequent_clf.predict(X_test)

# Baseline Classifier 2: Random predictions
random_clf = DummyClassifier(strategy='uniform')
random_clf.fit(X_train, y_train)
y_pred_random = random_clf.predict(X_test)

# Calculate and print confusion matrices
print("Confusion Matrix - Logistic Regression:")
print(confusion_matrix(y_test, y_pred_log_reg))

print("\nConfusion Matrix - kNN Classifier:")
print(confusion_matrix(y_test, y_pred_knn))

print("\nConfusion Matrix - Most Frequent Class Baseline:")
print(confusion_matrix(y_test, y_pred_most_frequent))

print("\nConfusion Matrix - Random Classifier:")
print(confusion_matrix(y_test, y_pred_random))

# Code for (i)(d) ROC Curve Analysis for Logistic Regression, kNN, and Baseline Classifiers
import numpy as np
import pandas as pd
import matplotlib.pyplot as plt
from sklearn.metrics import roc_curve, auc
from sklearn.linear_model import LogisticRegression
from sklearn.neighbors import KNeighborsClassifier
from sklearn.dummy import DummyClassifier
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import PolynomialFeatures, StandardScaler
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import label_binarize
from sklearn.metrics import RocCurveDisplay

# Load Dataset 1
data = pd.read_csv('dataset1.csv', comment='#', header=0)

# Split into features (X) and target (y)
X = data.iloc[:, :-1].values  # First two columns are features
y = data.iloc[:, -1].values   # Last column is the target

# Split the dataset into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Logistic Regression with best parameters (as per previous results)
best_degree = 1
best_C = 0.001
log_reg_model = make_pipeline(PolynomialFeatures(best_degree), StandardScaler(), 
                              LogisticRegression(C=best_C, penalty='l2', solver='lbfgs', max_iter=10000))
log_reg_model.fit(X_train, y_train)
y_pred_log_reg_proba = log_reg_model.predict_proba(X_test)[:, 1]

# kNN Classifier with best parameters (as per previous results)
best_k = 17
knn_model = KNeighborsClassifier(n_neighbors=best_k)
knn_model.fit(X_train, y_train)
y_pred_knn_proba = knn_model.predict_proba(X_test)[:, 1]

# Baseline Classifier 1: Always predicts the most frequent class
most_frequent_clf = DummyClassifier(strategy='most_frequent')
most_frequent_clf.fit(X_train, y_train)
y_pred_most_frequent_proba = most_frequent_clf.predict_proba(X_test)[:, 1]

# Baseline Classifier 2: Random predictions
random_clf = DummyClassifier(strategy='uniform')
random_clf.fit(X_train, y_train)
y_pred_random_proba = random_clf.predict_proba(X_test)[:, 1]

# Calculate ROC curves and AUC
fpr_log_reg, tpr_log_reg, _ = roc_curve(y_test, y_pred_log_reg_proba)
roc_auc_log_reg = auc(fpr_log_reg, tpr_log_reg)

fpr_knn, tpr_knn, _ = roc_curve(y_test, y_pred_knn_proba)
roc_auc_knn = auc(fpr_knn, tpr_knn)

fpr_most_frequent, tpr_most_frequent, _ = roc_curve(y_test, y_pred_most_frequent_proba)
roc_auc_most_frequent = auc(fpr_most_frequent, tpr_most_frequent)

fpr_random, tpr_random, _ = roc_curve(y_test, y_pred_random_proba)
roc_auc_random = auc(fpr_random, tpr_random)

# Plot ROC Curves
plt.figure(figsize=(8, 6))
plt.plot(fpr_log_reg, tpr_log_reg, color='blue', lw=2, label='Logistic Regression (AUC = %0.2f)' % roc_auc_log_reg)
plt.plot(fpr_knn, tpr_knn, color='green', lw=2, label='kNN (AUC = %0.2f)' % roc_auc_knn)
plt.scatter(fpr_most_frequent, tpr_most_frequent, color='red', label='Most Frequent Class Baseline')
plt.scatter(fpr_random, tpr_random, color='orange', label='Random Classifier Baseline')

# Plot settings
plt.plot([0, 1], [0, 1], color='grey', lw=1, linestyle='--')  # Diagonal line (random classifier)
plt.xlim([0.0, 1.0])
plt.ylim([0.0, 1.05])
plt.xlabel('False Positive Rate')
plt.ylabel('True Positive Rate')
plt.title('ROC Curve for Logistic Regression, kNN, and Baseline Classifiers (Dataset 1)')
plt.legend(loc='lower right')
plt.show()

# Code for (ii)(a) Polynomial Feature Augmentation and Logistic Regression with L2 Penalty
# Code Block 1: Cross-Validation for Polynomial Degree and C Parameter Selection Using Logistic Regression
import numpy as np
import pandas as pd
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import cross_val_score, GridSearchCV
from sklearn.preprocessing import PolynomialFeatures, StandardScaler
from sklearn.pipeline import Pipeline
import matplotlib.pyplot as plt

# Load dataset2, skipping rows starting with '#' and skipping the header row
data = pd.read_csv('dataset2.csv', comment='#', header=0)

# Display the first few rows of the dataset to confirm correct loading
print("Dataset loaded successfully.")
print(data.head())

# Split into features (X) and target (y)
X = data.iloc[:, :-1].values  # All columns except last are features
y = data.iloc[:, -1].values   # Last column is the target

# Convert to float to avoid string issues
X = X.astype(float)
y = y.astype(float)

# Define range of polynomial orders and C values to consider
polynomial_orders = range(1, 6)
C_values = np.logspace(-3, 3, 7)

# Create a pipeline for PolynomialFeatures and Logistic Regression with L2 penalty
def create_pipeline(degree):
    return Pipeline([
        ('poly', PolynomialFeatures(degree=degree)),
        ('scaler', StandardScaler()),  # Standardize features
        ('log_reg', LogisticRegression(penalty='l2', solver='lbfgs', max_iter=10000))
    ])

# Perform Grid Search w/ Cross-Validation
param_grid = {
    'poly__degree': polynomial_orders,
    'log_reg__C': C_values
}

# GridSearchCV to select best polynomial order and C using cross-validation
grid_search = GridSearchCV(create_pipeline(1), param_grid, cv=5, scoring='accuracy', n_jobs=1)
grid_search.fit(X, y)

# Get best parameters
best_params = grid_search.best_params_
best_score = grid_search.best_score_

print(f"Best Polynomial Degree: {best_params['poly__degree']}")
print(f"Best C Value: {best_params['log_reg__C']}")
print(f"Best Cross-Validation Accuracy: {best_score}")

# Cross-validation plots
mean_scores = grid_search.cv_results_['mean_test_score']
std_scores = grid_search.cv_results_['std_test_score']
degrees_C_combinations = grid_search.cv_results_['param_poly__degree']

# Plot cross-validation accuracy w/ error bars
plt.errorbar(degrees_C_combinations, mean_scores, yerr=std_scores, fmt='o', label='Accuracy with error bars')
plt.xlabel('Polynomial Degree and C Values')
plt.ylabel('Mean Accuracy')
plt.title('Cross-Validation Results')
plt.show()

# Code Block 2: Plotting Decision Boundaries Using Best Polynomial Degree and C Parameter
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from sklearn.preprocessing import PolynomialFeatures
from sklearn.linear_model import LogisticRegression
from sklearn.model_selection import train_test_split
from sklearn.pipeline import make_pipeline

# Load the dataset, skipping the first row which contains headers
try:
    data = pd.read_csv('dataset2.csv', comment='#', header=0)  # Skip header row
    print("Dataset loaded successfully.")
except pd.errors.ParserError as e:
    print("Error loading dataset:", e)
    exit()

print(data.head())

# Split the data into features (X) and target (y)
X = data.iloc[:, :2].values  # First two columns are features
y = data.iloc[:, 2].values   # Third column is the target

# Convert to float to avoid string issues
X = X.astype(float)
y = y.astype(float)

# Split the dataset into training and test sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Using the best degree and C value found for dataset2
best_degree = 5  # Based on your result from GridSearch
best_C = 1.0     # Based on your result from GridSearch

# Create a new Logistic Regression model with the best parameters
model = make_pipeline(PolynomialFeatures(best_degree), 
                      LogisticRegression(C=best_C, penalty='l2', solver='lbfgs', max_iter=10000))

# Fit the model on the training data
model.fit(X_train, y_train)

# Create a meshgrid to plot the decision boundary
x_min, x_max = X_train[:, 0].min() - 1, X_train[:, 0].max() + 1
y_min, y_max = X_train[:, 1].min() - 1, X_train[:, 1].max() + 1
xx, yy = np.meshgrid(np.arange(x_min, x_max, 0.01),
                     np.arange(y_min, y_max, 0.01))

# Predict on the grid
Z = model.predict(np.c_[xx.ravel(), yy.ravel()])
Z = Z.reshape(xx.shape)

# Plotting the decision boundary and the training data
plt.contourf(xx, yy, Z, alpha=0.8)
plt.scatter(X_train[:, 0], X_train[:, 1], c=y_train, edgecolors='k', marker='o', s=100)
plt.title("Decision Boundary with Training Data (Dataset 2)")
plt.xlabel("Feature 1")
plt.ylabel("Feature 2")
plt.show()
# Code for (ii)(b) kNN Classifier with Cross-Validation for Dataset 2
import pandas as pd
import numpy as np
import matplotlib.pyplot as plt
from sklearn.neighbors import KNeighborsClassifier
from sklearn.model_selection import cross_val_score
from sklearn.preprocessing import StandardScaler

# Load dataset 2, skipping rows starting with '#' and ignoring the header row
data = pd.read_csv('dataset2.csv', comment='#', header=0)  # Skip header row

# Split the data into features (X) and target (y)
X = data.iloc[:, :-1].values  # All columns except the last one are features
y = data.iloc[:, -1].values   # The last column is the target

# Standardize the features (kNN is distance-based, so scaling is important)
scaler = StandardScaler()
X = scaler.fit_transform(X)

# Define the range of k values to test
k_values = range(1, 21)

# Perform 5-fold cross-validation to find the best k
mean_accuracies = []
std_accuracies = []

for k in k_values:
    knn = KNeighborsClassifier(n_neighbors=k)
    scores = cross_val_score(knn, X, y, cv=5, scoring='accuracy')
    mean_accuracies.append(scores.mean())
    std_accuracies.append(scores.std())

# Plot the cross-validation results
plt.errorbar(k_values, mean_accuracies, yerr=std_accuracies, fmt='o', label='Accuracy with error bars')
plt.xlabel('k Value (Number of Neighbors)')
plt.ylabel('Mean Accuracy')
plt.title('kNN Cross-Validation Results for Dataset 2')
plt.show()

# Print the best k value and corresponding accuracy
best_k = k_values[np.argmax(mean_accuracies)]
best_accuracy = max(mean_accuracies)
print(f"Best k Value: {best_k}")
print(f"Best Cross-Validation Accuracy: {best_accuracy}")
# Code for (ii)(c) Confusion Matrices for Logistic Regression, kNN, and Baseline Classifiers
import numpy as np
import pandas as pd
from sklearn.metrics import confusion_matrix
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.neighbors import KNeighborsClassifier
from sklearn.dummy import DummyClassifier
from sklearn.preprocessing import PolynomialFeatures
from sklearn.pipeline import make_pipeline
from sklearn.preprocessing import StandardScaler

# Load Dataset 2, skipping the first row (headers like 'Feature 1')
data = pd.read_csv('dataset2.csv', skiprows=1, header=None)

# Split into features (X) and target (y)
X = data.iloc[:, :-1].values  # First two columns are features
y = data.iloc[:, -1].values   # Last column is the target

# Ensure the data is numeric
X = X.astype(float)
y = y.astype(float)

# Split the dataset into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Logistic Regression with best parameters (as per previous results for Dataset 2)
best_degree = 5
best_C = 1.0
log_reg_model = make_pipeline(PolynomialFeatures(best_degree), StandardScaler(), 
                              LogisticRegression(C=best_C, penalty='l2', solver='lbfgs', max_iter=10000))
log_reg_model.fit(X_train, y_train)
y_pred_log_reg = log_reg_model.predict(X_test)

# kNN Classifier with best parameters (as per previous results for Dataset 2)
best_k = 17
knn_model = KNeighborsClassifier(n_neighbors=best_k)
knn_model.fit(X_train, y_train)
y_pred_knn = knn_model.predict(X_test)

# Baseline Classifier 1: Always predicts the most frequent class
most_frequent_clf = DummyClassifier(strategy='most_frequent')
most_frequent_clf.fit(X_train, y_train)
y_pred_most_frequent = most_frequent_clf.predict(X_test)

# Baseline Classifier 2: Random predictions
random_clf = DummyClassifier(strategy='uniform')
random_clf.fit(X_train, y_train)
y_pred_random = random_clf.predict(X_test)

# Calculate and print confusion matrices
print("Confusion Matrix - Logistic Regression (Dataset 2):")
print(confusion_matrix(y_test, y_pred_log_reg))

print("\nConfusion Matrix - kNN Classifier (Dataset 2):")
print(confusion_matrix(y_test, y_pred_knn))

print("\nConfusion Matrix - Most Frequent Class Baseline (Dataset 2):")
print(confusion_matrix(y_test, y_pred_most_frequent))

print("\nConfusion Matrix - Random Classifier (Dataset 2):")
print(confusion_matrix(y_test, y_pred_random))
# Code for (ii)(d) ROC Curve Analysis for Logistic Regression, kNN, and Baseline Classifiers
import numpy as np
import pandas as pd
from sklearn.metrics import roc_curve, auc
from sklearn.model_selection import train_test_split
from sklearn.linear_model import LogisticRegression
from sklearn.neighbors import KNeighborsClassifier
from sklearn.dummy import DummyClassifier
from sklearn.preprocessing import PolynomialFeatures, StandardScaler
from sklearn.pipeline import make_pipeline
import matplotlib.pyplot as plt

# Load Dataset 2, skip the first row if it contains non-numeric headers
data = pd.read_csv('dataset2.csv', comment='#', header=None, skiprows=1)

# Split into features (X) and target (y)
X = data.iloc[:, :-1].values  # First two columns are features
y = data.iloc[:, -1].values   # Last column is the target

# Convert features to floats
X = X.astype(float)

# Split the dataset into training and testing sets
X_train, X_test, y_train, y_test = train_test_split(X, y, test_size=0.3, random_state=42)

# Logistic Regression with best parameters (as per previous results)
best_degree = 5
best_C = 1.0
log_reg_model = make_pipeline(PolynomialFeatures(best_degree), StandardScaler(), 
                              LogisticRegression(C=best_C, penalty='l2', solver='lbfgs', max_iter=10000))
log_reg_model.fit(X_train, y_train)
y_pred_log_reg_prob = log_reg_model.predict_proba(X_test)[:, 1]

# kNN Classifier with best parameters (as per previous results)
best_k = 17
knn_model = KNeighborsClassifier(n_neighbors=best_k)
knn_model.fit(X_train, y_train)
y_pred_knn_prob = knn_model.predict_proba(X_test)[:, 1]

# Baseline Classifier 1: Always predicts the most frequent class
most_frequent_clf = DummyClassifier(strategy='most_frequent')
most_frequent_clf.fit(X_train, y_train)
y_pred_most_frequent_prob = most_frequent_clf.predict_proba(X_test)[:, 1]

# Baseline Classifier 2: Random predictions
random_clf = DummyClassifier(strategy='uniform')
random_clf.fit(X_train, y_train)
y_pred_random_prob = random_clf.predict_proba(X_test)[:, 1]

# Compute ROC curves and AUC values
fpr_log_reg, tpr_log_reg, _ = roc_curve(y_test, y_pred_log_reg_prob)
roc_auc_log_reg = auc(fpr_log_reg, tpr_log_reg)

fpr_knn, tpr_knn, _ = roc_curve(y_test, y_pred_knn_prob)
roc_auc_knn = auc(fpr_knn, tpr_knn)

fpr_most_frequent, tpr_most_frequent, _ = roc_curve(y_test, y_pred_most_frequent_prob)
fpr_random, tpr_random, _ = roc_curve(y_test, y_pred_random_prob)

# Plot ROC curves
plt.figure()
plt.plot(fpr_log_reg, tpr_log_reg, color='blue', lw=2, label=f'Logistic Regression (AUC = {roc_auc_log_reg:.2f})')
plt.plot(fpr_knn, tpr_knn, color='green', lw=2, label=f'kNN (AUC = {roc_auc_knn:.2f})')
plt.scatter(fpr_most_frequent[1], tpr_most_frequent[1], color='red', s=100, label='Most Frequent Class Baseline')
plt.scatter(fpr_random[1], tpr_random[1], color='orange', s=100, label='Random Classifier Baseline')

plt.plot([0, 1], [0, 1], color='gray', lw=2, linestyle='--')
plt.xlim([0.0, 1.0])
plt.ylim([0.0, 1.05])
plt.xlabel('False Positive Rate')
plt.ylabel('True Positive Rate')
plt.title('ROC Curve for Logistic Regression, kNN, and Baseline Classifiers (Dataset 2)')
plt.legend(loc="lower right")
plt.show()
