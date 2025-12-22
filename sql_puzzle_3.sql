CREATE OR REPLACE TABLE loans (
 loan_id INT,
 customer_id INT,
 loan_amount DECIMAL(10, 2),
 due_date DATE
);
CREATE OR REPLACE TABLE payments (
 amount_paid DECIMAL(10, 2),
 loan_id INT,
 payment_date DATE,
 payment_id INT
);
INSERT INTO loans (loan_id, customer_id, loan_amount, due_date) VALUES
(1, 101, 1000.00, '2024-12-31'),
(2, 102, 2000.00, '2025-01-31'),
(3, 103, 1500.00, '2025-02-28');
INSERT INTO payments (amount_paid, loan_id, payment_date, payment_id) VALUES
(500.00, 1, '2024-06-15', 1),
(500.00, 1, '2024-12-30', 2),
(1000.00, 2, '2024-12-30', 3),
(1500.00, 3, '2025-03-15', 4);
SELECT * FROM loans;
SELECT * FROM payments;
SELECT
    l.loan_id,
    l.loan_amount,
    l.due_date,
    CASE
        WHEN SUM(p.amount_paid)>=l.loan_amount THEN 1
        ELSE 0
    END AS fully_paid_flag,
    CASE
        WHEN SUM(p.amount_paid)>=l.loan_amount AND MAX(p.payment_date)<=l.due_date THEN 1
        ELSE 0
    END AS on_time_flag
FROM loans l INNER JOIN payments p ON l.loan_id=p.loan_id
GROUP BY l.loan_id,loan_amount,l.due_date
ORDER BY l.loan_id;
