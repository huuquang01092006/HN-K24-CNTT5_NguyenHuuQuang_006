create database hackathon;

create table Creator (
	creator_id varchar(5) primary key,
    creator_name varchar(100),
    creator_email varchar(100) unique,
    creator_phone varchar(15) unique,
    creator_platform varchar(50)
);

create table Studio (
	studio_id VARCHAR(5) Primary Key,
    studio_name VARCHAR(100),
    studio_location VARCHAR(100),
    hourly_price DECIMAL(10,2),
    studio_status VARCHAR(20)
);

create table LiveSession (
	session_id INT Primary Key AUTO_INCREMENT,
    creator_id VARCHAR(5),
    studio_id VARCHAR(5),
    session_date DATE,
    duration_hours INT,
    foreign key (creator_id) references creator(creator_id),
    foreign key (studio_id) references studio(studio_id)
);

create table Payment (
	payment_id INT Primary Key AUTO_INCREMENT,
    session_id INT,
    payment_method VARCHAR(50),
    payment_amount DECIMAL(10,2),
    payment_date DATE,
    foreign key (session_id) references livesession(session_id)
);

insert into creator values
('CR01', 'Nguyen Van A', 'a@live.com', '0901111111', 'Tiktok'),
('CR02', 'Tran Thi B', 'b@live.com', '0902222222', 'Youtube'),
('CR03', 'Le Minh C', 'c@live.com', '0903333333', 'Facebook'),
('CR04', 'Pham Thi D', 'd@live.com', '0904444444', 'Tiktok'),
('CR05', 'Vu Hoang E', 'e@live.com', '0905555555', 'Shopee live');

insert into studio values
('ST01', 'Studio A', 'Ha Noi', '20.00', 'Available'),
('ST02', 'Studio B', 'HCM', '25.00', 'Available'),
('ST03', 'Studio C', 'Danang', '30.00', 'Booked'),
('ST04', 'Studio D', 'Ha Noi', '22.00', 'Available'),
('ST05', 'Studio E', 'CanTho', '18.00', 'Maintenance');

insert into livesession (creator_id, studio_id, session_date, duration_hours) values
('CR01', 'ST01', '2025-05-01', '3'),
('CR02', 'ST02', '2025-05-02', '4'),
('CR03', 'ST03', '2025-05-03', '2'),
('CR01', 'ST04', '2025-05-04', '5'),
('CR05', 'ST02', '2025-05-05', '1');

insert into payment (session_id, payment_method, payment_amount, payment_date) values
('1', 'Cash', '60.00', '2025-05-01'),
('2', 'Credit Card', '100.00', '2025-05-02'),
('3', 'Bank Transfer', '60.00', '2025-05-03'),
('4', 'Credit Card', '110.00', '2025-05-04'),
('5', 'Cash', '25.00', '2025-05-05');

select studio_id, studio_name, studio_location, hourly_price, studio_status
from studio
where studio_status = 'Available' and hourly_price >20; 

select creator_name, creator_phone
from creator
where creator_platform = 'Tiktok';

select studio_id, studio_name, hourly_price
from studio
order by hourly_price desc;

select payment_id, payment_method, payment_amount, payment_date
from payment
where payment_method = 'Credit Card'
limit 3;

select creator_id, creator_name
from creator
limit 2 offset 2;

select l.session_id, c.creator_name, s.studio_name, l.duration_hours
from livesession l
join creator c on l.creator_id = c.creator_id
join studio s on l.studio_id = s.studio_id;

select s.studio_id, s.studio_name, count(l.studio_id)
from livesession l
join studio s on l.studio_id = s.studio_id
group by studio_id;

select payment_method, sum(l.duration_hours*p.payment_amount)
from payment p
join livesession l on p.session_id = l.session_id
group by payment_method;

select studio_name, studio_location, 
from studio s
where(
	select 