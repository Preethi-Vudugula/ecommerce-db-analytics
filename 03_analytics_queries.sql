INSERT INTO prj_Categories VALUES
(1,'Electronics'),(2,'Books'),(3,'Clothing'),(4,'Home Appliances'),(5,'Toys'),(6,'Sports Equipment');

INSERT INTO prj_Suppliers VALUES
(1,'TechSupply Inc.','techsupply@example.com'),(2,'GadgetWorld','gadgetworld@example.com'),
(3,'ElectroServe','info@electroserve.com'),(4,'DeviceHub','contact@devicehub.com'),
(5,'NovaTronics','support@novatronics.com'),(6,'GearUp Electronics','hello@gearup.com');

INSERT INTO prj_Customers VALUES
(1,'John','Doe','john.doe@gmail.com','123-456-7890','123 Main Street'),
(2,'Jane','Smith','jane.smith@yahoo.com','321-654-0987','456 Elm Street'),
(3,'Michael','Johnson','mike.johnson@hotmail.com','555-123-4567','789 Oak Avenue'),
(4,'Emily','Brown','emily.brown@gmail.com','444-987-6543','321 Maple Drive'),
(5,'Chris','Davis','chris.davis@gmail.com','333-678-9012','987 Pine Street'),
(6,'Anna','Wilson','anna.wilson@gmail.com','222-543-2109','654 Birch Lane');

INSERT INTO prj_Products VALUES
(1,'Smartphone',699.99,50,1,1),(2,'Novel - Fiction',19.99,120,2,2),
(3,'Jeans',49.99,200,3,3),(4,'Blender',89.99,80,4,4),
(5,'Lego Set',59.99,150,5,5),(6,'Football',29.99,100,6,6);

INSERT INTO prj_Orders VALUES
(101,'2025-03-15',1),(102,'2025-03-17',2),(103,'2025-03-18',3),
(104,'2025-03-20',4),(105,'2025-03-22',5),(106,'2025-03-25',6);

INSERT INTO prj_OrderDetails VALUES
(1,101,1,2),(2,101,2,1),(3,102,3,3),(4,103,4,1),
(5,104,5,4),(6,105,6,2),(7,106,1,1),(8,106,5,2);
