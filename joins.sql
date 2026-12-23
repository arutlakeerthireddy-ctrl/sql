-- Active: 1791225070337@@127.0.0.1@3307@hcl
CREATE TABLE instructors (
    instructor_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department VARCHAR(50)
);
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    date_of_birth DATE,
    email VARCHAR(100) UNIQUE
);
CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    course_code VARCHAR(20) UNIQUE,
    instructor_id INT,
    credits INT,

    CONSTRAINT fk_course_instructor
    FOREIGN KEY (instructor_id)
    REFERENCES instructors(instructor_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    enrollment_date DATE,
    grade VARCHAR(5),

    CONSTRAINT fk_enrollment_student
    FOREIGN KEY (student_id)
    REFERENCES students(student_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_enrollment_course
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);
INSERT INTO students (student_id, first_name, last_name, date_of_birth, email) VALUES
(1, 'Aman', 'Khan', '2002-05-12', 'aman.khan@gmail.com'),
(2, 'Riya', 'Sharma', '2001-11-23', 'riya.sharma@yahoo.com'),
(3, 'Sohel', 'Mohammed', '2000-08-08', 'sohel.m@gmail.com'),
(4, 'Arjun', 'Patel', '2003-01-15', 'arjun.patel@gmail.com'),
(5, 'Fatima', 'Sheikh', '2002-09-20', 'fatima.sheikh@hotmail.com'),
(6, 'Kiran', 'Rao', '2001-03-14', 'kiran.rao@gmail.com'),
(7, 'Neha', 'Gupta', '2002-07-21', 'neha.gupta@gmail.com'),
(8, 'Vikram', 'Singh', '2000-12-09', 'vikram.singh@gmail.com'),
(9, 'Aisha', 'Ali', '2003-02-18', 'aisha.ali@gmail.com'),
(10, 'Rohit', 'Kumar', '2001-10-11', 'rohit.kumar@gmail.com'),
(11, 'Meena', 'Joshi', '2002-04-25', 'meena.joshi@gmail.com'),
(12, 'Tarun', 'Das', '2000-09-30', 'tarun.das@gmail.com'),
(13, 'Pallavi', 'Reddy', '2003-06-05', 'pallavi.reddy@gmail.com'),
(14, 'Nikhil', 'Mishra', '2001-08-19', 'nikhil.mishra@gmail.com'),
(15, 'Sara', 'Begum', '2002-01-27', 'sara.begum@gmail.com');
INSERT INTO instructors (instructor_id, first_name, last_name, email, department) VALUES
(101, 'Rahul', 'Sharma', 'rahul.sharma@college.edu', 'Computer Science'),
(102, 'Sneha', 'Verma', 'sneha.verma@college.edu', 'Mathematics'),
(103, 'Imran', 'Khan', 'imran.khan@college.edu', 'Computer Science'),
(104, 'Pooja', 'Reddy', 'pooja.reddy@college.edu', 'Physics'),
(105, 'Anil', 'Kumar', 'anil.kumar@college.edu', 'Chemistry'),
(106, 'Priyanka', 'Shah', 'priyanka.shah@college.edu', 'Biology'),
(107, 'Suresh', 'Patil', 'suresh.patil@college.edu', 'Mathematics'),
(108, 'Deepa', 'Nair', 'deepa.nair@college.edu', 'English'),
(109, 'Vivek', 'Gupta', 'vivek.gupta@college.edu', 'Computer Science'),
(110, 'Lakshmi', 'Iyer', 'lakshmi.iyer@college.edu', 'Physics'),
(111, 'Rajesh', 'Yadav', 'rajesh.yadav@college.edu', 'Commerce'),
(112, 'Kavya', 'Rao', 'kavya.rao@college.edu', 'Economics'),
(113, 'Manish', 'Verma', 'manish.verma@college.edu', 'Statistics'),
(114, 'Swathi', 'Reddy', 'swathi.reddy@college.edu', 'Electronics');
INSERT INTO courses (course_id, course_name, course_code, instructor_id, credits) VALUES
(201, 'Database Management Systems', 'CS101', 101, 4),
(202, 'Data Structures', 'CS102', 101, 3),
(203, 'Calculus', 'MA101', 102, 4),
(204, 'Operating Systems', 'CS103', 103, 4),
(205, 'Quantum Physics', 'PH101', 104, 3),
(206, 'Computer Networks', 'CS104', 109, 4),
(207, 'Software Engineering', 'CS105', 109, 3),
(208, 'Linear Algebra', 'MA102', 107, 4),
(209, 'Organic Chemistry', 'CH101', 105, 3),
(210, 'Micro Biology', 'BI101', 106, 4),
(211, 'English Literature', 'EN101', 108, 3),
(212, 'Corporate Finance', 'CO101', 111, 4),
(213, 'Economics', 'EC101', 112, 3),
(214, 'Probability & Statistics', 'ST101', 113, 4),
(215, 'Digital Electronics', 'EL101', 114, 3);
INSERT INTO enrollments (enrollment_id, student_id, course_id, enrollment_date, grade) VALUES
(1, 1, 201, '2024-01-10', 'A'),
(2, 1, 202, '2024-01-15', 'B'),
(3, 2, 201, '2024-02-05', 'A'),
(4, 3, 203, '2024-03-02', 'B+'),
(5, 4, 202, '2024-04-20', NULL),
(6, 4, 204, '2024-04-22', 'A-'),
(7, 5, 201, '2024-05-10', NULL),
(8, 6, 206, '2024-05-15', 'A'),
(9, 7, 207, '2024-05-18', 'B+'),
(10, 8, 208, '2024-05-20', 'A'),
(11, 9, 209, '2024-05-25', 'B'),
(12, 10, 210, '2024-05-28', 'A-'),
(13, 11, 211, '2024-06-01', 'A'),
(14, 12, 212, '2024-06-05', 'B+'),
(15, 13, 213, '2024-06-08', NULL);


select*from instructors;
select*from students;
select*from courses;
select*from enrollments;

/*list courses with instructor names*/

select c.course_name,i.first_name,i.last_name from courses c join instructors i on c.instructor_id=i.instructor_id;

/*list students with their grades*/
select s.first_name,s.last_name,e.grade from students s join enrollments e on s.student_id=e.student_id;
/*find courses taught by rahul sharma*/
select c.course_name from courses c join instructors i on c.instructor_id=i.instructor_id where i.first_name='rahul' and i.last_name='sharma';
/*list students with enrollment dates.*/
select s.first_name,s.last_name ,e.enrollment_date from students s join enrollments e on s.student_id=e.student_id;
/*list all students even if no enrollments*/
select s.first_name,s.last_name from students s left join enrollments e on s.student_id=e.student_id;
 
/*perform right join on the students display student first-name,last_name,grade*/
select s.first_name,s.last_name,e.grade from enrollments e right join students s on s.student_id=e.student_id;

/*find instructors not teaching using left join*/
select i.*  from instructors i left join courses c on i.instructor_id=c.instructor_id where c.course_id is null;
/*show student name ,course name,grade*/
select s.first_name,s.last_name,c.course_name,e.grade from students s join enrollments e on s.student_id=e.student_id join courses c on e.course_id=c.course_id;
/*show student name,course name,enrollment date.*/
select s.first_name,s.last_name,c.course_name,e.enrollment_date from students s join enrollments e on s.student_id=e.student_id join courses c on c.course_id=e.course_id;
/*find courses with student count more than 1*/
select c.course_id,c.course_name,count(e.student_id) as total_students from courses c join enrollments e on c.course_id=e.course_id group by c.course_id,c.course_name having total_students>1;
/*find students enroll in computer science courses.*/
select s.student_id,s.first_name,s.last_name from students s join enrollments e on s.student_id=e.student_id join courses c on c.course_id=e.course_id join instructors i on i.instructor_id=c.instructor_id where i.department='computer science';
/*find students not having gmail email*/
select first_name,last_name from students  where email not like '%gmail%';
/* show latest enrollments first*/
select * from enrollments ORDER BY enrollment_date desc;
/*display all the students and their enrollment details including students who have not enrolled in any course and enrollments*/
select s.first_name,s.last_name,e.enrollment_date,e.course_id from students s left join enrollments e on s.student_id=e.student_id;
select s.first_name,s.last_name,e.enrollment_date,e.course_id from students s right join enrollments e on s.student_id=e.student_id;
select s.first_name,s.last_name,e.enrollment_date,e.course_id from students s left join enrollments e on s.student_id=e.student_id UNION select s.first_name,s.last_name,e.enrollment_date,e.course_id from students s right join enrollments e on s.student_id=e.student_id;

select s.first_name,s.last_name,e.enrollment_date,e.course_id from students s left join enrollments e on s.student_id=e.student_id UNION all select s.first_name,s.last_name,e.enrollment_date,e.course_id from students s right join enrollments e on s.student_id=e.student_id;

/*cross join*/
select s.*,e.* from students s cross join enrollments e;
/*naturaljoin*/
select s.*,e.* from students s natural join enrollments e;
select c.course_name,i.first_name,i.last_name from courses c natural join instructors i ;

