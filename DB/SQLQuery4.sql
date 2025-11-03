UPDATE Members
SET MemberShip_Type = 'Premium'

Select * from Borrowing

select * from Book;
Update Borrowing
SET status='Returned',return_date = CAST(GETDATE() AS DATE);

Update Book
SET Book.available_copies = Book.available_copies + 1
from Book
INNER JOIN Borrowing ON Book.BookId = Borrowing.BookId
where Borrowing.status='Returned' AND  Borrowing.return_date = CAST(GETDATE() AS DATE);

Update Fine
SET status='Paid',payment_date = CAST(GETDATE() AS DATE);

