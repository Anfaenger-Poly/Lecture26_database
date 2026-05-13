drop table reservation;
drop table theater_customer;
drop table cinema;
drop table theater;

create table theater (
    theater_no number primary key,
    theater_name varchar2(100) not null,
    location varchar2(100)
);

create table cinema (
    theater_no number,
    cinema_no number,
    movie_name varchar2(200) not null,
    price number,
    seat_amount number,
    constraint pk_cinema primary key (theater_no, cinema_no),
    constraint fk_cinema_theater foreign key (theater_no) references theater(theater_no)
);

create table theater_customer (
    theater_customer_no number primary key,
    name varchar2(100) not null,
    address varchar2(200)
);

create table reservation(
    theater_no number,
    cinema_no number,
    theater_customer_no number,
    seat_no number,
    reservation_date date,
    constraint pk_reservation primary key (theater_no, cinema_no, theater_customer_no),
    constraint fk_reservation_cinema foreign key (theater_no, cinema_no)
        references cinema(theater_no, cinema_no),
    constraint fk_reservation_theater_customer foreign key (theater_customer_no) references theater_customer(theater_customer_no)
); 

INSERT INTO theater VALUES (1, '강남극장', '강남');
INSERT INTO theater VALUES (2, '강동극장', '강동');
INSERT INTO theater VALUES (3, '홍대극장', '마포');
INSERT INTO theater VALUES (4, '신촌극장', '서대문');
INSERT INTO theater VALUES (5, '잠실극장', '송파');

INSERT INTO cinema VALUES (1, 1, '아바타', 12000, 150);
INSERT INTO cinema VALUES (1, 2, '범죄도시4', 11000, 120);
INSERT INTO cinema VALUES (1, 3, '파묘', 9000, 80);
INSERT INTO cinema VALUES (2, 1, '듄2', 13000, 200);
INSERT INTO cinema VALUES (2, 2, '건국전쟁', 8000, 60);
INSERT INTO cinema VALUES (3, 1, '오펜하이머', 12000, 180);
INSERT INTO cinema VALUES (3, 2, '서울의봄', 10000, 100);
INSERT INTO cinema VALUES (3, 3, '밀수', 9000, 90);
INSERT INTO cinema VALUES (4, 1, '콘크리트유토피아', 11000, 130);
INSERT INTO cinema VALUES (4, 2, '외계인', 7000, 70);
INSERT INTO cinema VALUES (5, 1, '탑건매버릭', 13000, 250);
INSERT INTO cinema VALUES (5, 2, '앤트맨', 10000, 110);

INSERT INTO theater_customer VALUES (1, '김철수', '서울시 강남구 역삼동');
INSERT INTO theater_customer VALUES (2, '이영희', '서울시 강동구 천호동');
INSERT INTO theater_customer VALUES (3, '박민준', '서울시 마포구 홍대동');
INSERT INTO theater_customer VALUES (4, '최수연', '서울시 서대문구 신촌동');
INSERT INTO theater_customer VALUES (5, '정하늘', '서울시 송파구 잠실동');
INSERT INTO theater_customer VALUES (6, '한지민', '서울시 강북구 수유동');
INSERT INTO theater_customer VALUES (7, '강감찬', '서울시 용산구 이태원동');
INSERT INTO theater_customer VALUES (8, '장내윤', '서울시 성동구 왕십리동');

INSERT INTO reservation VALUES (1, 1, 1, 15, TO_DATE('2024-10-01', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (1, 1, 2, 23, TO_DATE('2024-10-01', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (1, 2, 3, 7, TO_DATE('2024-10-05', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (1, 3, 4, 11, TO_DATE('2024-10-05', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (2, 1, 1, 50, TO_DATE('2024-10-10', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (2, 1, 5, 88, TO_DATE('2024-10-10', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (2, 2, 6, 3, TO_DATE('2024-10-12', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (3, 1, 2, 77, TO_DATE('2024-10-15', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (3, 2, 7, 45, TO_DATE('2024-10-15', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (3, 3, 8, 62, TO_DATE('2024-10-18', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (4, 1, 3, 19, TO_DATE('2024-10-20', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (4, 2, 4, 33, TO_DATE('2024-10-20', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (5, 1, 5, 100, TO_DATE('2024-10-22', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (5, 1, 6, 120, TO_DATE('2024-10-22', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (5, 2, 7, 55, TO_DATE('2024-10-25', 'YYYY-MM-DD'));
INSERT INTO reservation VALUES (5, 2, 8, 67, TO_DATE('2024-10-25', 'YYYY-MM-DD'));

commit;

--1
select theater_name, location from theater;

--2
select theater_name from theater where location = '서울';

--3
select theater_no, cinema_no, movie_name from cinema where price >= 10000;

--4
select movie_name,count(*) as cinema_count from cinema group by movie_name;

--5
select * from reservation where reservation_date = to_date('2024-01-01', 'yyyy-mm-dd');

--6
select address, count(*) as customer_count from theater_customer group by address;

--7
select theater_no, cinema_no from cinema where seat_amount = (select max(seat_amount) from cinema);

--8
select theater_customer_no, count(*) as reservation_count from reservation group by theater_customer_no;

--9
select theater_no, avg(price) as avg_price from cinema group by theater_no;

--10
select name, address from theater_customer where name like '김%';

--11
select t.theater_name, s.movie_name from theater t
join cinema s on t.theater_no = s.theater_no;

--12
select t.theater_name, s.movie_name, r.reservation_date from theater t
join cinema s on t.theater_no = s.theater_no
join reservation r on s.theater_no = r.theater_no and s.cinema_no = r.cinema_no;

--13
select c.name, r.reservation_date from theater_customer c
join reservation r on c.theater_customer_no = r.theater_customer_no;

--14
select t.theater_name, s.movie_name, c.name, r.seat_no from theater t
join cinema s on t.theater_no = s.theater_no
join reservation r on s.theater_no = r.theater_no and s.cinema_no = r.cinema_no
join theater_customer c on r.theater_customer_no = c.theater_customer_no;

--15
select s.movie_name, count(*) as reservation_count from cinema s
join reservation r on s.theater_no = r.theater_no and s.cinema_no = r.cinema_no
group by s.movie_name;

--16
select s.movie_name, s.price from theater t
join cinema s on t.theater_no = s.theater_no
where t.location like '%서울%';

--17
select c.name from theater_customer c
left join reservation r on c.theater_customer_no = r.theater_customer_no
where r.theater_customer_no is null;

--18
select t.theater_name, count(*) as reservation_count from theater t
join cinema s on t.theater_no = s.theater_no
join reservation r on s.theater_no = r.theater_no and s.cinema_no = r.cinema_no
group by t.theater_name;

--19
select r. theater_customer_no, s.movie_name from cinema s
join reservation r on s.theater_no = r.theater_no and s.cinema_no = r.cinema_no
where s.price >= 15000;

--20
select c.name, count(*) as reservation_count from theater_customer c
join reservation r on c.theater_customer_no = r.theater_customer_no
group by c.name;


