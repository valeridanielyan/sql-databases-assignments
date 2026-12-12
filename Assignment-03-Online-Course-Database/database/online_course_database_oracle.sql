-- ONLINE COURSE DATABASE — ORACLE SQL

CREATE TABLE students (
    student_id NUMBER GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(255) NOT NULL,
    birth_date DATE,
    CONSTRAINT pk_students PRIMARY KEY (student_id),
    CONSTRAINT uq_students_email UNIQUE (email)
);

CREATE TABLE teachers (
    teacher_id NUMBER GENERATED ALWAYS AS IDENTITY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(255) NOT NULL,
    CONSTRAINT pk_teachers PRIMARY KEY (teacher_id),
    CONSTRAINT uq_teachers_email UNIQUE (email)
);

CREATE TABLE courses (
    course_id NUMBER GENERATED ALWAYS AS IDENTITY,
    course_name VARCHAR2(150) NOT NULL,
    description VARCHAR2(1000),
    price NUMBER(10,2) NOT NULL,
    teacher_id NUMBER NOT NULL,
    CONSTRAINT pk_courses PRIMARY KEY (course_id),
    CONSTRAINT ck_courses_price CHECK (price >= 0),
    CONSTRAINT fk_courses_teacher FOREIGN KEY (teacher_id)
        REFERENCES teachers (teacher_id)
);

CREATE TABLE enrollments (
    enrollment_id NUMBER GENERATED ALWAYS AS IDENTITY,
    student_id NUMBER NOT NULL,
    course_id NUMBER NOT NULL,
    enrollment_date DATE NOT NULL,
    CONSTRAINT pk_enrollments PRIMARY KEY (enrollment_id),
    CONSTRAINT fk_enrollments_student FOREIGN KEY (student_id)
        REFERENCES students (student_id),
    CONSTRAINT fk_enrollments_course FOREIGN KEY (course_id)
        REFERENCES courses (course_id),
    CONSTRAINT uq_student_course UNIQUE (student_id, course_id)
);


INSERT INTO teachers (first_name, last_name, email)
VALUES ('Anna', 'Petrosyan', 'anna.petrosyan@example.com');
INSERT INTO teachers (first_name, last_name, email)
VALUES ('David', 'Sargsyan', 'david.sargsyan@example.com');
INSERT INTO teachers (first_name, last_name, email)
VALUES ('Mariam', 'Hakobyan', 'mariam.hakobyan@example.com');


INSERT INTO students (first_name, last_name, email, birth_date)
VALUES ('Aram', 'Grigoryan', 'aram.grigoryan@example.com', DATE '2001-04-12');
INSERT INTO students (first_name, last_name, email, birth_date)
VALUES ('Ani', 'Mkrtchyan', 'ani.mkrtchyan@example.com', DATE '2002-09-23');
INSERT INTO students (first_name, last_name, email, birth_date)
VALUES ('Narek', 'Hovhannisyan', 'narek.hovhannisyan@example.com', DATE '2000-01-15');
INSERT INTO students (first_name, last_name, email, birth_date)
VALUES ('Lilit', 'Sahakyan', 'lilit.sahakyan@example.com', DATE '2003-06-08');
INSERT INTO students (first_name, last_name, email, birth_date)
VALUES ('Gor', 'Avetisyan', 'gor.avetisyan@example.com', DATE '2001-11-30');


INSERT INTO courses (course_name, description, price, teacher_id)
VALUES ('SQL Fundamentals', 'Introduction to relational databases and SQL.', 65, 1);
INSERT INTO courses (course_name, description, price, teacher_id)
VALUES ('Python Programming', 'Programming fundamentals using Python.', 80, 2);
INSERT INTO courses (course_name, description, price, teacher_id)
VALUES ('Web Development', 'HTML, CSS, and JavaScript basics.', 50, 3);
INSERT INTO courses (course_name, description, price, teacher_id)
VALUES ('Data Analysis', 'Working with data and basic analysis techniques.', 95, 1);


INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (1, 1, DATE '2026-09-01');
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (2, 1, DATE '2026-09-02');
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (3, 1, DATE '2026-09-03');
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (1, 2, DATE '2026-09-05');
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (4, 2, DATE '2026-09-06');
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (2, 3, DATE '2026-09-08');
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (5, 3, DATE '2026-09-09');
INSERT INTO enrollments (student_id, course_id, enrollment_date)
VALUES (3, 4, DATE '2026-09-10');
