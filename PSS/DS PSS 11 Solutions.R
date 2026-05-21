# 1. Create a matrix containing numbers 1 through 9, with 3 rows and 3 columns.

mat <- matrix(1:9, nrow = 3)

# 2. Create a 3x3x2 array with values from 1 to 18.

arr <- array(1:18, dim = c(3, 3, 2))
arr

# 3. Take a 2x6 matrix and reshape it into a 3x4 matrix.

m <- matrix(1:12, nrow = 2)
dim(m) <- c(3, 4)
print(m)

# 4. From a 4x4 matrix of numbers 1–16, extract the second row.

m <- matrix(1:16, nrow = 4)
print(m[2, ])

# 5. Combine two matrices row-wise and column-wise.

a <- matrix(1:4, nrow = 2)
b <- matrix(5:8, nrow = 2)

# Column bind
print(cbind(a, b))

# Row bind
print(rbind(a, b))

# 6. Create two 2x2 matrices and perform element-wise addition, subtraction, and matrix multiplication.

a <- matrix(c(1, 2, 3, 4), nrow = 2)
b <- matrix(c(5, 6, 7, 8), nrow = 2)
a
b
print(a + b)       
print(a - b)      
print(a %*% b) 

# 7. Create a list that contains a number, a string, and a matrix.

my_list <- list(num = 10, txt = "hello", mat = matrix(1:4, nrow = 2))
print(my_list)

# 8. Access the matrix inside the list created above using $ and [[ ]].

print(my_list$mat)
print(my_list[["mat"]])

# 9. Create a list inside a list, then access a deeply nested element.

nested <- list(a = list(b = list(c = 5)))
print(nested$a$b$c)

# 10. Check if an object is atomic or recursive.

vec <- c(1, 2, 3)
lst <- list(1, 2, 3)

print(is.atomic(vec))
print(is.recursive(lst))

# 11. Check if a number is positive and print a message.

x <- 3
if (x > 0) {
  print("Positive number")
}

# 12. Check if a number is negative, zero, or positive.

x <- 0
if (x > 0) {
  print("Positive")
} else if (x < 0) {
  print("Negative")
} else {
  print("Zero")
}

# 13. Print numbers 1 through 5 using a while loop.

i <- 1
while (i <= 5) {
  print(i)
  i <- i + 1
}

# 14. Use a for loop to calculate and print the square of numbers 1 to 5.

for (i in 1:5) {
  print(i^2)
}

# 15. Use a repeat loop to print numbers 1 to 3 and exit using break.

i <- 1
repeat {
  print(i)
  i <- i + 1
  if (i > 3) break
}

# 16. Create a function that takes a number and returns its square.

square <- function(x) {
  return(x^2)
}
square(4)

# 17. Write a function that adds two numbers. If the second number is not provided, it should default to 5.

add_numbers <- function(a, b = 5) {
  return(a + b)
}
add_numbers(3)
add_numbers(3, 2)

# 18. Write a function that takes a numeric vector and returns its mean and standard deviation as a list.

summary_stats <- function(vec) {
  return(list(mean = mean(vec), sd = sd(vec)))
}
summary_stats(c(4, 5, 6, 7))

# 19. Create a function that doubles a number. Apply it to every element in the vector c(1, 2, 3, 4, 5) 
# using a for loop.

double <- function(x) {
  return(2 * x)
}

nums <- c(1:5)
for (i in nums) {
  print(double(i))
}
# 20. Create a data frame with 3 columns: Name, Age, and Score.

df <- data.frame(Name = c("Alice", "Bob", "Carol"),
                 Age = c(20, 22, 23),
                 Score = c(95, 88, 91))
print(df)

# 21. Give custom row names S1, S2, S3 to the above data frame.

rownames(df) <- c("S1", "S2", "S3")
print(df)

# 22. Select: 

#All rows and the second column.

#The first row.

#The "Score" column using $ and [[]].

df[, 2]
df[1, ]
df$Score
df[["Score"]]

# 23. Filter the data frame to only show students with a Score above 90.

subset(df, Score > 90)

# 24. Transpose the original data frame. What’s the new type?

transposed <- t(df)
print(transposed)
class(transposed) 

# 25. Create another data frame with the same structure and combine both using rbind.

df2 <- data.frame(Name = c("David", "Ella"),
                  Age = c(21, 24),
                  Score = c(89, 93))

combined <- rbind(df, df2)
print(combined)

# 26. Merge two data frames by a common column "ID".

a <- data.frame(ID = c(1, 2), Name = c("Alice", "Bob"))
b <- data.frame(ID = c(1, 2), Score = c(95, 88))

merged <- merge(a, b, by = "ID")
print(merged)

# 27. Perform a left join and a full outer join using the same data frames.

left_join <- merge(a, b, by = "ID", all.x = TRUE)

outer_join <- merge(a, b, by = "ID", all = TRUE)
