create database Createprocedure;

use Createprocedure;

create table Authors(
AuthId int primary key,
AuthName varchar(15),
country varchar(15)
);
create table Bokks(
BookId int primary key ,
Title varchar(30),
price int check(price>0),
AuthorId int,
foreign key (AuthorId)
references Authors(AuthId)
on delete cascade
on update cascade

);
INSERT INTO Authors VALUES
(1, 'APJ Abdul Kalam', 'India'),
(2, 'Chetan Bhagat', 'India');

INSERT INTO Bokks VALUES
(101, 'Wings of Fire', 500, 1),
(102, 'Half Girlfriend', 300, 2);


create procedure GetallBooks
as
begin 
 select Title
   from Bokks

   end

   exec dbo.GetallBooks;

create procedure GetBooksByAuthor
@AuthorName varchar(50)
as 
begin 
  select b.Title 
  from Bokks b
  inner join Authors a
  on b.AuthorId=a.AuthId
  where a.AuthName=@AuthorName
  end;

  exec dbo.GetBooksByAuthor 'APJ Abdul Kalam';

  create function CountBooks (@AuthorName varchar(50))
  returns int
  as 
  begin 
  declare @BookCount int;

   select @BookCount=count(*) 
   from Bokks b
   inner join Authors a
   on a.AuthId=b.AuthorId
   where a.AuthName=@AuthorName

   return @BookCount;

   end;

   select dbo.CountBooks('Chetan Bhagat') as Bookcount;