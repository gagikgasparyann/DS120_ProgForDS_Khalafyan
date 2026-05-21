library(dplyr)
#please note that first solutions are written during pss and may or may not be alterations of the problem.
# DATASET 1: ONLINE ORDERS

orders <- data.frame(
  OrderID = 1:12,
  Customer = c("Ani", "Aram", "Lilit", "Ani", "David", "Mariam",
               "Aram", "Lilit", "Narek", "Ani", "David", "Mariam"),
  Category = c("Books", "Tech", "Clothes", "Books", "Tech", "Food",
               "Food", "Clothes", "Books", "Tech", "Food", "Clothes"),
  Quantity = c(2, 1, 3, 5, 1, 4, 2, 2, 6, 1, 3, 2),
  Price = c(5000, 120000, 15000, 4500, 90000, 3000,
            2500, 18000, 4000, 150000, 3500, 20000),
  Discount = c(0.10, 0.05, 0.20, 0, 0.15, 0,
               0.05, 0.10, 0, 0.25, 0.05, 0.15)
)

# PROBLEM 1
# Add Total_Price = Quantity * Price.

orders$Total_Price = orders$Quantity * orders$Price
orders







orders %>%
  mutate(Total_Price = Quantity * Price)


# PROBLEM 2
# Add Final_Price after discount.

orders <- orders %>%
  mutate(Final_Price = Total_Price*(1 - Discount))





orders %>%
  mutate(
    Total_Price = Quantity * Price,
    Final_Price = Total_Price - Total_Price * Discount
  )


# PROBLEM 3
# Show only orders where Final_Price is greater than 50000.
orders %>%
  filter(Final_Price > 50000)

orders








orders %>%
  mutate(
    Total_Price = Quantity * Price,
    Final_Price = Total_Price * (1 - Discount)
  ) %>%
  filter(Final_Price > 50000)


# PROBLEM 4
# For each customer, calculate total money spent.
orders %>%
  group_by(Customer) %>%
  summarise(sum(Total_Price))








orders %>%
  mutate(Final_Price = Quantity * Price * (1 - Discount)) %>%
  group_by(Customer) %>%
  summarise(Total_Spent = sum(Final_Price)) %>%
  arrange(desc(Total_Spent))


# PROBLEM 5
# For each category, calculate total quantity sold.
orders %>%
  group_by(Category) %>%
  summarise(QuantitySold = sum(Quantity))











orders %>%
  group_by(Category) %>%
  summarise(Total_Quantity = sum(Quantity)) %>%
  arrange(desc(Total_Quantity))


# PROBLEM 6
# Add Order_Size:
# "Large" if Quantity >= 4
# "Medium" if Quantity is 2 or 3
# "Small" if Quantity is 1









orders %>%
  mutate(
    Order_Size = ifelse(
      Quantity >= 4, "Large",
      ifelse(Quantity >= 2, "Medium", "Small")
    )
  )


# PROBLEM 7
# Find the average discount for each category.
orders %>%
  group_by(Category) %>%
  summarise(AvgDiscount = mean(Discount))










orders %>%
  group_by(Category) %>%
  summarise(Average_Discount = mean(Discount)) %>%
  arrange(desc(Average_Discount))


# PROBLEM 8
# Return customers whose total quantity bought is more than 5.
orders %>%
  group_by(Customer) %>%
  summarise(TotalQuantity = sum(Quantity)) %>%
  filter(TotalQuantity > 5)
orders








orders %>%
  group_by(Customer) %>%
  summarise(Total_Quantity = sum(Quantity)) %>%
  filter(Total_Quantity > 5)


# PROBLEM 9
# For each customer, count how many orders they made.

orders %>%
  group_by(Customer) %>%
  summarise(OrderCount = n())









orders %>%
  group_by(Customer) %>%
  summarise(Number_Of_Orders = n()) %>%
  arrange(desc(Number_Of_Orders))


# PROBLEM 10
# Add a column Expensive_Item:
# "Yes" if Price > 50000, otherwise "No".

orders %>%
  mutate(Expensive_Item = case_when( 
    Price > 50000 ~ "Yes", 
    TRUE~"No"
    )
)







orders %>%
  mutate(Expensive_Item = ifelse(Price > 50000, "Yes", "No"))


# DATASET 2: STUDENT TEST RESULTS WITH MISSING VALUES

students <- data.frame(
  Name = c("Ani", "Aram", "Lilit", "David", "Mariam", "Narek"),
  Math = c(85, 70, NA, 60, 95, 78),
  English = c(90, NA, 88, 65, 92, 80),
  Programming = c(100, 75, 85, NA, 96, 82)
)

# PROBLEM 11
# Replace NA values in Math with the average Math score.
students






students$Math[is.na(students$Math)] <- mean(students$Math, na.rm = TRUE)
students


# PROBLEM 12
# Create Average score for each student.
students <- students %>%
  mutate(Average = (Math + English + Programming) / 3)
students







students <-
students %>%
  mutate(Average = rowMeans(select(Math, English, Programming), na.rm = TRUE))


# PROBLEM 13
# Add Result:
# "Pass" if Average >= 70, otherwise "Fail".

students %>%
  mutate(Result = 
    case_when(Average >= 70 ~ "Pass",
              TRUE~"Fail"
              )
  )








students %>%
  mutate(
    Average = rowMeans(select(., Math, English, Programming), na.rm = TRUE),
    Result = ifelse(Average >= 70, "Pass", "Fail")
  )


# PROBLEM 14
# Find the student with the highest Programming score.
students %>%
  arrange(desc(Programming)) %>%
  slice_head(n = 1)









students %>%
  filter(Programming == max(Programming, na.rm = TRUE))


# PROBLEM 15
# Count how many missing values are in each column.



students %>% 
  summarise(missing())






colSums(is.na(students))


# DATASET 3: TEMPERATURE VECTOR

temps <- c(12, 15, 18, 21, 19, 25, 27, 30, 28, 24, 20, 16)

# PROBLEM 16
# Find minimum, maximum, mean, and median temperature.


min(temps)
max(temps)
mean(temps)
median(temps)


# PROBLEM 17
# Create a new vector that contains only temperatures above average.

new_vector <- temps[temps > mean(temps)]
new_vector







temps[temps > mean(temps)]


# PROBLEM 18
# Replace temperatures below 18 with "Cold", otherwise "Warm".
temps[temps > 18] = "Warm"
temps[temps <= 18] = "Cold"









ifelse(temps < 18, "Cold", "Warm")


# PROBLEM 19
# Count how many temperatures are between 20 and 28.

length(temps[temps>20 & temps <28])








sum(temps >= 20 & temps <= 28)


# PROBLEM 20
# Write a function that returns temperature category.

my_func <- function(temp) {
  for(t in temp) {
  if(t > 20) {message("Warm")} else {message("Cold")}
}}

my_func(temps)






temperature_category <- function(temp) {
  if (temp < 15) {
    return("Cold")
  } else if (temp <= 25) {
    return("Mild")
  } else {
    return("Hot")
  }
}

temperature_category(12)
temperature_category(22)
temperature_category(30)


# DATASET 4: MATRICES

inventory <- matrix(
  c(10, 5, 8, 12,
    3, 15, 6, 9,
    20, 7, 11, 4),
  nrow = 3,
  byrow = TRUE
)

sd(inventory[, 2])

rownames(inventory) <- c("Warehouse1", "Warehouse2", "Warehouse3")
colnames(inventory) <- c("Laptop", "Phone", "Tablet", "Monitor")

# PROBLEM 21
# Find total inventory for each warehouse.
rowSums(inventory)









rowSums(inventory)


# PROBLEM 22
# Find total inventory for each product.










colSums(inventory)


# PROBLEM 23
# Replace all inventory values below 7 with 0.
inventory[inventory < 7] = 0










inventory_copy <- inventory
inventory_copy[inventory_copy < 7] <- 0
inventory_copy


# PROBLEM 24
# Find which warehouse has the largest total inventory.

total <- rowSums(inventory)
which.max(total)








which.max(rowSums(inventory))


# PROBLEM 25
# Find which product has the smallest total inventory.


which.min(colSums(inventory))









which.min(colSums(inventory))


# DATASET 5: LISTS

company <- list(
  employees = c("Ani", "Aram", "Lilit", "David"),
  salaries = c(300000, 450000, 500000, 380000),
  departments = c("HR", "IT", "Finance", "IT")
)

# PROBLEM 26
# Access the second employee.

company$employees[2]








company$employees[2]


# PROBLEM 27
# Find the average salary.
mean(company$salaries)









mean(company$salaries)


# PROBLEM 28
# Return employees who work in IT.

company[company$departments == "IT"]$employees 








company$employees[company$departments == "IT"]


# PROBLEM 29
# Increase all salaries by 10%.

company$salaries = company$salaries * 1.1








company$salaries <- company$salaries * 1.10
company


# PROBLEM 30
# Create a data frame from the company list.

data.frame(company)








company_df <- data.frame(
  Employee = company$employees,
  Salary = company$salaries,
  Department = company$departments
)

company_df