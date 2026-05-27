--4-1(-78과 +78의 절댓값을 구하시오)
select abs(-78), abs(+78) from dual;

--4-2(4,875를 소수 첫째 자리까지 반올림한 값을 구하시오)
select round(4.875, 1) from dual;

--4-3(고객별 평균 주문금액을 백원 단위로 반올림하여 구하시오)
select custid "고객번호", round(sum(saleprice)/count(*), -2) "평균금액" from Orders
group by custid;

--4-4(도서 제목에 '야구'가 포함된 도서를 '농구'로 변경한 후 도서 목록을 보이시오)
select bookid, replace(bookname, '야구', '농구') bookname, publisher, price from Book;

--4-5('굿스포츠'에서 출판한 도서의 제목과 제목의 글자수, 바이트수를 보이시오)
select bookname "제목", length(bookname) "글자수", lengthb(bookname) "바이트수" from Book
where publisher = '굿스포츠';

--4-6(마당서점의 고객 중에서 같은 성()을 가진 사람이 몇 명이나 되는지 성별 인원수를 구하시오)
select substr(name, 1, 1) "성", count(*) "인원" from Customer
group by substr(name, 1, 1);

select to_date('2025-07-01', 'yyyy-mm-dd')+5 before,
        to_date('2025-07-01', 'yyyy-mm-dd')-5 after from dual;

--4-7(마당서점은 주문일로부터 10일 후 매출을 확정한다. 각 주문의 확정일을 구하시오)
select orderid "주문번호", orderdate "주문일", orderdate+10 "확정일" from Orders;

select sysdate, to_char(sysdate, 'yyyymmdd') from dual;

--4-8(마당서점이 2025년 7월 7일에 주문받은 도서의 주문번호, 주문일, 고객번호, 도서번호를 모두 보이시오. 단 주문일은 'yyyy-mm-dd 요일' 형태로 표시한다)
select orderid "주문번호", to_char(orderdate, 'yyyy-mm-dd') "주문일", custid "고객번호", bookid "도서번호" from Orders
where orderdate = to_date('20250707', 'yyyymmdd');

--4-9(현재 날짜와 시간, 요일을 확인하시오)
select sysdate, to_char(sysdate, 'yyyy/mm/dd hh24:mi:ss') "sysdate_1" from dual;

--4-10(이름, 전화번호가 포함된 고객 목록을 보이시오. 단, 전화번호가 없는 고객은 '연락처없음' 으로 표시하시오)
select name "이름", nvl(phone, '연락처없음') "전화번호" from Customer;

--4-11(고객 목록에서 고객번호, 이름, 전화번호를 앞의 두 명만 보이시오)
select rownum "순번", custid, name, phone from Customer
where rownum <= 2;

--4-12(평균 주문금액 이하의 주문에 대해서 주문번호와 금액을 보이시오)
select orderid, saleprice from Orders
where saleprice <= (select AVG(saleprice) from Orders);

--4-13(각 고객의 평균 주문금액보다 큰 금액의 주문 내역에 대해서 주문번호, 고객번호, 금액을 보이시오)
select orderid, custid, saleprice from Orders md
where saleprice > (select AVG(saleprice) from Orders so
                                        where md.custid = so.custid);
                                        
--4-14('대한민국'에 거주하는 고객에게 판매한 도서의 총판매액을 구하시오)
select sum(saleprice) "total" from Orders
where custid in (select custid from Customer
                                where address like '%대한민국%');
                                
--4-15(3번 고객이 주문한 도서의 최고 금액보다 더 비싼 도서를 구입한 주문의 주문번호와 금액을 보이시오)
select orderid, saleprice from Orders
where saleprice > all (select saleprice from Orders
                                        where custid = 3);
                                        
--4-16(EXISTS 연산자를 사용하여 '대한민국에 거주하는 고객에게 판매한 도서의 총판매액을 구하시오)
select sum(saleprice) "total" from Orders od
where exists (select * from Customer cs
                        where address like '%대한민국%'
                        and cs.custid = od.custid);
                        
--4-17(마당서점의 고객별 판매액을 보이시오(고객이름과 고객별 판매액 출력)
select (select name from Customer cs
                    where cs.custid = od.custid) "name", sum(saleprice) "total" from Orders od
group by od.custid;

--4-18(Orders 테이블에 각 주문에 맞는 도서 이름을 입력하시오)
alter table Orders add bookname VARCHAR2(40);

update Orders
set bookname = (select bookname from Book
                                where Book.bookid = Orders.bookid);
                                
alter table Orders drop column bookname;

--4-19(고객번호가 2 이하인 고객의 판매액을 보이시오(고객이름과 고객별 판매액 출력)
select cs.name, sum(od.saleprice) "total" from (select custid, name from Customer
                                                where custid <= 2) cs, Orders od
where cs.custid = od.custid
group by cs.name;

--뷰 생성문
create view Vorders
as select O.orderid, O.custid, C.name, O.bookid, B.bookname, O.saleprice, O.orderdate 
from Orders O, Customer C, Book B
where O.custid = C.custid and O.bookid = B.bookid;

--뷰 갱신 제약
update Vorders
set saleprice = 6500
where orderid = 1;

--뷰의 생성
select * from Book
where bookname like '%축구%';

create view vw_Book
as select * from Book
where bookname like '%축구%';

--4-20(주소에 '대한민국을 포함하는 고객들로 구성된 뷰를 만들고 조회하시오. 뷰의 이름은 vw_Customer로 한다)
create view vw_Customer
as select * from Customer
where address like '%대한민국%';

select * from vw_Customer;

--4-21(고객 이름과 도서 이름을 함께 확인할 수 있는 뷰를 생성하고, '김연아' 고객이 구입한 도서의 주문번호, 도서명, 주문금액을 조회하시오)
create view vw_Orders (orderid, custid, name, bookid, bookname, saleprice, orderdate)
as select od.orderid, od.custid, cs.name, od.bookid, bk.bookname, od.saleprice, od.orderdate 
from Orders od, Customer cs, Book bk
where od.custid = cs.custid and od.bookid = bk.bookid;

select orderid, bookname, saleprice from vw_Orders
where name = '김연아';

--4-22
create or replace view vw_Customer (custid, name, address)
as select custid, name, address from Customer
where address like '%영국%';

select * from vw_Customer;

--뷰의 삭제
--4-23(앞서 생성한 뷰 vw_Customer를 삭제하시오)
drop view vw_Customer;
--select * from vw_Customer; 오류 남
select * from User_Objects;