import mysql.connector
import csv

co= mysql.connector.connect(
    host="localhost",
    user="root",
    password="Ganesh#5522@",
    database="ecommerce"
)


cursor = co.cursor()


cursor.execute("select * from customers;")
y=cursor.fetchall()

l=[i[0] for i in cursor.description]
with open("customers.csv",'w',newline='',encoding='utf-8') as file:
    data=csv.writer(file)
    data.writerow(l)
    data.writerows(y)


cursor.execute("select * from Orders;")
a=cursor.fetchall()

l=[i[0] for i in cursor.description]
with open("orders.csv","w",newline='',encoding='utf-8') as file:
    data=csv.writer(file)
    data.writerow(l)
    data.writerows(a)



cursor.execute("select * from Products;")
s=cursor.fetchall()

l=[i[0] for i in cursor.description]
with open("products.csv",'w',newline='',encoding='utf-8') as file:
    data=csv.writer(file)
    data.writerow(l)
    data.writerows(s)




# | DAX Formula                                                                                           | Table You Should Create It In | Reason                             |
# | ----------------------------------------------------------------------------------------------------- | ----------------------------- | ---------------------------------- |
# | `Total Sales = SUMX(ecommerce_orders, ecommerce_orders[Quantity] * ecommerce_orders[Price])`          | **ecommerce_orders**          | Sales are based on order data      |
# | `Total Cost = SUMX(ecommerce_orders, ecommerce_orders[Quantity] * RELATED(ecommerce_products[Cost]))` | **ecommerce_orders**          | Orders table connects to products  |
# | `Total Profit = [Total Sales] - [Total Cost]`                                                         | **ecommerce_orders**          | Profit is a result of sales & cost |
# | `Total Discount = SUM(ecommerce_orders[Discount])`                                                    | **ecommerce_orders**          | Discount column exists in orders   |
# | `Average Selling Price = AVERAGE(ecommerce_orders[Price])`                                            | **ecommerce_orders**          | Price is in orders                 |
# | `Total Customers = DISTINCTCOUNT(ecommerce_orders[CustomerID])`                                       | **ecommerce_orders**          | CustomerID comes from orders       |
# | *(Optional)* `Total Products = DISTINCTCOUNT(ecommerce_orders[ProductID])`                            | **ecommerce_orders**          | ProductID from orders table        |

































