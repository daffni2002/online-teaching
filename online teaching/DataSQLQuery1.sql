
create table userreg (uname varchar(10),mobileno bigint,emailid varchar(20),city varchar(10),pincode int)

create procedure insreg(@uname varchar(10),@mobileno bigint,@emailid varchar(20),@city varchar(10),@pincode int)
as
insert into userreg values(@uname,@mobileno,@emailid,@city,@pincode)

exec insreg 'imthi',9876543210,'mohammadimthiyas21@gmail.com','chennai','600032'
exec insreg 'deepak',9876543210,'deepak@gmail.com','chennai','600032'
exec insreg 'pradeep',9876543210,'pradeep@gmail.com','chennai','600032'
select * from userreg

drop table userreg
drop procedure insreg

create table homepage(newtask varchar(10),listalltask varchar(10),modifytask varchar(10),deletetask varchar(10))

create procedure inshome(@newtask varchar(10),@listalltask varchar(10),@modifytask varchar(10),@deletetask varchar(10))
as
insert into homepage values(@newtask,)

create table stock (stockid int,stockname varchar(10),stockstatus varchar(10))

create procedure insstock(@stockid int,@stockname varchar(10),@stockqntity int)
as
insert into stock values(@stockid,@stockname,@stockqntity)

exec insstock 1,rice,2
select * from stock

drop table task
drop procedure instask
create table task ( taskid int,taskname varchar(30))

create procedure instask(@taskid int,@taskname varchar(30))
as
insert into task values(@taskid,@taskname)
exec instask 'complete project'
 select * from task
 create table modifytask ( taskid int,taskname varchar(30),taskstatus checkbox)

create procedure modtask(@taskid int,@taskname varchar(30) taskstatus BOOLEAN )
as
insert into task values(@taskid,@taskname)

CREATE PROCEDURE InsertTask (
    IN p_taskid INT,
    IN p_taskname VARCHAR(255),
    IN p_taskstatus BOOLEAN
)
BEGIN
    -- Insert the values into the tasks table
    INSERT INTO tasks (taskid, taskname, taskstatus)
    VALUES (p_taskid, p_taskname, p_taskstatus);
    
    -- Optionally, you can return a message to indicate success
    SELECT 'Task inserted successfully' AS message;
END$$


