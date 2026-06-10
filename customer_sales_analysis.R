install.packages("DBI")
install.packages("RMySQL") # or alternatively "RMariaDB" depending on your MySQL database
library(DBI)
library(RMySQL) # or library(RMariaDB)

# Load required libraries
library(DBI)
library(RMySQL) # or library(RMariaDB) if using MariaDB

# Connect to the database
conn <- dbConnect(MySQL(), 
                  user = Sys.getenv("DB_USER"),
                  password = Sys.getenv("DB_PASSWORD"),
                  dbname = Sys.getenv("DB_NAME"),
                  host = Sys.getenv("DB_HOST"))

# Write and execute your query
query <- "
SELECT c.CustomerID, c.FirstName, c.LastName, SUM(p.Price * od.Quantity) AS TotalSales
FROM prj_Customers c
INNER JOIN prj_Orders o ON c.CustomerID = o.CustomerID
INNER JOIN prj_OrderDetails od ON o.OrderID = od.OrderID
INNER JOIN prj_Products p ON od.ProductID = p.ProductID
GROUP BY c.CustomerID, c.FirstName, c.LastName;
"

result <- dbGetQuery(conn, query)

# Display the query results
print(result)

# Disconnect from database
dbDisconnect(conn)

library(DBI)
install.packages("RMySQL")
library(RMySQL)
