USE project_customer_behaviour;
select * from olaride_da limit 5;

SHOW COLUMNS FROM olaride_da;

-- Retrieve all successful bookings:
Select * From olaride_da
Where Booking_Status = "Success";

-- Find the average distance travelled by each vehicle type
Select Vehicle_Type, 
Round(Avg(Ride_Distance),2) as avg_distance 
From olaride_da
Group By Vehicle_Type;

-- Get the total number of cancelled rides by customers:
Select Count(*) as cancelled_ride_bycustomers From olaride_da
Where Booking_Status = 'Cancelled by Customer';

-- List the top 5 customers who booked the highest number of rides:
Select Customer_ID, Count(Booking_ID) as total_rides
From olaride_da
Group By Customer_ID
Order By total_rides DESC Limit 5;

-- Get the number of rides cancelled by drivers due to personal and car-related issues:
Select Count(*) from olaride_da
Where Reason_for_cancelling_by_Driver = 'Personal & Car related issues';

-- Find the maximum and minimum driver ratings for Prime Sedan bookings:
Select 
  Max(Driver_Ratings) As Max_Rating,
  Min(Driver_Ratings) As Min_Rating
From olaride_da
Where 
  Vehicle_Type = 'Prime Sedan' 
  And Driver_Ratings Is Not Null;
  
-- Find the average customer rating per vehicle type:
Select Vehicle_Type, 
Round(Avg(Customer_Rating), 2) As Avg_Customer_Rating
From olaride_da
Where Customer_Rating Is Not Null
Group By Vehicle_Type;

-- Calculate the total booking value of rides completed successfully: 
Select Round(Sum(Booking_Value), 2) As Total_Booking_Value
From olaride_da
Where booking_status = 'Success';

-- List all incomplete rides along with the reason
Select Booking_Id, Incomplete_Rides_Reason
From olaride_da
Where Incomplete_Rides = '1';

-- which issues are the major reason for incomplete rides
Select Incomplete_Rides_Reason, count(*) as cancellation_count
From olaride_da
Where Incomplete_Rides = '1'
group by Incomplete_Rides_Reason
order by cancellation_count desc;