CREATE table students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    name varchar(100) NOT NULL

);



CREATE table courses (
    courses_id INT AUTO_INCREMENT PRIMARY KEY,
    title varchar(100) NOT NULL
);



CREATE table studentcourses (
    student_id INT,
    courses_id INT,
    PRIMARY KEY (student_id, courses_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE,
    FOREIGN KEY (courses_id) REFERENCES courses(courses_id)
    ON DELETE CASCADE
    ON UPDATE CASCADE
);

insert into students (student_id, name) values (1, "Jay");
insert into courses (courses_id, title) values (1, "IT");
insert into studentcourses (student_id, courses_id) values (1, 1);