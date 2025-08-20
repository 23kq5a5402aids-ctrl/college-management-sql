create database college;
use college;

/* create students table */
create table students (
    student_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    dob date,
    major varchar(50)
);

/* create courses table */
create table courses (
    course_id int primary key,
    course_name varchar(100),
    department varchar(50),
    credits int
);

/* create enrollments table */
create table enrollments (
    enrollment_id int primary key,
    student_id int,
    course_id int,
    enrollment_date date,
    foreign key (student_id) references students(student_id),
    foreign key (course_id) references courses(course_id)
);


/* insert into students */
insert into students values
(1, 'john', 'doe', '2001-03-15', 'computer science'),
(2, 'jane', 'smith', '2000-07-22', 'mathematics'),
(3, 'michael', 'brown', '2002-01-05', 'physics'),
(4, 'emily', 'davis', '2001-11-11', 'biology'),
(5, 'david', 'wilson', '1999-05-19', 'chemistry'),
(6, 'sarah', 'johnson', '2000-09-09', 'english'),
(7, 'chris', 'lee', '2001-12-30', 'history'),
(8, 'anna', 'white', '2002-04-17', 'philosophy'),
(9, 'james', 'taylor', '2000-08-03', 'engineering'),
(10, 'laura', 'martin', '2001-02-28', 'economics');


/* insert into courses */
insert into courses values
(101, 'introduction to programming', 'computer science', 4),
(102, 'calculus i', 'mathematics', 3),
(103, 'general physics', 'physics', 4),
(104, 'biology 101', 'biology', 3),
(105, 'organic chemistry', 'chemistry', 4),
(106, 'english literature', 'english', 3),
(107, 'world history', 'history', 3),
(108, 'philosophy of mind', 'philosophy', 3),
(109, 'engineering mechanics', 'engineering', 4),
(110, 'microeconomics', 'economics', 3);


/* insert into enrollments */
insert into enrollments values
(1, 1, 101, '2024-01-15'),
(2, 2, 102, '2024-01-16'),
(3, 3, 103, '2024-01-17'),
(4, 4, 104, '2024-01-18'),
(5, 5, 105, '2024-01-19'),
(6, 6, 106, '2024-01-20'),
(7, 7, 107, '2024-01-21'),
(8, 8, 108, '2024-01-22'),
(9, 9, 109, '2024-01-23'),
(10, 10, 110, '2024-01-24');



select*from students;

select*from courses;

select*from enrollments;


/*update*/
update students
set major = 'data science'
where student_id = 3;

/* delete*/
delete from enrollments
where student_id = 10;


/* where clause*/
select * from students
where major = 'computer science';


/* aggregate function */
select avg(credits) as average_credits from courses;

/* group by */
select department, count(*) as course_count
from courses
group by department;

/* having */
select department, count(*) as course_count
from courses
group by department
having count(*) > 1;

/* like*/
select * from courses
where course_name like '%programming%';

/* subquery */
select * from students
where student_id in (
    select student_id from enrollments
    where course_id in (
        select course_id from courses
        where credits > 3
    )
);

/* stored procedure */
delimiter //

create procedure get_student_count_by_major()
begin
    select major, count(*) as student_count
    from students
    group by major;
end //

delimiter ;

/* call stored procedure */
call get_student_count_by_major();

/* trigger */
delimiter //

create trigger uppercase_major_before_insert
before insert on students
for each row
begin
    set new.major = upper(new.major);
end; //

delimiter ;

insert into students values
(11, 'test', 'user', '2000-01-01', 'mathematics');

select * from students where student_id = 11;