USE HotelSalesDB;

-- 1) The accounts team wants to check payments made via UPI to measure digital adoption.
Select * from Payments where PaymentMethod = 'UPI';

-- 2) List all unique first names of customers for a duplicate check.
Select distinct FirstName from Customers;

-- 3) Delete all rooms with Capacity = 1.
Delete from Bookings where RoomID in (Select RoomID from (Select RoomID from Rooms where Capacity = 1) as temp);

-- 4) Display each customer’s name and phone number together using CONCAT.
Select concat(FirstName, ' ', LastName, ' - ', Phone) as CustomerDetails from Customers;

-- 5) The booking office wants to see bookings where RoomID = 10 to check utilization of a specific room.
Select * from Bookings where RoomID = 10;

-- 6) Identify rooms whose Capacity is greater than the average Capacity of all rooms.
Select * from Rooms where Capacity > (select avg(Capacity) from Rooms);

-- 7) Create a VIEW StaffContact showing Staff FirstName, LastName, Role, and Phone.
Create view StaffContact as select FirstName, LastName, Role, Phone from Staff;

-- 8) The receptionist wants to offer Suite rooms under ₹7000 to business travelers.
Select * from Rooms where RoomType = 'Suite' and PricePerNight < 7000;

-- 9) The admin wants to see email addresses sorted by LastName from the Customers table.
Select Email from Customers order by LastName asc;

-- 10) Show staff full names combined into one column.
Select concat(FirstName, ' ', LastName) as FullName from Staff;


-- 11) Display all payment details in one line using CONCAT_WS.
Select concat_ws(' - ', PaymentID, BookingID, PaymentDate, PaymentMethod, Amount) as PaymentDetails from Payments;

-- 12) The hotel wants to display the 2 most expensive rooms for VIP guests.
Select * from Rooms order by PricePerNight desc limit 2;

-- 13) Show each BookingID with its CheckIn and CheckOut dates combined.
Select concat(BookingID, ' - ', CheckInDate, ' - ', CheckOutDate) as BookingDetails from Bookings;

-- 14) Finance wants to calculate the average Amount per PaymentMethod.
Select PaymentMethod, avg(Amount) as AverageAmount from Payments group by PaymentMethod;

-- 15) The analytics team wants to find the city where average CustomerID is greater than 50.
Select City, avg(CustomerID) as AverageCustomerID from Customers group by City having avg(CustomerID) > 50;

-- 16) Find bookings where TotalAmount exceeds the average TotalAmount. (Bookings subquery)
Select * from Bookings where TotalAmount > (select avg(TotalAmount) from Bookings);

-- 17) Display the last 2 added rooms from the Rooms table.
Select * from Rooms order by RoomID desc limit 2;

-- 18) The cashier wants a report of payments where Amount < ₹1500 for small transactions.
Select * from Payments where Amount < 1500;

-- 19) Management wants to list all customers who have made more than 5 bookings.
Select c.CustomerID, c.FirstName, c.LastName from Customers c join Bookings b on c.CustomerID = b.CustomerID group by c.CustomerID, c.FirstName, c.LastName having count(b.BookingID) > 5;

-- 20) Identify customers who live in the same city. (Customers self join)
Select c1.CustomerID, c1.FirstName, c1.LastName, c2.CustomerID as OtherCustomerID, c2.FirstName as OtherFirstName, c2.LastName as OtherLastName, c1.City from Customers c1 join Customers c2 on c1.City = c2.City and c1.CustomerID < c2.CustomerID;

-- 21) Show the total revenue handled by each StaffID.
Select b.StaffID, sum(p.Amount) as TotalRevenue from Bookings b join Payments p on b.BookingID = p.BookingID group by b.StaffID;

-- 22) The manager wants to see all customers from Mumbai to check city-wise marketing campaigns.
Select * from Customers where City = 'Mumbai';

-- 23) Display the 3 lowest booking amounts.
Select * from Bookings order by TotalAmount asc limit 3;

-- 24) Insert 5 new room records with type, price, and capacity into the Rooms table.
Insert into Rooms (RoomType, PricePerNight, Capacity) values ('Single', 1500, 1), ('Double', 2500, 2), ('Suite', 6000, 3), ('Deluxe', 4500, 2), ('Family', 5500, 4);

-- 25) Show all unique CustomerIDs from bookings.
Select distinct CustomerID from Bookings;

-- 26) Create a trigger to automatically delete a payment when its corresponding booking is deleted.
Delimiter //
Create trigger DeleteBookingPayments before delete on Bookings for each row
begin
    Delete from Payments where BookingID = OLD.BookingID;
end //
Delimiter ;

-- 27) The marketing team wants to update the FirstName of CustomerID = 30 to 'Rahul'.
Update Customers set FirstName = 'Rahul' where CustomerID = 30;

-- 28) List all bookings ordered by CheckInDate.
Select * from Bookings order by CheckInDate asc;

-- 29) Show all rooms where capacity is greater than 2.
Select * from Rooms where Capacity > 2;

-- 30) List staff emails ordered by their roles.
Select Email from Staff order by Role asc;

-- 31) Display each customer’s full name and city using CONCAT_WS.
Select concat_ws(' ', FirstName, LastName, City) as CustomerDetails from Customers;

-- 32) Show the first 4 customers’ full names only.
Select concat(FirstName, ' ', LastName) as FullName from Customers order by CustomerID asc limit 4;

-- 33) Show each staff’s role with their full name.
Select concat(FirstName, ' ', LastName) as FullName, Role from Staff;

-- 34) Management wants to find the average StaffID per role.
Select Role, avg(StaffID) as AverageStaffID from Staff group by Role;

-- 35) List all bookings handled by StaffID = 2.
Select * from Bookings where StaffID = 2;

-- 36) Display the first 3 staff alphabetically by their first names.
Select * from Staff order by FirstName asc limit 3;

-- 37) The front desk manager wants to see customers where FirstName = 'Amit' AND City = 'Nagpur' for personal attention.
Select * from Customers where FirstName = 'Amit' and City = 'Nagpur';

-- 38) Show all unique payment methods in descending order.
Select distinct PaymentMethod from Payments order by PaymentMethod desc;

-- 39) Insert 5 staff members into the Staff table with their role, phone, and email.
Insert into Staff (FirstName, LastName, Role, Phone, Email) values ('Rahul', 'Sharma', 'Manager', '9876543210', 'rahul@gmail.com'), ('Amit', 'Patil', 'Receptionist', '9876543211', 'amit@gmail.com'), ('Priya', 'Deshmukh', 'Accountant', '9876543212', 'priya@gmail.com'), ('Sneha', 'Joshi', 'Housekeeping', '9876543213', 'sneha@gmail.com'), ('Rohit', 'More', 'Security', '9876543214', 'rohit@gmail.com');

-- 40) The hotel manager wants to review bookings where CheckInDate is after '2024-01-01' to analyze recent occupancy.
Select * from Bookings where CheckInDate > '2024-01-01';

-- 41) List all customers whose FirstName is 'Rahul' for a loyalty program.
Select * from Customers where FirstName = 'Rahul';

-- 42) Show all unique room types offered by the hotel.
Select distinct RoomType from Rooms;

-- 43) Identify customers who spent more than 50,000 in total.
Select c.CustomerID, c.FirstName, c.LastName, sum(p.Amount) as TotalSpent from Customers c join Bookings b on c.CustomerID = b.CustomerID join Payments p on b.BookingID = p.BookingID group by c.CustomerID, c.FirstName, c.LastName having sum(p.Amount) > 50000;

-- 44) Delete all customers from the city 'TestCity'.
Delete from Customers where CustomerID in (Select CustomerID from (Select CustomerID from Customers where City = 'TestCity') as temp);

-- 45) Find rooms that have the same PricePerNight. (Rooms self join)
Select r1.RoomID, r1.RoomType, r1.PricePerNight, r2.RoomID as OtherRoomID, r2.RoomType as OtherRoomType from Rooms r1 join Rooms r2 on r1.PricePerNight = r2.PricePerNight and r1.RoomID < r2.RoomID;

-- 46) The manager wants to see staff whose Email ends with '@tcs.in' for corporate tie-ups.
Select * from Staff where Email like '%@tcs.in';

-- 47) The analytics team wants to list all cities where maximum CustomerID is more than 100.
Select City, max(CustomerID) as MaximumCustomerID from Customers group by City having max(CustomerID) > 100;

-- 48) Show all unique capacities in descending order.
Select distinct Capacity from Rooms order by Capacity desc;

-- 49) List staff working as Managers.
Select * from Staff where Role = 'Manager';

-- 50) Display each payment’s ID, Method, Amount in one line.
Select concat_ws(' - ', PaymentID, PaymentMethod, Amount) as PaymentDetails from Payments;

-- 51) Show the first 4 payments only.
Select * from Payments limit 4;

-- 52) The hotel manager wants to review rooms where PricePerNight is between ₹2000 and ₹4000 to offer discounts.
Select * from Rooms where PricePerNight between 2000 and 4000;

-- 53) List all bookings ordered by CheckInDate.
Select * from Bookings order by CheckInDate asc;

-- 54) Display all unique CustomerIDs from bookings.
Select distinct CustomerID from Bookings;

-- 55) The hotel manager wants to add new customer details. Insert 5 records with full details into the Customers table.
Insert into Customers (FirstName, LastName, Email, Phone, City) values ('Rahul', 'Sharma', 'rahul.sharma@gmail.com', '9876543210', 'Mumbai'), ('Amit', 'Patil', 'amit.patil@gmail.com', '9876543211', 'Pune'), ('Priya', 'Deshmukh', 'priya.deshmukh@gmail.com', '9876543212', 'Nashik'), ('Sneha', 'Joshi', 'sneha.joshi@gmail.com', '9876543213', 'Nagpur'), ('Rohit', 'More', 'rohit.more@gmail.com', '9876543214', 'Delhi');

-- 56) Show the last 2 staff hired.
Select * from Staff order by StaffID desc limit 2;

-- 57) Identify rooms with PricePerNight higher than the maximum PricePerNight of rooms with Capacity = 2. (Rooms subquery)
Select * from Rooms where PricePerNight > (select max(PricePerNight) from Rooms where Capacity = 2);

-- 58) The HR team wants to see staff whose Role is not 'Chef' for role reallocation.
Select * from Staff where Role != 'Chef';

-- 59) Show all unique cities in descending order from the Customers table.
Select distinct City from Customers order by City desc;

-- 60) Display the phone number of the Waiter only.
Select Phone from Staff where Role = 'Waiter';

-- 61) Display the last 2 bookings in the table.
Select * from Bookings order by BookingID desc limit 2;

-- 62) The marketing team wants to see customers living in Delhi or Chennai for targeted promotions.
Select * from Customers where City in ('Delhi', 'Chennai');

-- 63) Show all rooms where RoomType != 'Family' to plan renovations.
Select * from Rooms where RoomType != 'Family';

-- 64) List staff emails ordered by their roles.
Select Email from Staff order by Role asc;

-- 65) Display all unique payment methods.
Select distinct PaymentMethod from Payments;

-- 66) The receptionist wants a list of customers whose Phone starts with '98' for mobile offers.
Select * from Customers where Phone like '98%';

-- 67) Show the 3 cheapest rooms available for budget travelers.
Select * from Rooms order by PricePerNight asc limit 3;

-- 68) Display the last 2 payments.
Select * from Payments order by PaymentID desc limit 2;

-- 69) Management wants to know which unique cities customers come from.
Select distinct City from Customers;

-- 70) List all bookings where TotalAmount > 5000.
Select * from Bookings where TotalAmount > 5000;

-- 71) Display each staff’s Role with their Email in one column.
Select concat_ws(' - ', Role, Email) as StaffDetails from Staff;

-- 72) Show the first 4 staff full names.
Select concat(FirstName, ' ', LastName) as FullName from Staff limit 4;

-- 73) Find bookings where TotalAmount is greater than all bookings made by CustomerID = 10.
Select * from Bookings where TotalAmount > all (select TotalAmount from Bookings where CustomerID = 10);

-- 74) List rooms with capacity >= 3 for family bookings.
Select * from Rooms where Capacity >= 3;

-- 75) Display the RoomType and Price of only Suite rooms.
Select RoomType, PricePerNight from Rooms where RoomType = 'Suite';

-- 76) The cashier wants to see payments with Amount between ₹2000 and ₹7000 for mid-range billing checks.
Select * from Payments where Amount between 2000 and 7000;

-- 77) Insert 5 booking records into the Bookings table with all details.
Insert into Bookings (CustomerID, RoomID, StaffID, CheckInDate, CheckOutDate, TotalAmount) values (1, 1, 1, '2026-12-10', '2026-12-12', 5000), (2, 2, 2, '2026-12-11', '2026-12-13', 6000), (3, 3, 3, '2026-12-12', '2026-12-14', 7000), (4, 4, 4, '2026-12-13', '2026-12-15', 8000), (5, 5, 5, '2026-12-14', '2026-12-16', 9000);

-- 78) Display the 3 lowest payments made by customers.
Select * from Payments order by Amount asc limit 3;

-- 79) Show each booking’s BookingID with TotalAmount using CONCAT.
Select concat(BookingID, ' - ', TotalAmount) as BookingDetails from Bookings;

-- 80) Show all unique RoomIDs in descending order.
Select distinct RoomID from Bookings order by RoomID desc;

-- 81) Display each room’s RoomType and Price using CONCAT_WS.
Select concat_ws(' - ', RoomType, PricePerNight) as RoomDetails from Rooms;

-- 82) The admin wants to delete all bookings handled by StaffID = 3.
Delete from Bookings where StaffID = 3;

-- 83) Show customers whose FirstName length > 5 characters for a name-pattern study.
Select * from Customers where length(FirstName) > 5;

-- 84) Show all unique roles available in the hotel.
Select distinct Role from Staff;

-- 85) List all rooms where capacity is greater than 2.
Select * from Rooms where Capacity > 2;

-- 86) Display each payment’s ID with Amount using CONCAT.
Select concat(PaymentID, ' - ', Amount) as PaymentDetails from Payments;

-- 87) List all Card payments from the Payments table.
Select * from Payments where PaymentMethod = 'Card';

-- 88) Delete all customers whose Email ends with '@test.com' as invalid.
Delete from Customers where CustomerID in (Select CustomerID from (Select CustomerID from Customers where Email like '%@test.com') as temp);

-- 89) The hotel manager wants to review bookings where CheckOutDate before '2023-12-31' to measure old occupancy.
Select * from Bookings where CheckOutDate < '2023-12-31';

-- 90) The front office manager needs to list rooms with capacity = 2 for couples.
Select * from Rooms where Capacity = 2;

-- 91) Show all unique capacities in descending order.
Select distinct Capacity from Rooms order by Capacity desc;

-- 92) The operations team wants to find the minimum TotalAmount in bookings.
Select min(TotalAmount) as MinimumTotalAmount from Bookings;

-- 93) Display all rooms by capacity in ascending order.
Select * from Rooms order by Capacity asc;

-- 94) Show each booking’s BookingID with TotalAmount using CONCAT.
Select concat(BookingID, ' - ', TotalAmount) as BookingDetails from Bookings;

-- 95) The operations head wants to see rooms with Capacity = 4 AND PricePerNight > ₹6000 for premium family packages.
Select * from Rooms where Capacity = 4 and PricePerNight > 6000;

-- 96) Show staff full names combined into one column.
Select concat(FirstName, ' ', LastName) as FullName from Staff;

-- 97) The accounts team wants to see bookings where the TotalAmount is greater than ₹10,000 to track high-value customers.
Select * from Bookings where TotalAmount > 10000;

-- 98) Show all unique payment methods in descending order.
Select distinct PaymentMethod from Payments order by PaymentMethod desc;

-- 99) List staff members who share the same Role. (Staff self join)
Select s1.StaffID, s1.FirstName, s1.LastName, s1.Role, s2.StaffID as OtherStaffID, s2.FirstName as OtherFirstName, s2.LastName as OtherLastName from Staff s1 join Staff s2 on s1.Role = s2.Role and s1.StaffID < s2.StaffID;

-- 100) Show customer first name, last name, and TotalAmount of their bookings using JOIN between Customers and Bookings.
Select c.FirstName, c.LastName, b.TotalAmount from Customers c join Bookings b on c.CustomerID = b.CustomerID;

-- 101) Display the first 4 bookings only.
Select * from Bookings limit 4;

-- 102) Show all unique staff first names.
Select distinct FirstName from Staff;

-- 103) Insert 5 new room records with type, price, and capacity into the Rooms table.
Insert into Rooms (RoomType, PricePerNight, Capacity) values ('Single', 1800, 1), ('Double', 2800, 2), ('Suite', 6500, 3), ('Deluxe', 4800, 2), ('Family', 7000, 4);

-- 104) Display each customer’s full name and city using CONCAT_WS.
Select concat_ws(' - ', concat(FirstName, ' ', LastName), City) as CustomerDetails from Customers;

-- 105) Show all unique cities in descending order from the Customers table.
Select distinct City from Customers order by City desc;

-- 106) The analytics team wants to list all cities where maximum CustomerID is more than 100.
Select City, max(CustomerID) as MaximumCustomerID from Customers group by City having max(CustomerID) > 100;

-- 107) The HR team wants to see staff whose FirstName is 'Priya' for employee recognition.
Select * from Staff where FirstName = 'Priya';

-- 108) Display the last 2 staff members from the Staff table.
Select * from Staff order by StaffID desc limit 2;

-- 109) Create a VIEW BookingSummary showing BookingID, CustomerID, RoomID, and TotalAmount.
Create view BookingSummary as select BookingID, CustomerID, RoomID, TotalAmount from Bookings;

-- 110) Show all unique RoomIDs in descending order.
Select distinct RoomID from Bookings order by RoomID desc;

-- 111) Display each staff’s role with their full name.
Select concat(FirstName, ' ', LastName) as FullName, Role from Staff;

-- 112) The receptionist wants to offer Suite rooms under ₹7000 to business travelers.
Select * from Rooms where RoomType = 'Suite' and PricePerNight < 7000;

-- 113) Display the first 3 staff alphabetically by their first names.
Select * from Staff order by FirstName asc limit 3;

-- 114) List all bookings ordered by CheckInDate.
Select * from Bookings order by CheckInDate asc;

-- 115) Show all unique StaffIDs from the bookings.
Select distinct StaffID from Bookings;

-- 116) Display the first 4 customers’ full names only.
Select concat(FirstName, ' ', LastName) as FullName from Customers order by CustomerID asc limit 4;

-- 117) Show all unique room types offered by the hotel.
Select distinct RoomType from Rooms;

-- 118) Display the phone number of the Waiter only.
Select Phone from Staff where Role = 'Waiter';

-- 119) Show all bookings where TotalAmount > 5000.
Select * from Bookings where TotalAmount > 5000;

-- 120) The HR team wants to update Role = 'Senior Manager' where StaffID = 12.
Update Staff set Role = 'Senior Manager' where StaffID = 12;

-- 121) List all staff working as Managers.
Select * from Staff where Role = 'Manager';

-- 122) Show the last 2 registered customers for follow-up.
Select * from Customers order by CustomerID desc limit 2;

-- 123) Display each booking’s BookingID with TotalAmount using CONCAT.
Select concat(BookingID, ' - ', TotalAmount) as BookingDetails from Bookings;

-- 124) Insert 5 staff members into the Staff table with their role, phone, and email.
Insert into Staff (FirstName, LastName, Role, Phone, Email) values ('Karan', 'Shinde', 'Manager', '9876543215', 'karan.shinde@gmail.com'), ('Neha', 'Patil', 'Receptionist', '9876543216', 'neha.patil@gmail.com'), ('Aakash', 'Jadhav', 'Accountant', '9876543217', 'aakash.jadhav@gmail.com'), ('Pooja', 'More', 'Housekeeping', '9876543218', 'pooja.more@gmail.com'), ('Vikas', 'Pawar', 'Security', '9876543219', 'vikas.pawar@gmail.com');

-- 125) Display the RoomType and Price of only Suite rooms.
Select RoomType, PricePerNight from Rooms where RoomType = 'Suite';

-- 126) The admin wants to delete all payments linked to BookingID = 15.
Delete from Payments where BookingID = 15;

-- 127) Display all unique capacities in descending order.
Select distinct Capacity from Rooms order by Capacity desc;

-- 128) Show the first 4 rooms sorted alphabetically by RoomType.
Select * from Rooms order by RoomType asc limit 4;

-- 129) The cashier wants a report of payments where Amount < ₹1500 for small transactions.
Select * from Payments where Amount < 1500;

-- 130) Show each booking’s BookingID with TotalAmount using CONCAT.
Select concat(BookingID, ' - ', TotalAmount) as BookingDetails from Bookings;

-- 131) Display the last 2 added rooms from the Rooms table.
Select * from Rooms order by RoomID desc limit 2;

-- 132) List all customers whose FirstName = 'Amit' AND City = 'Nagpur' for personal attention.
Select * from Customers where FirstName = 'Amit' and City = 'Nagpur';

-- 133) Insert 5 new customer details into the Customers table.
Insert into Customers (FirstName, LastName, Email, Phone, City) values ('Karan', 'Shinde', 'karan.shinde@gmail.com', '9876543220', 'Mumbai'), ('Neha', 'Patil', 'neha.patil@gmail.com', '9876543221', 'Pune'), ('Aakash', 'Jadhav', 'aakash.jadhav@gmail.com', '9876543222', 'Nashik'), ('Pooja', 'More', 'pooja.more@gmail.com', '9876543223', 'Nagpur'), ('Vikas', 'Pawar', 'vikas.pawar@gmail.com', '9876543224', 'Delhi');

-- 134) Show staff full names combined into one column.
Select concat(FirstName, ' ', LastName) as FullName from Staff;

-- 135) Show all room details separated by commas using CONCAT_WS.
Select concat_ws(', ', RoomID, RoomType, PricePerNight, Capacity) as RoomDetails from Rooms;

-- 136) Display each customer’s name and phone number together using CONCAT.
Select concat(FirstName, ' ', LastName, ' - ', Phone) as CustomerDetails from Customers;

-- 137) Display all payment details in one line using CONCAT_WS.
Select concat_ws(' - ', PaymentID, BookingID, PaymentDate, PaymentMethod, Amount) as PaymentDetails from Payments;

-- 138) Show the last 2 bookings in the table.
Select * from Bookings order by BookingID desc limit 2;

-- 139) List all payments ordered by PaymentDate.
Select * from Payments order by PaymentDate asc;

-- 140) Show the 2 highest payments received.
Select * from Payments order by Amount desc limit 2;

-- 141) The marketing team wants to check customers whose FirstName is 'Rahul' for a loyalty program.
Select * from Customers where FirstName = 'Rahul';

-- 142) Display each PaymentID with its method using CONCAT.
Select concat(PaymentID, ' - ', PaymentMethod) as PaymentDetails from Payments;

-- 143) The operations team wants to list all PaymentMethods used more than 5 times.
Select PaymentMethod, count(*) as TotalPayments from Payments group by PaymentMethod having count(*) > 5;

-- 144) Show the 2 most expensive rooms for VIP guests.
Select * from Rooms order by PricePerNight desc limit 2;

-- 145) Show each room’s RoomType and Price using CONCAT_WS.
Select concat_ws(' - ', RoomType, PricePerNight) as RoomDetails from Rooms;

-- 146) Display the first 3 staff alphabetically by their first names.
Select * from Staff order by FirstName asc limit 3;

-- 147) List all bookings handled by StaffID = 2.
Select * from Bookings where StaffID = 2;

-- 148) The analytics team wants to find the city where average CustomerID is greater than 50.
Select City, avg(CustomerID) as AverageCustomerID from Customers group by City having avg(CustomerID) > 50;

-- 149) The hotel wants to display the 2 most expensive rooms for VIP guests.
Select * from Rooms order by PricePerNight desc limit 2;

-- 150) Show all unique first names of customers for a duplicate check.
Select distinct FirstName from Customers;

-- 151) Show all unique roles in descending order.
Select distinct Role from Staff order by Role desc;

-- 152) Identify rooms whose Capacity is greater than the average Capacity of all rooms. (Rooms subquery)
Select * from Rooms where Capacity > (select avg(Capacity) from Rooms);

-- 153) Display all rooms by capacity in ascending order.
Select * from Rooms order by Capacity asc;

-- 154) Display the first 4 payments only.
Select * from Payments limit 4;

-- 155) Show each payment’s ID, Method, Amount in one line.
Select concat_ws(' - ', PaymentID, PaymentMethod, Amount) as PaymentDetails from Payments;

-- 156) List all bookings where TotalAmount > 5000.
Select * from Bookings where TotalAmount > 5000;

-- 157) Find all customers whose CustomerID is greater than the average CustomerID. (Customers subquery)
Select * from Customers where CustomerID > (select avg(CustomerID) from Customers);

-- 158) The HR manager wants to see staff whose Role is not 'Chef' for role reallocation.
Select * from Staff where Role != 'Chef';

-- 159) The accounts team wants to check bookings where TotalAmount is greater than ₹10,000.
Select * from Bookings where TotalAmount > 10000;

-- 160) Display each staff’s role with their full name.
Select concat(FirstName, ' ', LastName) as FullName, Role from Staff;

-- 161) List staff members who share the same Role. (Staff self join)
Select s1.StaffID, s1.FirstName, s1.LastName, s1.Role, s2.StaffID as OtherStaffID, s2.FirstName as OtherFirstName, s2.LastName as OtherLastName from Staff s1 join Staff s2 on s1.Role = s2.Role and s1.StaffID < s2.StaffID;

-- 162) Show Customer Name and Payment Amount by joining Customers, Bookings, and Payments.
Select concat(c.FirstName, ' ', c.LastName) as CustomerName, p.Amount as PaymentAmount from Customers c join Bookings b on c.CustomerID = b.CustomerID join Payments p on b.BookingID = p.BookingID;

-- 163) Display all bookings where TotalAmount > 5000.
Select * from Bookings where TotalAmount > 5000;

-- 164) The front desk wants to see customers whose Phone starts with '98'.
Select * from Customers where Phone like '98%';

-- 165) Identify customers who live in the same city. (Customers self join)
Select c1.CustomerID, c1.FirstName, c1.LastName, c2.CustomerID as OtherCustomerID, c2.FirstName as OtherFirstName, c2.LastName as OtherLastName, c1.City from Customers c1 join Customers c2 on c1.City = c2.City and c1.CustomerID < c2.CustomerID;

-- 166) The operations manager wants to check bookings with CheckOutDate before '2023-12-31'.
Select * from Bookings where CheckOutDate < '2023-12-31';

-- 167) Display all unique StaffIDs from the bookings.
Select distinct StaffID from Bookings;

-- 168) Create a VIEW OnlinePayments showing all payments made by PaymentMethod = 'Online'.
Create view OnlinePayments as select * from Payments where PaymentMethod = 'Online';

-- 169) Display all unique payment methods in descending order.
Select distinct PaymentMethod from Payments order by PaymentMethod desc;

-- 170) Display each payment’s ID with Amount using CONCAT.
Select concat(PaymentID, ' - ', Amount) as PaymentDetails from Payments;

-- 171) Show all unique RoomIDs in descending order.
Select distinct RoomID from Bookings order by RoomID desc;

-- 172) The analytics team wants to list all cities where maximum CustomerID is more than 100.
Select City, max(CustomerID) as MaximumCustomerID from Customers group by City having max(CustomerID) > 100;

-- 173) List staff emails ordered by their roles.
Select Email from Staff order by Role asc;

-- 174) Find bookings where TotalAmount exceeds the average TotalAmount. (Bookings subquery)
Select * from Bookings where TotalAmount > (select avg(TotalAmount) from Bookings);

-- 175) Show all rooms where PricePerNight > ₹5000 for premium customer recommendations.
Select * from Rooms where PricePerNight > 5000;

-- 176) Show all unique capacities in descending order.
Select distinct Capacity from Rooms order by Capacity desc;

-- 177) Display the first 4 rooms sorted alphabetically by RoomType.
Select * from Rooms order by RoomType asc limit 4;

-- 178) Show all unique staff first names.
Select distinct FirstName from Staff;

-- 179) Identify rooms with PricePerNight higher than the maximum PricePerNight of rooms with Capacity = 2. (Rooms subquery)
Select * from Rooms where PricePerNight > (select max(PricePerNight) from Rooms where Capacity = 2);

-- 180) Show all unique cities in descending order from the Customers table.
Select distinct City from Customers order by City desc;

-- 181) List all bookings where TotalAmount > 5000.
Select * from Bookings where TotalAmount > 5000;

-- 182) Show PaymentID, Customer Name, and BookingID for payments made using 'Credit Card'.
Select p.PaymentID, concat(c.FirstName, ' ', c.LastName) as CustomerName, b.BookingID from Payments p join Bookings b on p.BookingID = b.BookingID join Customers c on b.CustomerID = c.CustomerID where p.PaymentMethod = 'Credit Card';

-- 183) Display each booking’s BookingID with TotalAmount using CONCAT.
Select concat(BookingID, ' - ', TotalAmount) as BookingDetails from Bookings;

-- 184) Show all bookings handled by StaffID = 2.
Select * from Bookings where StaffID = 2;

-- 185) Display the last 2 added rooms from the Rooms table.
Select * from Rooms order by RoomID desc limit 2;

-- 186) List all rooms where capacity is greater than 2.
Select * from Rooms where Capacity > 2;

-- 187) Display the last 2 staff members from the Staff table.
Select * from Staff order by StaffID desc limit 2;

-- 188) Show all unique roles available in the hotel.
Select distinct Role from Staff;

-- 189) Display the last 2 payments.
Select * from Payments order by PaymentID desc limit 2;

-- 190) The manager wants to see bookings where CustomerID IN (2,4,6,8) to track repeat guests.
Select * from Bookings where CustomerID in (2, 4, 6, 8);

-- 191) Show all unique first names of customers for a duplicate check.
Select distinct FirstName from Customers;

-- 192) Display all bookings where TotalAmount > 5000.
Select * from Bookings where TotalAmount > 5000;

-- 193) The admin wants to delete all payments where Amount < 1000.
Delete from Payments where PaymentID in (Select PaymentID from (Select PaymentID from Payments where Amount < 1000) as temp);

-- 194) Display all unique RoomIDs in descending order.
Select distinct RoomID from Bookings order by RoomID desc;

-- 195) List customers who made more than 5 bookings.
Select c.CustomerID, c.FirstName, c.LastName from Customers c join Bookings b on c.CustomerID = b.CustomerID group by c.CustomerID, c.FirstName, c.LastName having count(b.BookingID) > 5;

-- 196) Display all rooms by capacity in ascending order.
Select * from Rooms order by Capacity asc;

-- 197) Show each booking’s BookingID with TotalAmount using CONCAT.
Select concat(BookingID, ' - ', TotalAmount) as BookingDetails from Bookings;

-- 198) List all staff working as Managers.
Select * from Staff where Role = 'Manager';

-- 199) Show customers whose FirstName length > 5 characters for a name-pattern study.
Select * from Customers where length(FirstName) > 5;

-- 200) Display all unique capacities in descending order.
Select distinct Capacity from Rooms order by Capacity desc;

-- 201) List staff members who share the same Role. (Staff self join)
Select s1.StaffID, s1.FirstName, s1.LastName, s1.Role, s2.StaffID as OtherStaffID, s2.FirstName as OtherFirstName, s2.LastName as OtherLastName from Staff s1 join Staff s2 on s1.Role = s2.Role and s1.StaffID < s2.StaffID;

-- 202) Show PaymentID, Customer Name, and BookingID for payments made using 'Credit Card'.
Select p.PaymentID, concat(c.FirstName, ' ', c.LastName) as CustomerName, b.BookingID from Payments p join Bookings b on p.BookingID = b.BookingID join Customers c on b.CustomerID = c.CustomerID where p.PaymentMethod = 'Credit Card';

-- 203) Display the first 4 payments only.
Select * from Payments limit 4;

-- 204) Show each payment’s ID, Method, Amount in one line.
Select concat_ws(' - ', PaymentID, PaymentMethod, Amount) as PaymentDetails from Payments;

-- 205) Create a VIEW HighValueBookings showing all bookings with TotalAmount > 20,000.
Create view HighValueBookings as select * from Bookings where TotalAmount > 20000;

-- 206) Create a trigger to automatically delete a payment when its corresponding booking is deleted.
Delimiter //
Create trigger DeletePaymentsOnBookingDelete before delete on Bookings for each row
begin
    Delete from Payments where BookingID = OLD.BookingID;
end //
Delimiter ;

-- 207) Create a trigger to prevent insertion of a booking where CheckOutDate < CheckInDate.
Delimiter //
Create trigger CheckBookingDates before insert on Bookings for each row
begin
    if NEW.CheckOutDate < NEW.CheckInDate then
        signal sqlstate '45000' set message_text = 'CheckOutDate cannot be earlier than CheckInDate';
    end if;
end //
Delimiter ;

-- 208) Create a trigger to automatically update TotalAmount in Bookings when a payment is inserted in Payments.
Delimiter //
Create trigger UpdateBookingTotalAfterPayment after insert on Payments for each row
begin
    Update Bookings set TotalAmount = (select sum(Amount) from Payments where BookingID = NEW.BookingID) where BookingID = NEW.BookingID;
end //
Delimiter ;