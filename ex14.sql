SELECT ma.module_id, ma.leader_name, ma.faculty, ma.avg_mark
FROM (
SELECT Module.module_id, Lecturer.lecturer_firstname || ' ' || Lecturer.lecturer_surname AS leader_name, Room.faculty, AVG(Enrollment.exam_mark + IFNULL(cw.total_coursework_mark, 0)) AS avg_mark 
FROM Enrollment
JOIN Module
ON Enrollment.module_id = Module.module_id
JOIN ModuleLecturer
ON Module.module_id = ModuleLecturer.module_id
JOIN Lecturer
ON ModuleLecturer.lecturer_email = Lecturer.lecturer_email
JOIN Room
ON Lecturer.lecturer_email = Room.lecturer_email
LEFT JOIN (
SELECT student_id, module_id, SUM(coursework_mark) AS total_coursework_mark
FROM Coursework
GROUP BY student_id, module_id) cw
ON Enrollment.student_id = cw.student_id
AND enrollment.module_id = cw.module_id
GROUP BY Module.module_id, leader_name, Room.faculty) ma
WHERE ma.avg_mark = (
SELECT MAX(avg_mark)
FROM (
SELECT Module.module_id, Room.faculty, AVG(Enrollment.exam_mark + IFNULL(cw.total_coursework_mark, 0)) AS avg_mark
FROM Enrollment
JOIN Module
ON Enrollment.module_id = Module.module_id
JOIN ModuleLecturer
ON Module.module_id = ModuleLecturer.module_id
JOIN Lecturer
ON ModuleLecturer.lecturer_email = Lecturer.lecturer_email
JOIN Room
ON Lecturer.lecturer_email = Room.lecturer_email
LEFT JOIN (
SELECT student_id, module_id, SUM(coursework_mark) AS total_coursework_mark
FROM Coursework
GROUP BY student_id, module_id ) cw
ON Enrollment.student_id = cw.student_id
AND Enrollment.module_id = cw.module_id
GROUP BY Module.module_id, Room.faculty) x
WHERE x.faculty = ma.faculty
);
