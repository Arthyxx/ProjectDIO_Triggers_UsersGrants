create database if not exists ecommerce_lab;
use ecommerce_lab;

create table users (
	id int auto_increment primary key,
    full_name varchar(100) not null,
    email varchar(120) not null unique,
    created_at timestamp default current_timestamp
);

create table users_audit (
	id int primary key,
    full_name varchar(100),
    email varchar(120),
    removed_at timestamp not null,
    reason varchar(255) default 'account deleted'
);

drop table collaboratos;
create table collaborators (
	id int auto_increment primary key,
    full_name varchar(100) not null,
    role_col varchar(60) not null,
    base_salary decimal(10,2) not null,
    hired_at date not null,
    updated_at timestamp default current_timestamp on update current_timestamp
);

drop table collaboratos_audit;
create table collaborators_audit (
	audit_id int auto_increment primary key,
    collaborator_id int not null,
    action_col varchar(20) not null,
    old_salary decimal(10,2),
    new_salary decimal(10,2),
    action_at timestamp not null,
    note varchar(255)
);

