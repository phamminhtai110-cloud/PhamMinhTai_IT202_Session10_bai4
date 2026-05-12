# PhamMinhTai_IT202_Session10_bai4

# BÁO CÁO: TỐI ƯU HÓA KHO DƯỢC PHẨM

## 1. Thông tin bài tập
- Môn học: Cơ sở dữ liệu
- Chủ đề: INDEX nâng cao và Composite Index
- Hệ quản trị: MySQL

---

# 2. Mục tiêu bài thực hành

- Hiểu cơ chế hoạt động của INDEX đa cột
- So sánh:
  - INDEX đơn
  - Composite INDEX
- Phân tích hiệu năng truy vấn bằng EXPLAIN
- Hiểu tác động của LIKE đến INDEX
- Tìm giải pháp tối ưu tìm kiếm chuỗi trong dữ liệu lớn

---

# 3. Mô tả bài toán

Kho dược phẩm bệnh viện lưu trữ:
- Hơn 2 triệu lô thuốc
- Dữ liệu liên tục tăng

Y tá thường tìm thuốc theo:
- Tên thuốc
- Hạn sử dụng

Ví dụ:
- Tìm Paracetamol sắp hết hạn
- Ưu tiên xuất kho trước

Vấn đề:
- Truy vấn quá chậm
- Hệ thống bị treo khi dữ liệu lớn

Giải pháp:
- Tối ưu INDEX
- Thiết kế Composite Index phù hợp

---

# 4. Thiết kế bảng

```sql
CREATE TABLE Pharmacy_Inventory (
    Inventory_ID INT AUTO_INCREMENT PRIMARY KEY,
    Drug_Name VARCHAR(255),
    Batch_Number VARCHAR(50),
    Expiry_Date DATE,
    Quantity INT
);
