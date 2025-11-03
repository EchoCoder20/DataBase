select * from Book where publication_year > 2020;

select * from Members;
select * from Members where DATEDIFF(DAY,GETDATE(),Expiry_Date)=30;

select * from Borrowing where return_date IS NULL AND due_date < GETDATE();

select * from Book join Borrowing On Book.BookId != Borrowing.BookId ;

SELECT m.MemberId, m.Name, SUM(f.fine_amount) AS Total_Pending_Fines
FROM Members m
JOIN Borrowing b ON m.MemberId = b.MemberId
JOIN Fine f ON b.borrowing_id = f.borrowing_id
WHERE f.status = 'Pending'
GROUP BY m.MemberId, m.Name
HAVING SUM(f.fine_amount) > 10;

SELECT b.BookId, b.Title, c.category_name
FROM Book b
JOIN BookCategory bc ON b.BookId = bc.BookId
JOIN Categories c ON bc.category_id = c.category_id
WHERE c.category_name = 'Fiction';

SELECT BookId, Title, available_copies
FROM Book
WHERE available_copies < 2;

SELECT author_id, name, nationality
FROM Author
WHERE nationality IN ('USA', 'UK');

SELECT b.BookId, b.Title, p.Name AS Publisher
FROM Book b
JOIN Publisher p ON b.publisher_id = p.publisher_id
WHERE p.Name = 'Penguin Random House';


SELECT *
FROM Borrowing
WHERE borrow_date BETWEEN DATEADD(MONTH, -1, CAST(GETDATE() AS DATE))
                     AND CAST(GETDATE() AS DATE);

SELECT b.BookId, b.Title AS Book_Title, m.MemberId, m.Name AS Member_Name, br.status AS Borrowing_Status
FROM Borrowing br
INNER JOIN Book b ON br.BookId = b.BookId
INNER JOIN Members m ON br.MemberId = m.MemberId;

SELECT b.BookId, b.Title AS Book_Title, STRING_AGG(a.name, ', ') AS Authors
FROM Book b
INNER JOIN BookAuthor ba ON b.BookId = ba.BookId
INNER JOIN Author a ON ba.author_id = a.author_id
GROUP BY b.BookId, b.Title;

SELECT br.borrowing_id, b.Title AS Book_Title, m.Name AS Member_Name,
       brw.branch_name, brw.address, brw.phone AS Branch_Phone, br.status, br.borrow_date, br.due_date
FROM Borrowing br
INNER JOIN Book b ON br.BookId = b.BookId
INNER JOIN Members m ON br.MemberId = m.MemberId
INNER JOIN branch brw ON br.branch_id = brw.branch_id
WHERE br.status = 'Borrowed';


SELECT b.BookId, b.Title AS Book_Title,
       br.borrowing_id,
       br.status AS Borrowing_Status,
       br.MemberId
FROM Book b
LEFT JOIN Borrowing br ON b.BookId = br.BookId AND br.status = 'Borrowed';

SELECT m.MemberId, m.Name AS Member_Name,
       br.borrowing_id,
       b.Title AS Book_Title,
       br.borrow_date, br.due_date,
       br.status AS Borrowing_Status
FROM Members m
LEFT JOIN Borrowing br ON m.MemberId = br.MemberId AND br.status = 'Borrowed'
LEFT JOIN Book b ON br.BookId = b.BookId;

SELECT c.category_id, c.category_name, COUNT(bc.BookId) AS Number_of_Books
FROM Categories c
LEFT JOIN BookCategory bc ON c.category_id = bc.category_id
GROUP BY c.category_id, c.category_name
ORDER BY c.category_name;

SELECT m.MemberId, m.Name AS Member_Name, COUNT(b.borrowing_id) AS Total_Borrowings
FROM Members m
LEFT JOIN Borrowing b ON m.MemberId = b.MemberId
GROUP BY m.MemberId, m.Name;

SELECT c.category_id, c.category_name, COUNT(bc.BookId) AS Number_of_Books
FROM Categories c
LEFT JOIN BookCategory bc ON c.category_id = bc.category_id
GROUP BY c.category_id, c.category_name;

SELECT brw.branch_id, brw.branch_name, COUNT(b.borrowing_id) AS Overdue_Books
FROM branch brw
LEFT JOIN Borrowing b ON brw.branch_id = b.branch_id AND b.status = 'Overdue'
GROUP BY brw.branch_id, brw.branch_name;

SELECT FORMAT(payment_date, 'yyyy-MM') AS Month, SUM(paid_amount) AS Total_Fines_Collected
FROM Fine
WHERE status = 'Paid'
GROUP BY FORMAT(payment_date, 'yyyy-MM')
ORDER BY Month;

SELECT m.MemberId, m.Name AS Member_Name, SUM(f.fine_amount) AS Total_Pending_Fines
FROM Members m
LEFT JOIN Borrowing b ON m.MemberId = b.MemberId
LEFT JOIN Fine f ON b.borrowing_id = f.borrowing_id AND f.status = 'Pending'
GROUP BY m.MemberId, m.Name;

SELECT p.publisher_id, p.Name AS Publisher, SUM(b.available_copies) AS Total_Available_Copies
FROM Publisher p
LEFT JOIN Book b ON p.publisher_id = b.publisher_id
GROUP BY p.publisher_id, p.Name;

SELECT AVG(DATEDIFF(DAY, borrow_date, return_date)) AS Avg_Borrow_Days
FROM Borrowing
WHERE return_date IS NOT NULL;

SELECT m.MemberId, m.Name AS Member_Name, AVG(f.fine_amount) AS Avg_Fine
FROM Members m
LEFT JOIN Borrowing b ON m.MemberId = b.MemberId
LEFT JOIN Fine f ON b.borrowing_id = f.borrowing_id
GROUP BY m.MemberId, m.Name;

SELECT brw.branch_id, brw.branch_name, AVG(BookCount) AS Avg_Books_Borrowed
FROM (
    SELECT branch_id, COUNT(borrowing_id) AS BookCount
    FROM Borrowing
    GROUP BY branch_id, borrowing_id
) AS Sub
JOIN branch brw ON Sub.branch_id = brw.branch_id
GROUP BY brw.branch_id, brw.branch_name;

-- Oldest publication
SELECT TOP 1 Title, publication_year
FROM Book
ORDER BY publication_year ASC;

-- Newest publication
SELECT TOP 1 Title, publication_year
FROM Book
ORDER BY publication_year DESC;


-- Member with maximum borrowings
SELECT TOP 1 m.MemberId, m.Name, COUNT(b.borrowing_id) AS Total_Borrowings
FROM Members m
JOIN Borrowing b ON m.MemberId = b.MemberId
GROUP BY m.MemberId, m.Name
ORDER BY Total_Borrowings DESC;

-- Member with minimum borrowings
SELECT TOP 1 m.MemberId, m.Name, COUNT(b.borrowing_id) AS Total_Borrowings
FROM Members m
LEFT JOIN Borrowing b ON m.MemberId = b.MemberId
GROUP BY m.MemberId, m.Name
ORDER BY Total_Borrowings ASC;


SELECT MAX(fine_amount) AS Highest_Fine
FROM Fine;

SELECT c.category_name, COUNT(bc.BookId) AS Book_Count
FROM Categories c
JOIN BookCategory bc ON c.category_id = bc.category_id
GROUP BY c.category_name
HAVING COUNT(bc.BookId) > 5;

SELECT m.MemberId, m.Name, COUNT(b.borrowing_id) AS Borrowed_Last_Month
FROM Members m
JOIN Borrowing b ON m.MemberId = b.MemberId
WHERE b.borrow_date BETWEEN DATEADD(MONTH, -1, CAST(GETDATE() AS DATE)) AND CAST(GETDATE() AS DATE)
GROUP BY m.MemberId, m.Name
HAVING COUNT(b.borrowing_id) > 3;

SELECT a.author_id, a.name, COUNT(ba.BookId) AS Book_Count
FROM Author a
JOIN BookAuthor ba ON a.author_id = ba.author_id
GROUP BY a.author_id, a.name
HAVING COUNT(ba.BookId) > 2;

SELECT br.branch_id, br.branch_name, SUM(f.fine_amount) AS Total_Pending_Fines
FROM branch br
JOIN Borrowing b ON br.branch_id = b.branch_id
JOIN Fine f ON b.borrowing_id = f.borrowing_id
WHERE f.status = 'Pending'
GROUP BY br.branch_id, br.branch_name
HAVING SUM(f.fine_amount) > 100;

SELECT br.branch_id, br.branch_name,
       FORMAT(b.borrow_date, 'yyyy-MM') AS Month,
       COUNT(b.borrowing_id) AS Total_Borrowings
FROM branch br
JOIN Borrowing b ON br.branch_id = b.branch_id
GROUP BY br.branch_id, br.branch_name, FORMAT(b.borrow_date, 'yyyy-MM')
ORDER BY br.branch_id, Month;

SELECT m.MemberId, m.Name,
       YEAR(f.payment_date) AS Year,
       SUM(f.paid_amount) AS Total_Fines_Paid
FROM Members m
JOIN Borrowing b ON m.MemberId = b.MemberId
JOIN Fine f ON b.borrowing_id = f.borrowing_id
WHERE f.status = 'Paid'
GROUP BY m.MemberId, m.Name, YEAR(f.payment_date)
ORDER BY m.MemberId, Year;




