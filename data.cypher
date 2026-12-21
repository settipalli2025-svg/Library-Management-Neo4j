// Library Management System — sample node data
// MERGE uses each entity's ID so rerunning this file does not duplicate nodes.
// Existing original nodes are matched and left intact.

MERGE (a102:Author {author_id: 102})
SET a102.author_name = 'R K Narayan',
    a102.nationality = 'Indian';

MERGE (a103:Author {author_id: 103})
SET a103.author_name = 'Sudha Murty',
    a103.nationality = 'Indian';

MERGE (a104:Author {author_id: 104})
SET a104.author_name = 'J K Rowling',
    a104.nationality = 'British';


MERGE (b202:Book {book_id: 202})
SET b202.title = 'Malgudi Days',
    b202.ISBN = '9788185986173',
    b202.publication_year = 1943,
    b202.edition = 'First',
    b202.total_copies = 4;

MERGE (b203:Book {book_id: 203})
SET b203.title = 'Wise and Otherwise',
    b203.ISBN = '9780143333623',
    b203.publication_year = 2002,
    b203.edition = 'First',
    b203.total_copies = 3;

MERGE (b204:Book {book_id: 204})
SET b204.title = 'Harry Potter and the Philosopher''s Stone',
    b204.ISBN = '9780747532743',
    b204.publication_year = 1997,
    b204.edition = 'First',
    b204.total_copies = 5;


MERGE (c302:Category {category_id: 302})
SET c302.category_name = 'Biography';

MERGE (c303:Category {category_id: 303})
SET c303.category_name = 'Fantasy';


MERGE (bc402:BookCopy {copy_id: 402})
SET bc402.shelf_location = 'A2',
    bc402.avail_status = 'Issued';

MERGE (bc403:BookCopy {copy_id: 403})
SET bc403.shelf_location = 'A2',
    bc403.avail_status = 'Available';

MERGE (bc404:BookCopy {copy_id: 404})
SET bc404.shelf_location = 'A2',
    bc404.avail_status = 'Available';

MERGE (bc405:BookCopy {copy_id: 405})
SET bc405.shelf_location = 'A2',
    bc405.avail_status = 'Available';


MERGE (bc406:BookCopy {copy_id: 406})
SET bc406.shelf_location = 'B1',
    bc406.avail_status = 'Issued';

MERGE (bc407:BookCopy {copy_id: 407})
SET bc407.shelf_location = 'B1',
    bc407.avail_status = 'Available';

MERGE (bc408:BookCopy {copy_id: 408})
SET bc408.shelf_location = 'B1',
    bc408.avail_status = 'Available';


MERGE (bc409:BookCopy {copy_id: 409})
SET bc409.shelf_location = 'C1',
    bc409.avail_status = 'Issued';

MERGE (bc410:BookCopy {copy_id: 410})
SET bc410.shelf_location = 'C1',
    bc410.avail_status = 'Available';

MERGE (bc411:BookCopy {copy_id: 411})
SET bc411.shelf_location = 'C1',
    bc411.avail_status = 'Available';

MERGE (bc412:BookCopy {copy_id: 412})
SET bc412.shelf_location = 'C1',
    bc412.avail_status = 'Available';

MERGE (bc413:BookCopy {copy_id: 413})
SET bc413.shelf_location = 'C1',
    bc413.avail_status = 'Available';


MERGE (m502:Member {member_id: 502})
SET m502.first_name = 'Priya',
    m502.last_name = 'Reddy',
    m502.email = 'priya@gmail.com',
    m502.phone = ['9876543211'],
    m502.membership_status = 'Active',
    m502.member_type = 'Student',
    m502.department = 'AIML';

MERGE (m503:Member {member_id: 503})
SET m503.first_name = 'Arjun',
    m503.last_name = 'Sharma',
    m503.email = 'arjun@gmail.com',
    m503.phone = ['9876543212'],
    m503.membership_status = 'Active',
    m503.member_type = 'Faculty',
    m503.department = 'CSE';

MERGE (m504:Member {member_id: 504})
SET m504.first_name = 'Sneha',
    m504.last_name = 'Rao',
    m504.email = 'sneha@gmail.com',
    m504.phone = ['9876543213'],
    m504.membership_status = 'Active',
    m504.member_type = 'Student',
    m504.department = 'ECE';


MERGE (l602:Librarian {librarian_id: 602})
SET l602.first_name = 'Anjali',
    l602.last_name = 'Reddy',
    l602.email = 'anjali@gmail.com',
    l602.phone = '9876501235';

MERGE (l603:Librarian {librarian_id: 603})
SET l603.first_name = 'Kiran',
    l603.last_name = 'Kumar',
    l603.email = 'kiran@gmail.com',
    l603.phone = '9876501236';


MERGE (i702:IssueTransaction {issue_id: 702})
SET i702.issue_date = date('2026-12-21'),
    i702.due_date = date('2027-01-04'),
    i702.issue_status = 'Issued';

MERGE (i703:IssueTransaction {issue_id: 703})
SET i703.issue_date = date('2026-12-21'),
    i703.due_date = date('2027-01-04'),
    i703.issue_status = 'Issued';

MERGE (i704:IssueTransaction {issue_id: 704})
SET i704.issue_date = date('2026-12-21'),
    i704.due_date = date('2027-01-04'),
    i704.issue_status = 'Issued';


MERGE (f801:Fine {fine_id: 801})
ON CREATE SET f801.fine_rate = 5,
              f801.payment_status = 'Pending';
