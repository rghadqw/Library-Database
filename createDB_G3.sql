--->Super/Parent Table:
create table Items(
item_id int primary key,
item_title Varchar(100) not null
);
-->Subs/Children Tables Of The Parent Items:
create table Books(
item_id int primary key,
book_ISBN char(13) unique not null,
book_ISSN char(8) unique not null,
author varchar(50) not null,
publisher varchar(100),
Notes varchar(300),
status char(15) check (status in('available','not available')),
foreign key (item_id) references Items on delete cascade
);

create table Thesis(
item_id int primary key,
call_number varchar(30) unique not null,
author varchar(50) not null,
location varchar(100),
description varchar(300),
foreign key (item_id) references Items on delete cascade
);

create table Jurnals(
item_id int primary key,
jurnal_type char(20) check (jurnal_type in ('articles','newspaper')),
call_number varchar(30) unique not null,
title varchar(100) not null,
jurnal_availability char(15) check (jurnal_availability in ('available','not available')),
foreign key (item_id) references Items on delete cascade
);

create table SoundRec(
item_id int primary key,
unique_num varchar(30) unique not null,
location varchar(100),
description varchar(300),
publisher varchar(100),
foreign key (item_id) references Items on delete cascade
);

create table VideoRec(
item_id int primary key,
unique_num varchar(30) unique not null,
location varchar(100),
description varchar(300),
publisher varchar(100),
foreign key (item_id) references Items on delete cascade
);

create table OnlineDB(
item_id int primary key,
DB_privileges char(10) check (DB_privileges in('staff','student')),
foreign key (item_id) references Items on delete cascade
);

create table Collections(
item_id int primary key,
collection_name varchar(100) unique not null,
collection_type char(20),
c_serial_num char(20) unique not null,
foreign key (item_id) references Items on delete cascade

);

-->Subs/Children Tables Of The Parent Items:

--> a member type:
create table member_type(
mem_type_id int primary key,
mem_type char(30) check (mem_type in('undergraduate','postgraduate','staff','community patrons'))
);
---->Super/Parent Table:
create table Members(
member_id int primary key,

member_name char(20) not null,
mem_type_id int,
PIN char(10) not null,
member_birth_date date not null,
member_adress varchar(100),
member_contact_num varchar(20) not null,
join_date date not null,
expire_date date,
member_status char(10) check (member_status in('active','inactive')),
foreign key (mem_type_id) references member_type(mem_type_id) on delete cascade
);

--> a member privileges:

create table mem_privileges(
privilage_num int primary key,
privilage_name varchar(30),
mem_type_id int,
loan_period int not null,
max_mem_item int,
max_mem_renwal int,
foreign key (mem_type_id) references member_type(mem_type_id) on delete cascade
);


---->Super/Parent Table:
create table Rooms(
room_id int primary key,
room_num char(5) unique not null,
room_status char(10) check (room_status in('available','busy')),
duration int not null,
location varchar(300)

);

-->Subs/Children Tables Of The Parent Rooms:

create table Lab(
room_id int primary key references Rooms(room_id) on delete cascade
);

create table Reading_Room(
room_id int primary key references Rooms(room_id) on delete cascade
);

create table Working_Room(
room_id int primary key references Rooms(room_id) on delete cascade
);



---->Super/Parent Table:

create table Loans(
loan_id int primary key,
member_id int,
item_id int,
loan_date date not null,
due_date date not null,
loan_status varchar(30) check (loan_status in('borrowed','returned','overdue')),
foreign key (item_id) references Items(item_id) on delete cascade,
foreign key (member_id) references Members(member_id) on delete cascade

);

-->Sub/Child Table:
create table Short_Loan(
loan_id int primary key,
s_loan_callnum char(10)unique not null,
rules varchar(500) not null,
foreign key (loan_id) references Loans(loan_id) on delete cascade
);

---->Extras:

create table RoomBooking(
booking_id int primary key,

room_id int,
member_id int,
start_time timestamp not null,
end_time timestamp not null,
booking_status varchar(30) check (booking_status in('reserved','cancelled','completed')),
foreign key (room_id) references Rooms(room_id) on delete cascade,
foreign key (member_id) references Members(member_id) on delete cascade
);

create table Reservations(
reservation_id int primary key,
member_id int,
item_id int,
reservation_date date not null,
expiry_date date not null,
reservation_status varchar(30) check (reservation_status in('pending','cancelled','completed')),
foreign key (item_id) references Items(item_id) on delete cascade,
foreign key (member_id) references Members(member_id) on delete cascade
);

create table Fines(
fine_id int primary key,
member_id int,
fine_date date,
payment_date date,
fine_amount decimal(10,2) not null,
description varchar(300),
fine_status varchar(30) check (fine_status in('pending','paid')),
foreign key (member_id) references Members(member_id) on delete cascade
);

——————————————————————————————————————————————————————

-- Insertion:

 --Table items:
         INSERT INTO Items (item_id, item_title)
VALUES (1, 'Introduction to Database Systems');
       INSERT INTO Items (item_id, item_title)
VALUES (2, 'Data Structures and Algorithms');

-- Table books

        INSERT INTO Books (item_id, book_ISBN, book_ISSN, author, publisher, Notes, status)
VALUES
(2, '9780987654321', '87654321', 'Sara Ali', 'Maktabat Al-Maarifah', 'Introduction to data structures and algorithms', 'not available');

        INSERT INTO Books (item_id, book_ISBN, book_ISSN, author, publisher, Notes, status)
VALUES
(1, '9781234567890', '12345678', 'Ahmed Al-Shami', 'Dar Al-Fikr Al-Arabi', 'A comprehensive guide to database systems', 'available');

-- Table Thesis
       INSERT INTO Thesis (item_id, call_number, author, location, description)
VALUES
(1, 'THS-001', 'Dr. Ahmed Al-Shami', 'Library Section A', 'A detailed study on modern database systems and their applications.');
        INSERT INTO Thesis (item_id, call_number, author, location, description)
VALUES
(2, 'THS-002', 'Dr. Sara Ali', 'Library Section B', 'Research on algorithms and data structures, with practical implementation examples.');

-- Table Jurnals
        INSERT INTO Jurnals (item_id, jurnal_type, call_number, title, jurnal_availability)
VALUES
(1, 'articles', 'JRN-001', 'A Study on Modern Technology Trends', 'available');
        INSERT INTO Jurnals (item_id, jurnal_type, call_number, title, jurnal_availability)
VALUES
(2, 'newspaper', 'JRN-002', 'Daily News Update', 'not available');

-- Table SoundRec
  INSERT INTO SoundRec (item_id, unique_num, location, description, publisher)
VALUES
(1, 'SRC-001', 'Music Section A', 'A collection of classical music from the 19th century.', 'Classic Sounds');

 INSERT INTO SoundRec (item_id, unique_num, location, description, publisher)
VALUES
(2, 'SRC-002', 'Music Section B', 'Modern electronic music collection for study and relaxation.', 'Future Beats');

-- Table VideoRec

  INSERT INTO VideoRec (item_id, unique_num, location, description, publisher)
VALUES
(1, 'VID-001', 'Video Section A', 'Documentary on the history of technology.', 'Tech Films');

 INSERT INTO VideoRec (item_id, unique_num, location, description, publisher)
VALUES
(2, 'VID-002', 'Video Section B', 'A collection of famous Hollywood movies.', 'Hollywood Studios');

-- Table OnlineDB
        INSERT INTO OnlineDB (item_id, DB_privileges)
VALUES
(1, 'staff');

         INSERT INTO OnlineDB (item_id, DB_privileges)
VALUES
(2, 'student');

-- Table Collections
    INSERT INTO Collections (item_id, collection_name, collection_type, c_serial_num)
VALUES
(1, 'Technology Collection', 'Digital', 'COL-001');
   INSERT INTO Collections (item_id, collection_name, collection_type, c_serial_num)
VALUES
(2, 'History of Science', 'Physical', 'COL-002');

 
-- Table member_type
   INSERT INTO member_type (mem_type_id, mem_type) VALUES (1, 'undergraduate');
 INSERT INTO member_type (mem_type_id, mem_type) VALUES (2, 'postgraduate');
INSERT INTO member_type (mem_type_id, mem_type) VALUES (3, 'staff');
INSERT INTO member_type (mem_type_id, mem_type) VALUES (4, 'community patrons');

-- Table Members
  INSERT INTO Members (member_id, member_name, mem_type_id, PIN, member_birth_date, member_adress, member_contact_num, join_date, expire_date,member_status)
VALUES
(1, 'Ahmed Ali', 1, '1234567890', TO_DATE('1990-05-15', 'YYYY-MM-DD'), '123 Main St, City', '0501234567', TO_DATE('2022-01-01', 'YYYY-MM-DD'), TO_DATE('2023-12-31', 'YYYY-MM-DD'),'active');

 INSERT INTO Members (member_id, member_name, mem_type_id, PIN, member_birth_date, member_adress, member_contact_num, join_date, expire_date,member_status)
VALUES
(2, 'Sara Mohamed', 3, '0987654321', TO_DATE('1985-09-10', 'YYYY-MM-DD'), '456 Elm St, City', '0509876543', TO_DATE('2021-06-15', 'YYYY-MM-DD'), TO_DATE('2024-06-15', 'YYYY-MM-DD'), 'inactive');

-- Table mem_privileges
   INSERT INTO mem_privileges (privilage_num, privilage_name, mem_type_id, loan_period, max_mem_item, max_mem_renwal)
VALUES (1, 'Undergraduation Privileges', 1, 14, 5, 2);
     INSERT INTO mem_privileges (privilage_num, privilage_name, mem_type_id, loan_period, max_mem_item, max_mem_renwal)
VALUES (2, 'Staff Privileges', 3, 30, 10, 5);


-- Table Rooms

   INSERT INTO Rooms (room_id, room_num, room_status, duration, location)
VALUES
(1, 'A101', 'available', 2, 'First floor, Wing A');
   INSERT INTO Rooms (room_id, room_num, room_status, duration, location)
VALUES
(2, 'B202', 'busy', 3, 'Second floor, Wing B');


-- Table Lab
  INSERT INTO Lab (room_id)
VALUES
(1);
   INSERT INTO Lab (room_id)
VALUES
(2);
 --  Table Reading_Room
  INSERT INTO Reading_Room (room_id)
VALUES
(1);
   INSERT INTO Reading_Room (room_id)
VALUES
(2);

-- Table Working_Room
   INSERT INTO Working_Room (room_id)
VALUES
(1);
      INSERT INTO Working_Room (room_id)
VALUES
(2);

-- Table Loans

    INSERT INTO Loans (loan_id, member_id, item_id, loan_date, due_date, loan_status)
VALUES
(1, 1, 1, TO_DATE('2025-03-20', 'YYYY-MM-DD'), TO_DATE('2025-04-03', 'YYYY-MM-DD'), 'borrowed');

  INSERT INTO Loans (loan_id, member_id, item_id, loan_date, due_date, loan_status)
VALUES
(2, 2, 2, TO_DATE('2025-03-22', 'YYYY-MM-DD'), TO_DATE('2025-04-05', 'YYYY-MM-DD'), 'overdue');


-- Table Short_Loan

    INSERT INTO Short_Loan (loan_id, s_loan_callnum, rules)
VALUES

(1, 'S12345', 'Must be returned within 2 days of borrowing.');

    INSERT INTO Short_Loan (loan_id, s_loan_callnum, rules)
VALUES
(2, 'S67890', 'Available only for 3 days, no renewals allowed.');

 -- Table RoomBooking

   INSERT INTO RoomBooking (booking_id, room_id, member_id, start_time, end_time, booking_status)
VALUES
(1, 1, 1, TO_TIMESTAMP('2025-03-30 09:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-03-30 12:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'reserved');

   INSERT INTO RoomBooking (booking_id, room_id, member_id, start_time, end_time, booking_status)
VALUES
(2, 2, 2, TO_TIMESTAMP('2025-03-30 14:00:00', 'YYYY-MM-DD HH24:MI:SS'), TO_TIMESTAMP('2025-03-30 17:00:00', 'YYYY-MM-DD HH24:MI:SS'), 'completed');


 -- Table Reservations
 
         INSERT INTO Reservations (reservation_id, member_id, item_id, reservation_date, expiry_date, reservation_status)
VALUES
(1, 1, 1, TO_DATE('2025-03-28', 'YYYY-MM-DD'), TO_DATE('2025-04-10', 'YYYY-MM-DD'), 'pending');
         INSERT INTO Reservations (reservation_id, member_id, item_id, reservation_date, expiry_date, reservation_status)
VALUES
(2, 2, 2, TO_DATE('2025-03-29', 'YYYY-MM-DD'), TO_DATE('2025-04-12', 'YYYY-MM-DD'), 'completed');

 --Table Fines

   INSERT INTO Fines (fine_id, member_id, fine_date, payment_date, fine_amount, description, fine_status)
VALUES
(1, 1, TO_DATE('2025-03-25', 'YYYY-MM-DD'), TO_DATE('2025-03-27', 'YYYY-MM-DD'), 50.00, 'Late return of book', 'paid');

        INSERT INTO Fines (fine_id, member_id, fine_date, payment_date, fine_amount, description, fine_status)
VALUES
(2, 2, TO_DATE('2025-03-26', 'YYYY-MM-DD'), NULL, 25.00, 'Damage to item', 'pending');

——————————————————————————————————————————————————————

--Triggers :

-- 1. updates a book’s status to available in the Books table when a loan's status is updated to returned  
CREATE OR REPLACE TRIGGER ReturnItem
AFTER UPDATE OF loan_status ON Loans
FOR EACH ROW  
BEGIN
    IF :NEW.loan_status = 'returned' THEN
        UPDATE Books 
        SET status = 'available'
        WHERE item_id = :NEW.item_id;
    END IF;
END;

-- 2.sets a book’s status to unavailable when the loan status is updated to borrowed
CREATE OR REPLACE TRIGGER TheBookUnavailable
AFTER UPDATE OF loan_status ON Loans
FOR EACH ROW  
BEGIN
    IF :NEW.loan_status = 'borrowed' THEN
        UPDATE Books 
        SET status = 'unavailable'
        WHERE item_id = :NEW.item_id;
    END IF;
END;
——————————————————————————————————————————————————————
-- Query
-- 1. Improves on the team's view by adding publisher info
SELECT 
    i.item_id, 
    i.item_title, 
    b.author, 
    b.publisher, 
    b.status
FROM items i 
JOIN Books b ON i.item_id = b.item_id
WHERE b.status = 'available';

-- 2- Shows complete loan history for a member (Ahmed Ali)
SELECT
    m.member_name,
    i.item_title,
    l.loan_date,  -- Fixed: changed from i.loan_date to l.loan_date
    l.due_date,
    l.loan_status,  -- Added to show current status
    CASE
        WHEN l.loan_status = 'overdue' THEN (CURRENT_DATE - l.due_date) * 5.00
        ELSE 0
    END AS potential_fine
FROM Loans l  -- Fixed: changed from uppercase I to lowercase l
JOIN Members m ON l.member_id = m.member_id
JOIN Items i ON l.item_id = i.item_id
WHERE m.member_id = 1;

-- 3-  Validates new bookings don't overlap (uses team's RoomBooking table)
SELECT
    r.room_num,
    COUNT(rb.booking_id) AS conflicting_bookings
FROM Rooms r
LEFT JOIN RoomBooking rb ON r.room_id = rb.room_id
WHERE r.room_id = 1
  AND NOT (
    TO_TIMESTAMP('2025-03-30 10:00:00', 'YYYY-MM-DD HH24:MI:SS') >= rb.end_time OR
    TO_TIMESTAMP('2025-03-30 11:00:00', 'YYYY-MM-DD HH24:MI:SS') <= rb.start_time
)
GROUP BY r.room_num;
-- 4- Applies team's short_loan rules to a specific item
SELECT 
    i.item_title,
    sl.rules AS short_loan_terms,
    (SELECT member_name FROM Members WHERE member_id = 1) AS requesting_member
FROM Short_Loan sl
JOIN Loans l ON sl.loan_id = l.loan_id
JOIN Items i ON l.item_id = i.item_id
WHERE i.item_id = 1;  -- "Introduction to Database Systems"

-- 5- Uses team's fines + member_type tables
SELECT 
    mt.mem_type,
    COUNT(f.fine_id) AS total_fines,
    SUM(f.fine_amount) AS amount_owed,
    SUM(CASE WHEN f.fine_status = 'paid' THEN f.fine_amount ELSE 0 END) AS paid_amount
FROM Fines f
JOIN Members m ON f.member_id = m.member_id
JOIN member_type mt ON m.mem_type_id = mt.mem_type_id
GROUP BY mt.mem_type;

-- 6- Shows loan/reservation status for an item (uses team's Loans + Reservations)
SELECT
    i.item_title,
    l.loan_date,
    l.due_date,
    r.reservation_date,
    r.expiry_date,
    CASE
        WHEN l.loan_status = 'borrowed' THEN 'On Loan'
        WHEN r.reservation_status = 'pending' THEN 'Reserved'
        ELSE 'Available'
    END AS current_status
FROM Items i
LEFT JOIN Loans l ON i.item_id = l.item_id AND l.loan_status = 'borrowed'
LEFT JOIN Reservations r ON i.item_id = r.item_id AND r.reservation_status = 'pending'
WHERE i.item_id = 2;


