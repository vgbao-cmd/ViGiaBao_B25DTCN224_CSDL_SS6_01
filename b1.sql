-- sql gốc
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED' AND SUM(total_price) > 0
GROUP BY city;

/*
SUM(total_price) là hàm tổng hợp (aggregate function)
Nhưng lại dùng nó trong WHERE

Trong SQL, WHERE chạy trước GROUP BY, nên lúc này:

Database chưa tính được SUM
Không thể dùng SUM() trong WHERE
Gây lỗi cú pháp
*/

-- viết lại
SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY city
HAVING SUM(total_price) > 0;