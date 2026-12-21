// Library Management System — relationships
// Direction follows the project's current graph model.
// MERGE prevents duplicate relationships when this file is rerun.

MATCH (a:Author {author_id: 102}), (b:Book {book_id: 202})
MERGE (a)-[:WRITES]->(b);

MATCH (a:Author {author_id: 103}), (b:Book {book_id: 203})
MERGE (a)-[:WRITES]->(b);

MATCH (a:Author {author_id: 104}), (b:Book {book_id: 204})
MERGE (a)-[:WRITES]->(b);


MATCH (b:Book {book_id: 202}), (c:Category {category_id: 301})
MERGE (b)-[:BELONGS_TO]->(c);

MATCH (b:Book {book_id: 203}), (c:Category {category_id: 302})
MERGE (b)-[:BELONGS_TO]->(c);

MATCH (b:Book {book_id: 204}), (c:Category {category_id: 303})
MERGE (b)-[:BELONGS_TO]->(c);


MATCH (b:Book {book_id: 202}), (bc:BookCopy {copy_id: 402})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 202}), (bc:BookCopy {copy_id: 403})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 202}), (bc:BookCopy {copy_id: 404})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 202}), (bc:BookCopy {copy_id: 405})
MERGE (b)-[:HAS]->(bc);

MATCH (b:Book {book_id: 203}), (bc:BookCopy {copy_id: 406})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 203}), (bc:BookCopy {copy_id: 407})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 203}), (bc:BookCopy {copy_id: 408})
MERGE (b)-[:HAS]->(bc);

MATCH (b:Book {book_id: 204}), (bc:BookCopy {copy_id: 409})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 204}), (bc:BookCopy {copy_id: 410})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 204}), (bc:BookCopy {copy_id: 411})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 204}), (bc:BookCopy {copy_id: 412})
MERGE (b)-[:HAS]->(bc);
MATCH (b:Book {book_id: 204}), (bc:BookCopy {copy_id: 413})
MERGE (b)-[:HAS]->(bc);


MATCH (m:Member {member_id: 502}), (i:IssueTransaction {issue_id: 702})
MERGE (m)-[:BORROWS]->(i);

MATCH (m:Member {member_id: 503}), (i:IssueTransaction {issue_id: 703})
MERGE (m)-[:BORROWS]->(i);

MATCH (m:Member {member_id: 504}), (i:IssueTransaction {issue_id: 704})
MERGE (m)-[:BORROWS]->(i);


MATCH (bc:BookCopy {copy_id: 402}), (i:IssueTransaction {issue_id: 702})
MERGE (bc)-[:APPEARS_IN]->(i);

MATCH (bc:BookCopy {copy_id: 406}), (i:IssueTransaction {issue_id: 703})
MERGE (bc)-[:APPEARS_IN]->(i);

MATCH (bc:BookCopy {copy_id: 409}), (i:IssueTransaction {issue_id: 704})
MERGE (bc)-[:APPEARS_IN]->(i);


MATCH (l:Librarian {librarian_id: 601}), (i:IssueTransaction {issue_id: 702})
MERGE (l)-[:ISSUES]->(i);

MATCH (l:Librarian {librarian_id: 601}), (i:IssueTransaction {issue_id: 703})
MERGE (l)-[:ISSUES]->(i);

MATCH (l:Librarian {librarian_id: 601}), (i:IssueTransaction {issue_id: 704})
MERGE (l)-[:ISSUES]->(i);


// Existing fine relationship for returned transaction 701.
MATCH (i:IssueTransaction {issue_id: 701}), (f:Fine {fine_id: 801})
MERGE (i)-[:GENERATES]->(f);
