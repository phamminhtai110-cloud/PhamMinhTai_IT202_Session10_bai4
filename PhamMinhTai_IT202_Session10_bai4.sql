-- =========================================
-- TẠO DATABASE
-- =========================================
CREATE DATABASE PharmacyDB;
USE PharmacyDB;

-- =========================================
-- TẠO BẢNG KHO DƯỢC
-- =========================================
CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

-- =========================================
-- CHÈN DỮ LIỆU MẪU
-- =========================================
INSERT INTO Pharmacy_Inventory
(Drug_Name, Batch_Number, Expiry_Date, Quantity)
VALUES
('Paracetamol', 'B001', '2026-01-15', 500),
('Paracetamol', 'B002', '2025-11-20', 300),
('Amoxicillin', 'A101', '2025-08-10', 200),
('Vitamin C', 'V201', '2027-03-01', 1000),
('Paracetamol Extra', 'B003', '2025-09-05', 150);

-- =========================================
-- KIỂM TRA TRUY VẤN CHƯA CÓ INDEX
-- =========================================
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

-- =========================================
-- TẠO 2 INDEX ĐƠN LẺ
-- =========================================
CREATE INDEX idx_drug_name
ON Pharmacy_Inventory(Drug_Name);

CREATE INDEX idx_expiry_date
ON Pharmacy_Inventory(Expiry_Date);

-- =========================================
-- KIỂM TRA EXPLAIN SAU INDEX ĐƠN
-- =========================================
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

-- =========================================
-- XÓA INDEX ĐƠN
-- =========================================
DROP INDEX idx_drug_name
ON Pharmacy_Inventory;

DROP INDEX idx_expiry_date
ON Pharmacy_Inventory;

-- =========================================
-- TẠO COMPOSITE INDEX
-- =========================================
CREATE INDEX idx_drug_expiry
ON Pharmacy_Inventory(Drug_Name, Expiry_Date);

-- =========================================
-- KIỂM TRA EXPLAIN SAU COMPOSITE INDEX
-- =========================================
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

-- =========================================
-- TRUY VẤN TÌM KIẾM THUỐC
-- =========================================
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name = 'Paracetamol'
AND Expiry_Date < '2026-01-01';

-- =========================================
-- LIKE TỐI ƯU (INDEX VẪN HOẠT ĐỘNG)
-- =========================================
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE 'Paracetamol%';

-- =========================================
-- LIKE KHÔNG TỐI ƯU
-- INDEX GẦN NHƯ BỊ VÔ HIỆU HÓA
-- =========================================
EXPLAIN
SELECT *
FROM Pharmacy_Inventory
WHERE Drug_Name LIKE '%acetamol%';

-- =========================================
-- FULLTEXT SEARCH (GIẢI PHÁP NÂNG CAO)
-- =========================================
ALTER TABLE Pharmacy_Inventory
ADD FULLTEXT idx_fulltext_drug(Drug_Name);

-- =========================================
-- TÌM KIẾM FULLTEXT
-- =========================================
SELECT *
FROM Pharmacy_Inventory
WHERE MATCH(Drug_Name)
AGAINST('Paracetamol');