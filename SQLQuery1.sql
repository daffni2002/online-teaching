select @@SERVERNAME
create database project2
use project2
------------------------------------------ Student ----------------------------------------------------------------------------------------------------------------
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

create procedure updstu(@stuusername varchar(30),@stupwd varchar(30),@stuconfirmpwd varchar(30))
as
update student set stupwd=@stupwd,stuconfirmpwd=@stuconfirmpwd where stuusername=@stuusername

create table feedback(stuname varchar(15),stumobile bigint,stufeedback varchar(50))

create procedure insfeedback(@stuname varchar(15),@stumobile bigint,@stufeedback varchar(50))
as
insert into feedback values(@stuname,@stumobile,@stufeedback)

exec insfeedback 'imthi',9876543210,'hii'
select * from feedback

create procedure studentupdate(@stuname varchar(15),@stumobile bigint,@stuemail varchar(15),@stuaddress varchar(20),@stucity varchar(10),@stupincode int,@stucourse varchar(15))
as
update student set stumobile=@stumobile,stuemail=@stuemail,stuaddress=@stuaddress,stucity=@stucity,stupincode=@stupincode,stucourse=@stucourse where stuname=@stuname
drop procedure updstudent 
create procedure updstudent(@stuemail varchar(50),@stumobile bigint,@stuaddress varchar(50),@stucity varchar(50),@stupincode varchar(50),@stueducation varchar(10),@stuname varchar(50))
 as
 update student set stuemail=@stuemail,stumobile=@stumobile,stuaddress=@stuaddress,stucity=@stucity,stupincode=@stupincode,stueducation=@stueducation where stuname=@stuname
 select * from student
 create table student1( studname varchar(35),studmessage varchar(1000))  
drop procedure instudent2
create procedure instudent2(@studname varchar(35),@studmessage varchar(1000))
as
insert into student1 values(@studname,@studmessage)

create table stupassword(username varchar(10),newpwd varchar(10),confirmpwd varchar(10))

create procedure inspassword(@username varchar(10),@newpwd varchar(10),@confirmpwd varchar(10))
as 
insert into stupassword(@username,@newpwd,@confirmpwd)
drop table student1
drop procedure instudent2



drop table student1
drop procedure instudent1


select @@SERVERNAME
------------------------------------------ Staff  -------------------------------------------------------------------------------------------------------------
drop table staff
drop procedure insstaff
create table staff(staname varchar(15),stamobile bigint, staemail varchar(15),staaddress varchar(20),stacity varchar(10), stapincode int,staeducation varchar(15), staexp varchar(15),stabranch varchar(15),staimg varchar(15),stausername varchar(10), stapwd varchar(10),staconfirmpwd varchar(10))

create procedure insstaff(@staname varchar(15),@stamobile bigint,  staemail varchar(15),staaddress varchar(20),stacity varchar(10), stapincode int,staeducation varchar(15), staexp varchar(15),stabranch varchar(15),staimg varchar(15),stausername varchar(10), stapwd varchar(10),staconfirmpwd varchar(10))
 varchar(15),@staaddress varchar(20),@stacity varchar(10), @stapincode int,@staeducation varchar(15), @staexp varchar(15),@stabranch varchar(15),@staimg varchar(15),@stausername varchar(10), @stapwd varchar(10),@staconfirmpwd varchar(10))
as
insert into staff values(@staname,@stamobile,@staemail,@staaddress,@stacity,@stapincode,@staeducation,@staexp,@stabranch,@staimg,@stausername,@stapwd,@staconfirmpwd)
select * from staff 
exec insstaff 'imthi' , 9876543210,'imthi123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','imthi','imthi','imthi'
exec insstaff 'imran' , 9876543210,'imran123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','imran','imran'
exec insstaff 'jaya' , 9876543210,'jaya123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','jaya','jaya'
exec insstaff 'pradeep' , 9876543210,'pradeep123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','pradeep','pradeep'
exec insstaff 'susai' , 9876543210,'susai123@gmail.com','4th street,guindy','chennai',600032,'msc.it ','3yrs','dotnet','staff img','susai','susai'

create procedure updstaff(@staemail varchar(50),@stamobile bigint,@staaddress varchar(50),@stacity varchar(50),@stapincode varchar(50),@staeducation varchar(15), @staexp varchar(15),@staname varchar(50))
 as
update staff set staemail=@staemail,stamobile=@stamobile,staaddress=@staaddress,stacity=@stacity,stapincode=@stapincode,staeducation=@staeducation,staexp=@staexp where staname=@staname

drop procedure updstaff

create procedure updstaff(@staemail varchar(50),@stamobile bigint,@staaddress varchar(50),@stacity varchar(50),@stapincode varchar(50),@staeducation varchar(15), @staexp varchar(15),@staname varchar(50) )
 as
 update staff set staemail=@staemail,stamobile=@stamobile,staaddress=@staaddress,stacity=@stacity,stapincode=@stapincode,staeducation=@staeducation,staexp=@staexp where staname=@staname

 create table staff1( staffname varchar(35),staffmessage varchar(1000))  

create procedure instaff2(@staffname varchar(50),@staffmessage varchar(1000))
as
insert into staff1 values(@staffname,@staffmessage)

create table staff1( staffname varchar(35),staffmessage varchar(1000))  



select * from staff

create procedure disstaff
as
select * from staff
------------------------------------Admin ------------------------------------------------------------------------------------------------------------------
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



drop table adminlogin
drop procedure inspwd
create table adminlogin(username varchar(10),pwd varchar(10))
create procedure admlogin(@username varchar(10),@pwd varchar(10))
as 
insert into adminlogin values(@username,@pwd)

exec admlogin 'admin','admin123'

select * from adminlogin

create procedure updadmin(@username varchar(30),@pwd varchar(30))
as
update adminlogin set pwd= @pwd where username=@username



create procedure updadm(@stausername varchar(30),@stapwd varchar(30),@staconfirmpwd varchar(30))
as
update staff set stapwd= @stapwd,staconfirmpwd =@staconfirmpwd where stausername=@stausername

select * from staff
select * from student

exec instudent1 'ADO.net','shalin','Dotnet'

create table uploadstaff(sid int,name varchar(30),mobile varchar(30),address varchar(100),
city varchar(20),pincode int,image nvarchar(1000),qualification varchar(10),Cname varchar(50),email varchar(50),password varchar(50))

create procedure insupload(@sid int,@name varchar(30),@mobile varchar(30),@address varchar(100),
@city varchar(20),@pincode int,@image nvarchar(1000),@qualification varchar(10),@Cname varchar(50),@email varchar(50),@password varchar(50))
as
insert into uploadstaff values(@sid,@name,@mobile,@address,@city,@pincode,@image,@qualification,@Cname,@email,@password)
 

create table staffupload(uid int identity primary key ,staff varchar(50),cname varchar(100),TITLE varchar(100),DETAIL nvarchar(1000))
drop table staffupload

create procedure insupload(@staff varchar(50),@cname varchar(100),@TITLE varchar(100),@details nvarchar(1000))
as
insert into staffupload values(@staff,@cname,@TITLE,@details)
drop procedure insupload
create procedure dis
as
select * from staffupload
 ------------------------------- Admin Login---------------------------------------------------------------------------
 drop table log
 drop procedure chklog 
create table log(uid varchar(10),pwd varchar(10))
create procedure chklog (@uid varchar (10),@pwd varchar (10))
as
insert into log values('admin','admin123')
--insert into log values('admin','admin123')
--insert into log values('admin','admin123')
 select * from log
 
 
 

 
