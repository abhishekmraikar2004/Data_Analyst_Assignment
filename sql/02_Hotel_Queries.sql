SELECT room_no, booking_date
FROM bookings
WHERE booking_date = (
    SELECT MAX(booking_date)
    FROM bookings
);


SELECT 
    SUM(bc.quantity * i.rate) AS total_billing
FROM bookings b
JOIN booking_commercials bc
ON b.booking_id = bc.booking_id
JOIN items i
ON bc.item_id = i.item_id
WHERE TO_CHAR(b.booking_date, 'MM-YYYY') = '11-2021';



SELECT 
    b.booking_id,
    SUM(bc.quantity * i.rate) AS total_bill
FROM bookings b
JOIN booking_commercials bc
ON b.booking_id = bc.booking_id
JOIN items i
ON bc.item_id = i.item_id
GROUP BY b.booking_id
HAVING SUM(bc.quantity * i.rate) > 1000;


SELECT *
FROM (
    SELECT 
        TO_CHAR(b.booking_date, 'MM-YYYY') AS month,
        i.item_name,
        SUM(bc.quantity) AS total_quantity,
        RANK() OVER (
            PARTITION BY TO_CHAR(b.booking_date, 'MM-YYYY')
            ORDER BY SUM(bc.quantity) DESC
        ) AS highest_rank,
        RANK() OVER (
            PARTITION BY TO_CHAR(b.booking_date, 'MM-YYYY')
            ORDER BY SUM(bc.quantity) ASC
        ) AS lowest_rank
    FROM bookings b
    JOIN booking_commercials bc
    ON b.booking_id = bc.booking_id
    JOIN items i
    ON bc.item_id = i.item_id
    GROUP BY 
        TO_CHAR(b.booking_date, 'MM-YYYY'),
        i.item_name
)
WHERE highest_rank = 1
OR lowest_rank = 1;





SELECT booking_id, total_bill
FROM (
    SELECT 
        b.booking_id,
        SUM(bc.quantity * i.rate) AS total_bill,
        DENSE_RANK() OVER (
            ORDER BY SUM(bc.quantity * i.rate) DESC
        ) AS bill_rank
    FROM bookings b
    JOIN booking_commercials bc
    ON b.booking_id = bc.booking_id
    JOIN items i
    ON bc.item_id = i.item_id
    GROUP BY b.booking_id
)
WHERE bill_rank = 2;