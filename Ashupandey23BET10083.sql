DROP TABLE IF EXISTS FeePay;

CREATE TABLE FeePay (
    pay_id INT PRIMARY KEY,
    S_name VARCHAR(100) NOT NULL,
    amount DECIMAL(10,2) CHECK (amount > 0),
    payment_date DATE NOT NULL
);


START TRANSACTION;

INSERT INTO FeePay (pay_id, S_name, amount, payment_date)
VALUES (1, 'Ashish', 5000.00, '2024-06-01');

INSERT INTO FeePay (pay_id, S_name, amount, payment_date)
VALUES (2, 'Smaran', 4500.00, '2024-06-02');

INSERT INTO FeePay (pay_id, S_name, amount, payment_date)
VALUES (3, 'Vaibhav', 5500.00, '2024-06-03');


COMMIT;

SELECT 'After COMMIT (Successful Transaction)' AS info;
SELECT * FROM FeePay;


START TRANSACTION;


INSERT INTO FeePay (pay_id, S_name, amount, payment_date)
VALUES (4, 'Kiran', 4000.00, '2024-06-04');

INSERT INTO FeePay (pay_id, S_name, amount, payment_date)
VALUES (1, 'DuplicateID', -1000.00, '2024-06-05');

ROLLBACK;


SELECT 'After ROLLBACK (Failed Transaction)' AS info;
SELECT * FROM FeePay;