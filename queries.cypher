// Library Management System — useful queries
// Run one query block at a time in Neo4j Aura.

// 1. View all nodes and their properties
MATCH (n)
RETURN labels(n) AS Entity, properties(n) AS Attributes
ORDER BY Entity;

// 2. Count nodes by label
MATCH (n)
UNWIND labels(n) AS label
RETURN label, count(*) AS total
ORDER BY label;

// 3. Count relationships by type
MATCH ()-[r]->()
RETURN type(r) AS Relationship, count(r) AS TotalRelationships
ORDER BY Relationship;

// 4. Display the complete graph
MATCH (n)
OPTIONAL MATCH (n)-[r]->(m)
RETURN n, r, m;

// 5. List all books with their authors and categories
MATCH (a:Author)-[:WRITES]->(b:Book)-[:BELONGS_TO]->(c:Category)
RETURN b.book_id AS BookID, b.title AS Title,
       a.author_name AS Author, c.category_name AS Category
ORDER BY Title;

// 6. Find all available book copies
MATCH (b:Book)-[:HAS]->(bc:BookCopy)
WHERE bc.avail_status = 'Available'
RETURN b.title AS Book, bc.copy_id AS CopyID,
       bc.shelf_location AS Shelf
ORDER BY b.title, bc.copy_id;

// 7. List members and their borrowing transactions
MATCH (m:Member)-[:BORROWS]->(i:IssueTransaction)
OPTIONAL MATCH (bc:BookCopy)<-[:APPEARS_IN]-(i)
OPTIONAL MATCH (b:Book)-[:HAS]->(bc)
RETURN m.member_id AS MemberID,
       m.first_name + ' ' + m.last_name AS Member,
       i.issue_id AS IssueID, b.title AS Book,
       i.issue_date AS IssueDate, i.due_date AS DueDate,
       i.return_date AS ReturnDate, i.issue_status AS Status
ORDER BY MemberID, IssueID;

// 8. Show transactions handled by each librarian
MATCH (l:Librarian)-[:ISSUES]->(i:IssueTransaction)
RETURN l.librarian_id AS LibrarianID,
       l.first_name + ' ' + l.last_name AS Librarian,
       i.issue_id AS IssueID, i.issue_status AS Status
ORDER BY LibrarianID, IssueID;

// 9. Show pending fines and calculate the fine amount
// Fine amount = overdue days * fine_rate.
// This query uses the recorded return date for returned books.
MATCH (i:IssueTransaction)-[:GENERATES]->(f:Fine)
WHERE f.payment_status = 'Pending'
  AND i.return_date IS NOT NULL
WITH i, f, duration.inDays(i.due_date, i.return_date).days AS overdueDays
RETURN i.issue_id AS IssueID, f.fine_id AS FineID,
       overdueDays, f.fine_rate AS FineRate,
       CASE
         WHEN overdueDays > 0 THEN overdueDays * f.fine_rate
         ELSE 0
       END AS FineAmount,
       f.payment_status AS PaymentStatus;

// 10. Find currently overdue issued transactions
MATCH (m:Member)-[:BORROWS]->(i:IssueTransaction)
WHERE i.issue_status = 'Issued' AND i.due_date < date()
RETURN m.first_name + ' ' + m.last_name AS Member,
       i.issue_id AS IssueID, i.due_date AS DueDate,
       duration.inDays(i.due_date, date()).days AS DaysOverdue
ORDER BY DaysOverdue DESC;

// 11. Return a book (example: issue 701, returned on 2026-12-21)
// Run only when you intend to mark this transaction as returned.
MATCH (i:IssueTransaction {issue_id: 701})-[:APPEARS_IN]-(bc:BookCopy)
SET i.return_date = date('2026-12-21'),
    i.issue_status = 'Returned',
    bc.avail_status = 'Available'
RETURN i, bc;

// 12. Mark a fine as paid (example: fine 801)
// Run only after the payment has actually been received.
MATCH (f:Fine {fine_id: 801})
SET f.payment_status = 'Paid'
RETURN f;

// 13. Verify the graph's node labels and relationship types
CALL db.labels();
CALL db.relationshipTypes();
