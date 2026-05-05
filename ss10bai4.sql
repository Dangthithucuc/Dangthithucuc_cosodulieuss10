use ss10;
CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);

INSERT INTO Pharmacy_Inventory (Drug_Name, Batch_Number, Expiry_Date, Quantity) VALUES 
('Paracetamol', 'LOT101', '2026-12-31', 5000),
('Amoxicillin', 'LOT202', '2025-06-15', 2000),
('Ibuprofen', 'LOT303', '2027-01-01', 1500),
('Aspirin', 'LOT404', '2025-11-20', 3000);
CREATE INDEX idx_drug ON Pharmacy_Inventory(Drug_Name);
CREATE INDEX idx_expiry ON Pharmacy_Inventory(Expiry_Date);
CREATE INDEX idx_drug_expiry ON Pharmacy_Inventory(Drug_Name, Expiry_Date);
    ```
    *Ưu điểm:* Đây là giải pháp tối ưu nhất. Database sẽ tìm kiếm đồng thời cả tên thuốc và ngày hết hạn trong cùng một cấu trúc cây Index, giúp trả về kết quả ngay lập tức.

---

### 3. Phân tích kỹ thuật với EXPLAIN



Để kiểm tra xem Index có hoạt động hay không, bạn sử dụng lệnh `EXPLAIN`:

```sql
EXPLAIN SELECT * FROM Pharmacy_Inventory 
WHERE Drug_Name = 'Paracetamol' AND Expiry_Date < '2027-01-01';