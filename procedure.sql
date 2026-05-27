--5-1. Book 테이블에 한 개의 튜플을 삽입하는 InsertBook 프로시저를 작성하시오.
create or replace procedure InsertBook(

myBookID in number,
myBookName in varchar2,
myPublisher in varchar2,
myPrice in number)

as
begin
    insert into Book(bookid, bookname, publisher, price)
    values(myBookID, myBookName, myPublisher, myPrice);
end;
/
/* 프로시저 InsertBook을 테스트하는 부분 */
exec InsertBook(13, '스포츠과학', '마당과학서적', 25000);
select * from Book;

--5-2. 동일한 도서가 있는지 점검한 후 삽입하는 프로시저를 작성하시오.

create or replace procedure BookInsertOrUpdate(
    myBookID number,
    myBookName varchar2,
    myPublisher varchar2,
    myPrice int)
as
    mycount number;
begin
    select count(*) into mycount from Book
    where bookname like myBookName;
    if mycount != 0 then
        update Book set price = myPrice
        where bookname like myBookName;
    else
        insert into Book(bookid, bookname, publisher, price)
        values(myBookID, myBookName, myPublisher, myPrice);
    end if;
end;
/
/* BookInsertOrUpdate 프로시저를 실행하여 테스트하는 부분 */
exec BookInsertOrUpdate(15, '스포츠 즐거움', '마당과학서적', 25000);
select * from Book; /* 15번 튜플 삽입 결과 확인 */
/* BookInsertOrUpdate 프로시저를 실행하여 테스트하는 부분 */
exec BookInsertOrUpdate(15, '스포츠 즐거움', '마당과학서적', 20000);
select * from Book; /* 15번 튜플 가격 변경 확인 */

--5-3. Book 테이블에 저장된 도서의 평균 가격을 반환하는 프로시저를 작성하시오.
create or replace procedure AveragePrice(
    AverageVal out number)
as
begin
    select AVG(price) into AverageVal from Book where price is not null;
end;
/
/* 프로시저 AveragePrice를 테스트하는 부분 */
set serveroutput on;
declare
    AverageVal number;
begin
    AveragePrice(AverageVal);
    DBMS_output.put_line('책값 평균: ' || AverageVal);
end;
/

--5-4. Orders 테이블의 판매 도서에 대한 이익을 계산하는 프로시저를 작성하시오.
create or replace procedure Interest
as
    myInterest numeric;
    Price numeric;
    cursor InterestCursor is select saleprice from Orders;
begin
    myInterest := 0.0;
    open InterestCursor;
    loop
        fetch InterestCursor into Price;
        exit when InterestCursor%notfound;
        if Price >= 30000 then
            myInterest := myInterest + Price * 0.1;
        else
            myInterest := myInterest + Price * 0.05;
        end if;
    end loop;
    close InterestCursor;
    DBMS_output.put_line(' 전체 이익 금액 = ' || myInterest);
end;
/

--05.11. [프로시저]실습예제
--01. bookid를 입력받아 해당 도서의 bookname, publisher, price를 출력하는 프로시저를 작성하시오.
create or replace procedure BookInfo(
    myBookID in number)
as
    myBookName varchar2(40); -- myBookName Book.bookname%type; so zu schreiben ist besser
    myPublisher varchar2(40); -- myPublisher Book.publisher%type; so zu schreiben ist besser
    myPrice number; -- myPrice Book.price%type; so zu schreiben ist besser
begin
    select bookname, publisher, price
    into myBookName, myPublisher, myPrice
    from Book
    where bookid = myBookID;
    
    DBMS_output.put_line('bookname : ' || myBookName);
    DBMS_output.put_line('publisher : ' || myPublisher);
    DBMS_output.put_line('price : ' || myPrice);
end;
/

--02. 새로운 고객 정보(custid, name, address, phone)를 입력받아 Customer 테이블에 삽입하는 프로시저를 작성하시오.
create or replace procedure InsertCustomer(
    myCustID in number,
    myName in varchar2,
    myAddress in varchar2,
    myPhone in varchar2)
as
begin
    insert into Customer(custid, name, address, phone)
    values(myCustID, myName, myAddress, myPhone);
end;
/

--03. bookid와 새로운 price를 입력받아 해당 도서의 가격을 수정하는 프로시저를 작성하시오.
create or replace procedure UpdateBookPrice(
    myBookID in number,
    myPrice in number)
as
begin
    update Book
    set price = myPrice
    where bookid = myBookID;
end;
/

--04. custid를 입력받아 해당 고객의 주문 내역을 Orders 테이블에서 모두 삭제한 후,
-- Customer 테이블에서도 해당 고객을 삭제하는 프로시저를 작성하시오.
create or replace procedure DeleteCustomer(
    myCustID in number)
as
begin
    delete from Orders
    where custid = myCustID;

    delete from Customer
    where custid = myCustID;
end;
/

--05. orderid를 입력받아 해당 주문의 고객 이름, 도서명, 주문금액, 주문날짜를 출력하는 프로시저를 작성하시오.
create or replace procedure OrderInfo(
    myOrderID in number)
as
    myName Customer.name%type;
    myBookName Book.bookname%type;
    mySalePrice Orders.saleprice%type;
    myOrderDate Orders.orderdate%type;
begin
    select c.name, b.bookname, o.saleprice, o.orderdate
    into myName, myBookName, mySalePrice, myOrderDate
    from Orders o
    join Customer c on o.custid = c.custid
    join Book b on o.bookid = b.bookid
    where o.orderid = myOrderID;
    
    DBMS_output.put_line('고객 이름 : ' || myName);
    DBMS_output.put_line('도서명 : ' || myBookName);
    DBMS_output.put_line('주문금액 : ' || mySalePrice);
    DBMS_output.put_line('주문날짜 : ' || myOrderDate);
end;
/