USE holi;
-- 1. Mỗi giảng viên phụ trách bao nhiêu khóa học
SELECT 
t.full_name AS teacher_name,
COUNT(c.id) AS total_courses
FROM teachers t
LEFT JOIN courses c ON t.id = c.teacher_id
GROUP BY t.id, t.full_name;

-- 2. Tổng doanh thu của mỗi khóa học
SELECT 
c.course_name,
COUNT(e.id) * c.tuition_fee AS total_revenue
FROM courses c
LEFT JOIN enrollments e ON c.id = e.course_id
GROUP BY c.id, c.course_name, c.tuition_fee;

-- 3. Sinh viên đăng ký từ 3 khóa trở lên trong cùng 1 kỳ 
SELECT 
s.full_name AS student_name,
COUNT(e.course_id) AS total_courses
FROM enrollments e
JOIN students s ON e.student_id = s.id
GROUP BY s.id, s.full_name, YEAR(e.date)
HAVING COUNT(e.course_id) >= 3;

-- 4. Điểm trung bình của sinh viên < 5.0
SELECT 
c.course_name,
AVG(e.score) AS avg_score
FROM courses c
JOIN enrollments e ON c.id = e.course_id
WHERE e.score IS NOT NULL
GROUP BY c.id, c.course_name
HAVING AVG(e.score) < 5.0;
