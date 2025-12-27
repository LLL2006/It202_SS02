drop database ss02;
create database ss02;
use ss02;

drop table student;

-- Bài Khá 1
create table class (
	class_id int primary key,
    name varchar(20),
    year year
);

create table student(
	student_id int primary key,
    full_name varchar(20),
    birthDay datetime,
    class_id int
);

alter table student
	add constraint fk_class foreign key (class_id) references Class(class_id)
;

-- Bài Khá 2
create table student(
	student_id int primary key,
    full_name varchar(20)
);

create table subject(
	subject_id int primary key,
    subject_name varchar(20),
    number_of_credits int check(number_of_credits > 0 ) 
);

-- Bài Giỏi 1
create table enrollment(
	student_id int,
    subject_id int,
    
    primary key (student_id, subject_id),
    
    constraint fk_enrollment_student foreign key (student_id) references student(student_id),
    constraint fk_enrollment_subject foreign key (subject_id) references subject(subject_id)
);

-- Bài Giỏi 2
create table teacher(
	teacher_id int primary key,
    full_name varchar(50),
    email varchar(50) unique
);

alter table subject
	add column teacher_id int;
    
alter table subject
	add constraint fk_subject_teacher
    foreign key (teacher_id) references teacher(teacher_id);
    
-- Bài Xuất Sắc 1
create table score(
	student_id int,
    subject_id int,
    process_score decimal(4,2),
    final_score decimal(4,2),

primary key (student_id, subject_id),

constraint fk_score_student foreign key (student_id) references student(student_id),
constraint fk_score_subject foreign key (subject_id) references subject(subject_id),

constraint check_process_score check(process_score >= 0 and process_score <= 10),
constraint check_final_score check(final_score >= 0 and final_score <= 10)
);

-- Bài Xuất Sắc 2
create database ss02;
use ss02;

create table class(
	class_id int primary key,
    name varchar(20) not null,
    year year not null
);

create table teacher(
	teacher_id int primary key,
    name varchar(20) not null,
    email varchar(20) unique not null
);

create table student(
	student_id int primary key,
    name varchar(20) not null,
    birth_day date,
    class_id int,
    constraint fk_student_class foreign key (class_id) references class(class_id)
);

create table subject(
	subject_id int primary key,
    subject_name varchar(20) not null,
    number_of_credits int check(number_of_credits > 0),
    teacher_id int,
    constraint fk_subject_teacher foreign key (teacher_id) references teacher(teacher_id)
);

create table enrollment(
	student_id int,
    subject_id int,
    
    primary key (student_id, subject_id),
    
    constraint fk_enrollment_student foreign key (student_id) references student(student_id),
    constraint fk_enrollment_subject foreign key (subject_id) references subject(subject_id)
);

create table score(
	student_id int,
    subject_id int,
    process_score decimal(4,2),
    final_score decimal(4,2),

primary key (student_id, subject_id),

constraint fk_score_student foreign key (student_id) references student(student_id),
constraint fk_score_subject foreign key (subject_id) references subject(subject_id),

constraint check_process_score check(process_score >= 0 and process_score <= 10),
constraint check_final_score check(final_score >= 0 and final_score <= 10)
);

-- Bài tập tổng hợp
create table customer(
	customer_id int primary key auto_increment,
    name varchar(50) not null,
    idenity_card varchar(20) unique not null,
    phone varchar(20) unique not null
);

create table account(
	account_number varchar(20) primary key,
    customer_id int not null,
    balance decimal not null check(balance >= 0),
    foreign key (customer_id) references customer(customer_id)
);

create table partner(
	partner_id int primary key,
    partner_name varchar(50) not null,
    partner_account varchar(20) not null
);

create table tuition_bill(
	bill_id varchar(30) primary key,
    partner_id int not null,
    customer_id int not null,
    amount decimal not null check(amount > 0),
    foreign key (partner_id) references partner(partner_id),
    foreign key (customer_id) references customer(customer_id)
);

create table transaction (
	transaction_id int primary key ,
    account_number varchar(30) not null,
    bill_id varchar(30) unique not null,
    amount decimal not null check(amount > 0),
    status enum('pending', 'success', 'failed') default 'pending',
    foreign key (account_number) references account(account_number),
    foreign key (bill_id) references tuition_bill(bill_id)
);