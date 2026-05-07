SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.student_id
      AND YEAR(p.payment_date) = 2024
);
/* Phân tích & Bảo vệ quan điểm

Trong hệ thống lớn với 5 triệu học viên, NOT EXISTS thường tối ưu hơn NOT IN vì cơ chế Short-circuit (dừng sớm). Khi dùng EXISTS, Database chỉ cần tìm thấy một dòng dữ liệu khớp đầu tiên trong bảng Payments là sẽ dừng kiểm tra ngay lập tức thay vì phải quét toàn bộ kết quả. Điều này giúp giảm rất nhiều số lần đọc dữ liệu và tăng hiệu năng trên tập dữ liệu lớn.

Ngược lại, NOT IN thường phải xử lý toàn bộ tập kết quả của Subquery trước khi so sánh, đặc biệt nếu danh sách trả về rất lớn thì sẽ tốn RAM và CPU hơn. Ngoài ra NOT IN còn dễ gặp vấn đề với giá trị NULL, có thể làm kết quả sai hoặc khó tối ưu bằng index.

Vì vậy trong bài toán tìm “học viên ngủ đông”, NOT EXISTS là lựa chọn tốt hơn về hiệu năng, khả năng mở rộng và độ an toàn dữ liệu, nên bạn B là người chiến thắng.
/* 