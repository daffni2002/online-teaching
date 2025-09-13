select @@SERVERNAME
create database project2

drop table student
drop procedure insstudent
create table student(stuname varchar(15),stumobile bigint, stuemail varchar(15),stuaddress varchar(20),stucity varchar(10), stupincode int,stuimage varchar(50),stucourse varchar(15),stuusername varchar(10), stupwd varchar(10),stuconfirmpwd varchar(15))

create procedure insstudent(@stuname varchar(15),@stumobile bigint, @stuemail varchar(15),@stuaddress varchar(20),@stucity varchar(10), @stupincode int,@stuimage varchar(50),@stucourse varchar(15),@stuusername varchar(10), @stupwd varchar(10),@stuconfirmpwd varchar(15))
as
insert into  student values(@stuname,@stumobile,@stuemail,@stuaddress,@stucity,@stupincode,@stuimage,@stucourse,@stuusername,@stupwd,@stuconfirmpwd)

exec insstudent 'imthi' , 9876543210,'imthi123@gmail.com','4th street,guindy','chennai',600032,'student img','Dotnet fs','imthiyas','imthi','imthi'
exec insstudent 'imran' , 9876543210,'imran123@gmail.com','4th street,guindy','chennai',600032,'student img','java fs','imran','imran','imran'
exec insstudent 'jaya' , 9876543210,'jaya123@gmail.com','4th street,guindy','chennai',600032,'student img','python fs','jaya','jaya','jaya'
exec insstudent 'pradeep' , 9876543210,'pradeep123@gmail.com','4th street,guindy','chennai',600032,'student img','mern fs','pradeep','pradeep','pradeep'
exec insstudent 'susai' , 9876543210,'susai123@gmail.com','4th street,guindy','chennai',600032,'student img','data analytics','susai','susai','susai'
select * from student
select @@SERVERNAME
create table staff(staname varchar(15),stamobile bigint, staemail varchar(15),staaddress varchar(20),stacity varchar(10), stapincode int,staeducation varchar(15), staexp varchar(15),stabranch varchar(15),staimg varchar(15),stausername varchar(10), stapwd varchar(10))

create procedure insstaff(@staname varchar(15),@stamobile bigint, @staemail varchar(15),@staaddress varchar(20),@stacity varchar(10), @stapincode int,@staeducation varchar(15), @staexp varchar(15),@stabranch varchar(15),@staimg varchar(15),@stausername varchar(10), @stapwd varchar(10))
as
insert into staff values(@staname,@stamobile,@staemail,@staaddress,@stacity,@stapincode,@staeducation,@staexp,@stabranch,@staimg,@stausername,@stapwd)
select * from staff
exec insstaff 'imthi' , 9876543210,'imthi123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','imthi','imthi'
exec insstaff 'imran' , 9876543210,'imran123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','imran','imran'
exec insstaff 'jaya' , 9876543210,'jaya123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','jaya','jaya'
exec insstaff 'pradeep' , 9876543210,'pradeep123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','pradeep','pradeep'
exec insstaff 'susai' , 9876543210,'susai123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','susai','susai'

select * from staff
drop table addbranch
drop procedure insbranch
create table addbranch(branchname varchar(15))
create procedure insbranch(@branchname varchar(15))
as
insert into addbranch values(@branchname)

exec insbranch 'dotnet fs'
exec insbranch 'java fs'
exec insbranch 'python fs'
exec insbranch 'mern fs'

select * from addbranch

select * from student

create table feedback(stuname varchar(15),stumobile bigint,stufeedback varchar(50))

create procedure insfeedback(@stuname varchar(15),@stumobile bigint,@stufeedback varchar(50))
as
insert into feedback values(@stuname,@stumobile,@stufeedback)

exec insfeedback 'imthi',9876543210,'hii'
select * from feedback

create table password(currpwd varchar(10),newpwd varchar(10),confpwd varchar(10))

create procedure changepassword(@currpwd varchar(10),@newpwd varchar(10),@confpwd varchar(10))
as
insert into password values(@currpwd,@newpwd,@confpwd)

exec changepassword 'staff','staff123','staff123'
select * from password
 
select GETDATE
SELECT CURRENT_TIMESTAMP AT TIME ZONE 'UTC' AT TIME ZONE 'India Standard Time'






create table log(uid varchar(10),pwd varchar(10))
create procedure chklog (@uid varchar (10),@pwd varchar (10))
as
insert into log values('staff','staff')
 select * from log

exec chklog 'staff' , 'staff' 

drop procedure chklog

