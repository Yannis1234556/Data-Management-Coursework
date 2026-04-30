SELECT Enrollment.module_id, Room.building, Room.room
FROM Enrollment
JOIN ModuleLecturer
ON Enrollment.module_id = ModuleLecturer.module_id
JOIN Room
ON ModuleLecturer.lecturer_email = Room.lecturer_email
GROUP BY Enrollment.module_id, Room.building, Room.room, Room.capacity  
HAVING COUNT(DISTINCT Enrollment.student_id) > Room.capacity; 
