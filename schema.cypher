// Library Management System — uniqueness constraints
// Run this file once in Neo4j Aura. IF NOT EXISTS makes it safe to rerun.

CREATE CONSTRAINT author_id_unique IF NOT EXISTS
FOR (a:Author) REQUIRE a.author_id IS UNIQUE;

CREATE CONSTRAINT book_id_unique IF NOT EXISTS
FOR (b:Book) REQUIRE b.book_id IS UNIQUE;

CREATE CONSTRAINT category_id_unique IF NOT EXISTS
FOR (c:Category) REQUIRE c.category_id IS UNIQUE;

CREATE CONSTRAINT copy_id_unique IF NOT EXISTS
FOR (bc:BookCopy) REQUIRE bc.copy_id IS UNIQUE;

CREATE CONSTRAINT member_id_unique IF NOT EXISTS
FOR (m:Member) REQUIRE m.member_id IS UNIQUE;

CREATE CONSTRAINT librarian_id_unique IF NOT EXISTS
FOR (l:Librarian) REQUIRE l.librarian_id IS UNIQUE;

CREATE CONSTRAINT issue_id_unique IF NOT EXISTS
FOR (i:IssueTransaction) REQUIRE i.issue_id IS UNIQUE;

CREATE CONSTRAINT fine_id_unique IF NOT EXISTS
FOR (f:Fine) REQUIRE f.fine_id IS UNIQUE;
