/*1. Phân tích lỗi
Theo thứ tự thực thi (Execution Order), mệnh đề WHERE luôn chạy trước GROUP BY.
 Tại thời điểm WHERE hoạt động, các nhóm (city) chưa được hình thành nên Database không thể tính toán hàm gộp SUM(total_price) để lọc dữ liệu. 
 Để lọc dựa trên kết quả của hàm gộp, ta bắt buộc phải dùng HAVING sau khi đã nhóm xong dữ liệu.*/
 
 
 -- thực thi
select city, sum(total_price) as revenue
from Bookings
where status = 'COMPLETED'
group by city
having revenue > 0;