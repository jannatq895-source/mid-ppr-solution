# ===============================
# Question 2 - Data Science Mid Exam 
# ===============================

# --- Step 1: Load necessary libraries ---
install.packages("dplyr")
library(dplyr)

# --- Step 2: Create Dataset ---
emp_data <- data.frame(
  Emp_ID = c("E1","E2","E3","E4","E5","E6","E7","E8"),
  Name = c("Ali","Sara","Hassan","Fatima","Usman","Ayesha","Bilal","Noor"),
  Age = c(28,32,45,29,36,41,38,27),
  Dept = c("HR","IT","Finance","Marketing","Sales","IT","Finance","HR"),
  Salary = c(52000,61000,75000,68000,56000,72000,64000,59000),
  Gender = c("Male","Female","Male","Female","Male","Female","Male","Female"),
  Experience = c(3,5,12,4,6,10,8,2)
)

# --- i. Extract Salary column as a vector and calculate average ---
salary_vector <- emp_data$Salary
avg_salary <- mean(salary_vector)
cat("Average Salary =", avg_salary, "\n")

# --- ii. Vector for ages, find min and max age ---
age_vector <- emp_data$Age
cat("Minimum Age =", min(age_vector), "\n")
cat("Maximum Age =", max(age_vector), "\n")

# --- iii. Create a list for one employee ---
employee_list <- list(
  Name = "Hassan",
  Department = "Finance",
  Age = 45,
  Salary = 75000
)

# Display list elements
cat("Employee List Details:\n")
print(employee_list)

# --- iv. Explain advantage of lists ---
cat("\nExplanation:\n")
cat("Lists can store different data types (numeric, character, logical, etc.) together.\n")
cat("Vectors, in contrast, can store only one type of data, so lists are more flexible.\n")

# --- v. Mean, Standard Deviation, and Correlation ---
mean_salary <- mean(emp_data$Salary)
sd_salary <- sd(emp_data$Salary)
cor_age_salary <- cor(emp_data$Age, emp_data$Salary)  # <-- Make sure this line runs before the next

cat("\nMean Salary:", mean_salary, "\n")
cat("Standard Deviation of Salary:", sd_salary, "\n")
cat("Correlation between Age and Salary:", cor_age_salary, "\n")
