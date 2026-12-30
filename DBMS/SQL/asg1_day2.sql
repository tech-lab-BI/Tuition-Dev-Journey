select * from sailor;
select * from boat;
select * from reserve;
--?1) Find the names and ages of all sailors.
select sname, mname, surname, age from sailor;
--?2) Show names under the heading of names_of_sailors and add 2 to age. // alias
select sname as names_of_sailors, age+2 as age from sailor;
--?3) Select all records from sailors in ascending order by name;
select * from sailor order by sname;
--?4) Show all sailors name.
select sname, mname, surname from sailor;
--?5) Select all distinct sailors name.
select DISTINCT(sname) from sailor;
--?6) Show all distinct sailors names, ratings who have rating between 5 and 10.
select DISTINCT(sname), rating from sailor where rating between 5 and 10;
--?7) Select all records from sailors in ascending order by rating and descending order by age.
select * from sailor order by rating asc, age desc;
--?8) Select all records from sailors whose rating>7.
select * from sailor where rating > 7;
--?9) Find records for sailor name Horatio and age-35.4.
select * from sailor where sname = 'Horatio' and age = 35.4;
--?10) Find records for sailor name Horatio or age-35.4.
select * from sailor where sname = 'Horatio' or age = 35.4;
--?11) Select names of sailors who have reserved boat 104.
select sname, mname, surname from sailor where sid in (select sid from reserve where bid=104);
--?12) Find sid of sailors who have reserved red boat
select sid, sname from sailor where sid in (select sid from reserve where bid in (select bid from boat where color='red'));
--?13) Select records for name beginning with 'B'.
select sname, mname, surname from sailor where sname like 'B%';
--?14) Select records for name containing 'B'/'b'.
select sname, mname, surname from sailor where (sname like '%B%' or sname like '%b%')
or (mname like '%B%' or mname like '%b%')
or (surname like '%B%' or surname like '%b%');
--?15) Select names for rating present.
select sname from sailor where rating is not null;
--?16) a) Select names for mname present.
--select sname from sailor where mname <> null; // unsafe
select sname from sailor where mname is not null;
--b) Select names for mname present.
select * from sailor where mname is null;
--?17) Find color of boats reserved by Lubber.
select color from boat where bid in 
(select  bid from reserve where sid in 
(select sid from sailor where sname='Lubber'));
--?18) Find a sailor name that has reserved at least once boat.
select sname from sailor where sid in (
select sid from reserve where bid in (
select bid from boat));
--?19) Compute the increments of rating of persons who have sailed on diff boats on the same day
--?20) Find name of sailors whose name begins and ends with B and has at least 3 characters.
select sname, mname, surname from sailor where sname like 'B%' and sname like '%b' and length(sname) >= 3;
--?21) Find names of a sailor whose name begins and ends with 'B' and has exactly 3 chars.
select sname, mname, surname from sailor where sname like 'B%' and sname like '%b' and length(sname) = 3;
--?22) Find names of sailors who have reserved a red boat or a green boat.
select sname, mname, surname from sailor where (sid in 
(select sid from reserve where bid in 
(select bid from boat where color in ('red','green'))));
--?23) Find names of sailors who have reserved a red boat but not a green boat.
select sname from sailor 
where (sid in (select sid from reserve 
where bid in (select bid from boat 
where color='red' and color <> 'green')));
--?24) Find names of sailors who have reserved boat 103.
select sname, mname, surname from sailor where (sid in 
(select sid from reserve where bid in 
(select bid from boat where bid = 103)));
--?25) Find names of sailors who have reserved red boat.
select sname, mname, surname from sailor where (sid in 
(select sid from reserve where bid in 
(select bid from boat where color in ('red'))));
--?26) Find names of sailors who have not reserved red boat.
select sname, mname, surname from sailor 
where (sid in (select sid from reserve 
where bid not in (select bid from boat 
where color in ('red'))));
--?27) Count distinct sailor name from sailors.
select count(distinct(sname)) from sailor;
--?28) a) Find all records for the rating>some sailor name where sailor name like 'Horatio'.
select * from sailor where rating > any (select rating from sailor where sname='Horatio');
--?29) a) Find all records for the rating<some sailor name where sailor name like 'Horatio'.
select * from sailor where rating < any (select rating from sailor where sname='Horatio');
--?30) Select all records for s_name neither Lubber nor Horatio.
select * from sailor where sname not in ('Lubber', 'Horatio');
--?31) Find names of sailors whose rating is>9 or <4 using multi row sub query operator.
--?32)
--?33) Find average age of sailors with rating 10.
select avg(age) from sailor where rating=10;
--?34) Find the name of sailor who are older than oldest sailor of rating-10.
select sname from sailor where age > (select max(age) from sailor where rating=10);
--?35) Find the age of youngest sailor for each rating level.
select min(age), rating from sailor group by rating;
--?36) Find the name of each sailor who is eligible to vote for each rating level.
select sname, age, rating from sailor where age >= 18 group by rating;
--?37) Find the age of youngest sailor who is eligible to vote for each rating level with at least two such sailors.
select min(age) from sailor group by rating;
--?38) Find the average age of sailor for each rating level with at least two such sailor.
select avg(age), rating from sailor group by rating;
--?39) For each red boat count the no of reservations for this boat.
select count(*) from reserve where bid in (select bid from boat where color='red');
--?40. Find sailor with highest rating.
select max(rating) from sailor;
--?41. Find those rating for which the average age of sailors is minimum over all rating.

--?42. Find sailors who have reserved all boats.

-- UN - 19, 23, 26, 28, 37, 38, 40, 41, 42