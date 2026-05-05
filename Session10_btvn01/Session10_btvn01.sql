CREATE DATABASE SS10_btvn01;
USE SS10_btvn01;
CREATE TABLE Patients (
	Patient_ID INT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Age INT,
    Room_Number INT,
    HIV_Status VARCHAR(50),
    Mental_Health_History VARCHAR(225)
);

INSERT INTO patients (Patient_ID, Full_Name, Age, Room_Number, HIV_Status, Mental_Health_History)
VALUES 
(1, 'Minh Thu', 30, 101, 'Negative', 'None'),
(2, 'Hồng Vân', 40, 102, 'Positive', 'Anxiety'),
(3, 'Cao cường', 25, 103, 'Negative', 'None');
/* 1. Tạo View bảo mật: Tạo View tên Reception_Patient_View chỉ 
chứa các cột: Patient_ID, Full_Name, Age, Room_Number.
2. Cài đặt ràng buộc: Sử dụng WITH CHECK OPTION để ngăn chặn các hành động 
UPDATE giá trị tuổi (Age) nhỏ hơn 0 thông qua View.
3. Kiểm thử dữ liệu:
Thực hiện truy vấn SELECT qua View để xác nhận các cột nhạy cảm đã bị ẩn.
Thực hiện cập nhật tuổi hợp lệ (> 0) và không hợp lệ (< 0) để 
kiểm tra cơ chế bảo vệ của View.
*/
CREATE VIEW Reception_Patient_View
AS 
SELECT Patient_ID, Full_Name, Age, Room_Number
FROM Patients
WHERE Age >= 0
WITH CHECK OPTION;
-- test 
SELECT * FROM Reception_Patient_View;
UPDATE Reception_Patient_View
SET Age = 35
WHERE Patient_ID = 1;
UPDATE Reception_Patient_View
SET Age = -8
WHERE Patient_ID = 1;

