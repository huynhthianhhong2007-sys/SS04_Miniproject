CREATE DATABASE OnlineLearningSystem;
USE OnlineLearningSystem;

-- Bang Sinh vien (Student)
CREATE TABLE Student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100) NOT NULL,
    birthday DATE,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Bang Giang vien (Instructor)
CREATE TABLE Instructor (
    instructor_id INT PRIMARY KEY AUTO_INCREMENT,
    fullname VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Bang Khoa hoc (Course)
CREATE TABLE Course (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(150) NOT NULL,
    description VARCHAR(500),
    lessons INT CHECK (lessons > 0),
    instructor_id INT,
    FOREIGN KEY (instructor_id) REFERENCES Instructor(instructor_id)
);

-- Bang Dang ky hoc (Enrollment)
CREATE TABLE Enrollment (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    enroll_date DATE NOT NULL,
    UNIQUE (student_id, course_id), -- Ngăn chặn đăng ký trùng khóa học
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Bang Ket qua (Result)
CREATE TABLE Result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    midterm_score DECIMAL(4,2) CHECK (midterm_score BETWEEN 0 AND 10),
    final_score DECIMAL(4,2) CHECK (final_score BETWEEN 0 AND 10),
    UNIQUE (student_id, course_id), -- Mỗi SV chỉ có 1 kết quả cho mỗi khóa học
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);
-- Them Giang vien
INSERT INTO Instructor (fullname, email) 
VALUES 
('Nguyen Van A', 'a.nguyen@edu.vn'),
('Tran Thi B', 'b.tran@edu.vn'),
('Le Van C', 'c.le@edu.vn'),
('Pham Minh D', 'd.pham@edu.vn'),
('Hoang Anh E', 'e.hoang@edu.vn');

-- Them Khoa hoc
INSERT INTO Course (course_name, description, lessons, instructor_id) 
VALUES 
('SQL Basic', 'Hoc ve CSDL', 12, 1),
('Java Core', 'Lap trinh OOP', 20, 2),
('Web Design', 'HTML, CSS, JS', 15, 3),
('Python Pro', 'Data Science', 25, 4),
('UI/UX Fundamentals', 'Thiet ke giao dien', 10, 5);

-- Them Sinh vien
INSERT INTO Student (fullname, birthday, email) 
VALUES 
('Huynh Anh Hong', '2007-05-15', 'hong.ha@st.edu.vn'),
('Nguyen Nam', '2007-01-20', 'nam.n@st.edu.vn'),
('Le Mai', '2007-11-02', 'mai.l@st.edu.vn'),
('Tran Gia', '2007-03-10', 'gia.t@st.edu.vn'),
('Vuong Minh', '2007-08-25', 'minh.v@st.edu.vn');

-- Dang ky hoc
INSERT INTO Enrollment (student_id, course_id, enroll_date) 
VALUES 
(1, 1, '2026-04-20'), (2, 1, '2026-04-21'), (3, 2, '2026-04-22'), 
(4, 3, '2026-04-23'), (5, 4, '2026-04-24');

-- Ket qua hoc tap
INSERT INTO Result (student_id, course_id, midterm_score, final_score) 
VALUES 
(1, 1, 8.5, 9.0), (2, 1, 7.0, 8.5), (3, 2, 9.0, 7.5);
-- Phan III: Cap nhat
UPDATE Student SET email = 'anh.hong.new@gmail.com' WHERE student_id = 1;
UPDATE Course SET description = 'SQL nang cao va toi uu' WHERE course_id = 1;
UPDATE Result SET final_score = 10.0 WHERE student_id = 1 AND course_id = 1;

-- Phan IV: Xoa du lieu
-- Xoa ket qua truoc de tranh loi khoa ngoai (Foreign Key Constraint)
DELETE FROM Result WHERE student_id = 5 AND course_id = 4;
-- Xoa luot dang ky khong hop le
DELETE FROM Enrollment WHERE student_id = 5 AND course_id = 4;
-- Lay danh sach tat ca sinh vien
SELECT * FROM Student;

-- Lay danh sach giang vien
SELECT * FROM Instructor;

-- Lay danh sach khoa hoc kem mo ta
SELECT course_name, description, lessons FROM Course;

-- Xem thong tin dang ky hoc
SELECT * FROM Enrollment;

-- Xem ket qua hoc tap
SELECT * FROM Result;