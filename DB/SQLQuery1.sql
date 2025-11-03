Create table Members (
	MemberId int IDENTITY(1,1) PRIMARY KEY,
	Name varchar(100),
	Email Varchar(100) UNIQUE,
	Phone Varchar(100) ,
	Expiry_Date DATE,
	Join_Date DATE,
	Status Varchar(50),
	MemberShip_Type Varchar(100),
);
Create Table Publisher(
	publisher_id int IDENTITY(1,1) PRIMARY KEY,
	Name varchar (100),
	country varchar(50),
	contact_Email varchar(100),
	Estiplished_Date Date
)
Create table Book(
	BookId int IDENTITY(1,1) NOT NULL PRIMARY KEY ,
	publisher_id int NOT NULL,
	FOREIGN KEY (publisher_id) REFERENCES Publisher(publisher_id),
	Title varchar(100),
	ISBN int UNIQUE,
	Avaliable_Date Date,
	shelf_Location varchar(50),
	publication_year int,
	total_copies int,
	book_condition varchar(50)
)
Create Table Categories(
	category_id int IDENTITY(1,1) NOT NULL PRIMARY KEY,
	category_name varchar(100),
	description varchar(255)
)
create table BookCategory(
	BookId int NOT NULL,
	category_id int  NOT NULL,
	FOREIGN KEY (BookId) REFERENCES Book(BookId),
	FOREIGN KEY (category_id) REFERENCES Categories(category_id),
)
create table Author(
	author_id int IDENTITY(1,1) NOT NULL PRIMARY KEY,
	name varchar(100),
	biography varchar(100),
	birth_date Date,
	nationality varchar(50)
)
create table BookAuthor(
	BookId int NOT NULL,
	author_id int  NOT NULL,
	FOREIGN KEY (BookId) REFERENCES Book(BookId),
	FOREIGN KEY (author_id) REFERENCES Author(author_id),
)
create table branch (
	branch_id int IDENTITY(1,1) NOT NULL PRIMARY KEY,
	branch_name varchar(100),
	address varchar(255),
	phone varchar(100),
	manger_name varchar(100),
	opening_date Date

)
create table Reservation(
	reservation_id int IDENTITY(1,1) NOT NULL PRIMARY KEY,
	BookId int NOT NULL,
	MemberId int  NOT NULL,
	FOREIGN KEY (BookId) REFERENCES Book(BookId),
	FOREIGN KEY (MemberId) REFERENCES Members(MemberId),
	status varchar(50),
	reservation_date Date,
	expiry_date Date

)
create table Borrowing(
	borrowing_id int IDENTITY(1,1) NOT NULL PRIMARY KEY,
	BookId int NOT NULL,
	MemberId int  NOT NULL,
	branch_id int NOT NULL,
	FOREIGN KEY (BookId) REFERENCES Book(BookId),
	FOREIGN KEY (MemberId) REFERENCES Members(MemberId),
	FOREIGN KEY (branch_id) REFERENCES branch(branch_id),
	return_date Date,
	borrow_date Date,
	due_date Date,
	status varchar(50)

)
create table Fine(
	fine_id int IDENTITY(1,1) NOT NULL PRIMARY KEY,
	borrowing_id int Not Null,
	FOREIGN KEY (borrowing_id) REFERENCES Borrowing(borrowing_id),
	payment_date Date,
	paid_amount float,
	fine_amount float,
	status varchar(50)
)
ALTER TABLE Reservation
ADD CONSTRAINT CK_Reservation_Status
CHECK (status IN ('Active', 'Fulfilled', 'Expired'));

ALTER TABLE Fine
ADD CONSTRAINT CK_Fine_Status
CHECK (status IN ('Pending', 'Paid', 'Waived'));
ALTER TABLE Borrowing
ADD CONSTRAINT CK_Borrowing_Status
CHECK (status IN ('Borrowed', 'Returned', 'Overdue'));
ALTER TABLE Book
ADD CONSTRAINT CK_Book_Condition
CHECK (book_condition IN ('New', 'Good', 'Fair','Damaged'));