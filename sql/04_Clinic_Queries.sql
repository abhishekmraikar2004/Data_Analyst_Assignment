SELECT 
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
GROUP BY sales_channel;



SELECT 
    TO_CHAR(sale_date, 'MM-YYYY') AS month,
    SUM(amount) AS total_revenue
FROM clinic_sales
GROUP BY TO_CHAR(sale_date, 'MM-YYYY');


SELECT 
    r.month,
    r.total_revenue,
    e.total_expense,
    (r.total_revenue - e.total_expense) AS profit_loss
FROM
(
    SELECT 
        TO_CHAR(sale_date, 'MM-YYYY') AS month,
        SUM(amount) AS total_revenue
    FROM clinic_sales
    GROUP BY TO_CHAR(sale_date, 'MM-YYYY')
) r
JOIN
(
    SELECT 
        TO_CHAR(expense_date, 'MM-YYYY') AS month,
        SUM(amount) AS total_expense
    FROM expenses
    GROUP BY TO_CHAR(expense_date, 'MM-YYYY')
) e
ON r.month = e.month;


SELECT 
    d.doctor_name,
    SUM(cs.amount) AS total_revenue
FROM clinic_sales cs
JOIN appointments a
ON cs.appointment_id = a.appointment_id
JOIN doctors d
ON a.doctor_id = d.doctor_id
GROUP BY d.doctor_name;



SELECT month, total_revenue
FROM
(
    SELECT 
        TO_CHAR(sale_date, 'MM-YYYY') AS month,
        SUM(amount) AS total_revenue,
        RANK() OVER (ORDER BY SUM(amount) DESC) rnk
    FROM clinic_sales
    GROUP BY TO_CHAR(sale_date, 'MM-YYYY')
)
WHERE rnk = 1;