SELECT Students.student_id, Students.student_firstname, Students.student_surname, AVG(Enrollment.exam_mark) AS average_exam_mark
FROM Students
JOIN Enrollment
ON Students.student_id = Enrollment.student_id
JOIN Module
ON Enrollment.module_id = Module.module_id
WHERE Students.year = 1
AND Module.module_id LIKE 'COMP%'
GROUP BY Students.student_id, Students.student_firstname, Students.student_surname
ORDER BY average_exam_mark DESC;
