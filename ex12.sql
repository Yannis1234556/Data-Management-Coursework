CREATE TABLE studentcsv (
student_firstname TEXT,
student_surname TEXT,
student_id INTEGER,
student_email TEXT,
year INTEGER,
address TEXT,
contact_number TEXT,
module_id TEXT,
module_name TEXT,
leader TEXT,
lecturer1 TEXT,
lecturer2 TEXT,
exam_mark REAL,
coursework1 REAL,
coursework2 REAL,
coursework3 REAL
);
CREATE TABLE facultycsv (
faculty TEXT,
building TEXT,
room TEXT,
capacity INTEGER,
lecturer_email TEXT,
lecturer_firstname TEXT,
lecturer_surname TEXT
);
CREATE TABLE Students (
student_firstname TEXT,
student_surname TEXT,
student_id INTEGER PRIMARY KEY,
student_email TEXT,
year INTEGER,
address TEXT,
contact_number TEXT
);
CREATE TABLE Module (
module_id TEXT PRIMARY KEY,
module_name TEXT,
leader TEXT
);
CREATE TABLE Enrollment (
student_id INTEGER,
module_id TEXT,
exam_mark REAL,
PRIMARY KEY (student_id, module_id),
FOREIGN KEY(student_id) REFERENCES Students(student_id),
FOREIGN KEY(module_id) REFERENCES Module(module_id)
);
CREATE TABLE Coursework (
student_id INTEGER,
module_id TEXT,
coursework_number INTEGER,
coursework_mark REAL,
PRIMARY KEY (student_id, module_id, coursework_number),
FOREIGN KEY(student_id, module_id) REFERENCES Enrollment(student_id, module_id)
);
CREATE TABLE Lecturer (
lecturer_email TEXT PRIMARY KEY,
lecturer_firstname TEXT,
lecturer_surname TEXT
);
CREATE TABLE Room (
building TEXT,
room TEXT,
capacity INTEGER,
faculty TEXT,
lecturer_email TEXT,
PRIMARY KEY (building, room, lecturer_email),
FOREIGN KEY(lecturer_email) REFERENCES Lecturer(lecturer_email)
);
CREATE TABLE ModuleLecturer (
module_id TEXT,
lecturer_email TEXT,
PRIMARY KEY(module_id, lecturer_email)
);
INSERT INTO Students(student_firstname, student_surname, student_id, student_email, year, address, contact_number) 
SELECT DISTINCT student_firstname, student_surname, CAST(student_id AS INTEGER), student_email, CAST(year AS INTEGER), address, contact_number
FROM studentcsv 
WHERE student_id IS NOT NULL;
INSERT INTO Module(module_id, module_name, leader)
SELECT DISTINCT module_id, module_name, leader
FROM studentcsv;
INSERT OR IGNORE INTO Enrollment(student_id, module_id, exam_mark)
SELECT DISTINCT CAST(student_id AS INTEGER), module_id, CAST(exam_mark AS REAL)
FROM studentcsv
WHERE student_id IS NOT NULL;
INSERT OR IGNORE INTO ModuleLecturer (module_id, lecturer_email)
SELECT DISTINCT module_id, lecturer1
FROM studentcsv
WHERE lecturer1 IS NOT NULL;
INSERT OR IGNORE INTO ModuleLecturer (module_id, lecturer_email)
SELECT DISTINCT module_id, lecturer2
FROM studentcsv
WHERE lecturer2 IS NOT NULL;
INSERT OR IGNORE INTO Coursework(student_id, module_id, coursework_number, coursework_mark)
SELECT student_id, module_id, 1, coursework1
FROM studentcsv
WHERE coursework1 IS NOT NULL
UNION ALL
SELECT student_id, module_id, 2, coursework2
FROM studentcsv
WHERE coursework2 IS NOT NULL
UNION ALL
SELECT student_id, module_id, 3, coursework3
FROM studentcsv
WHERE coursework3 IS NOT NULL;
INSERT INTO Lecturer(lecturer_email, lecturer_firstname, lecturer_surname)
SELECT DISTINCT lecturer_email, lecturer_firstname, lecturer_surname
FROM facultycsv;
INSERT INTO Room(building, room, capacity, faculty, lecturer_email)
SELECT DISTINCT building, room, capacity, faculty, lecturer_email
FROM facultycsv;
