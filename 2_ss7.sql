-- thiếu phần đặt tên bảng để SQL dễ nhận diện
SELECT SUM(total_spent)
FROM(
SELECT student_id, SUM(amount) as total_spent
FROM Payments
GROUP BY student_id
HAVING SUM(amount) > 10000000
) AS total;