# Question no 3
# Visualization using iris dataset
# ===============================

# --- Step 1: Load required libraries ---
install.packages("ggplot2")
library(ggplot2)

# --- Step 2: Load iris dataset ---
data("iris")

# --- i. Scatter Plot (Sepal.Length vs Petal.Length) with trend line ---
ggplot(iris, aes(x = Petal.Length, y = Sepal.Length, color = Species)) +
  geom_point(size = 3) +
  geom_smooth(method = "lm", se = TRUE) +
  labs(title = "Relationship between Petal Length and Sepal Length",
       x = "Petal Length (cm)",
       y = "Sepal Length (cm)") +
  theme_minimal()

# --- ii. Box Plot (Sepal.Width vs Species) ---
ggplot(iris, aes(x = Species, y = Sepal.Width, fill = Species)) +
  geom_boxplot() +
  labs(title = "Sepal Width Distribution by Species",
       x = "Species",
       y = "Sepal Width (cm)") +
  theme_minimal()

# --- iii. Histogram (Petal.Length Distribution) ---
ggplot(iris, aes(x = Petal.Length, fill = Species)) +
  geom_histogram(binwidth = 0.3, color = "black") +
  labs(title = "Distribution of Petal Lengths",
       x = "Petal Length (cm)",
       y = "Frequency") +
  theme_minimal()

