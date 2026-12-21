# Library Management System — Neo4j

A graph-database implementation of a Library Management System using **Neo4j Aura** and **Cypher**.

## Project structure

| File | Purpose |
|---|---|
| `schema.cypher` | Creates uniqueness constraints for the eight entity labels. |
| `data.cypher` | Creates or updates the sample nodes using stable IDs. |
| `relationships.cypher` | Connects authors, books, categories, copies, members, librarians, transactions and fines. |
| `queries.cypher` | Useful read, report and library-operation queries. |

## Data model

**Node labels:** `Author`, `Book`, `Category`, `BookCopy`, `Member`, `Librarian`, `IssueTransaction`, `Fine`.

**Relationship types:**

- `(:Author)-[:WRITES]->(:Book)`
- `(:Book)-[:BELONGS_TO]->(:Category)`
- `(:Book)-[:HAS]->(:BookCopy)`
- `(:Member)-[:BORROWS]->(:IssueTransaction)`
- `(:Librarian)-[:ISSUES]->(:IssueTransaction)`
- `(:BookCopy)-[:APPEARS_IN]->(:IssueTransaction)`
- `(:IssueTransaction)-[:GENERATES]->(:Fine)`

## Run in Neo4j Aura

1. Open your Neo4j Aura instance and launch **Query**.
2. Open each `.cypher` file in a text editor.
3. Copy and run `schema.cypher` first.
4. Run `data.cypher`, then `relationships.cypher`.
5. Run individual queries from `queries.cypher` when needed.

Run the files in the order above. The data and relationship scripts use `MERGE` so rerunning them should not create duplicate records with the same IDs.

## Notes about the sample data

The scripts include the records and IDs used in the project work. Some original records were already present in the database; their existing properties are not overwritten by `data.cypher`. The additional sample records are included so the project can be reproduced in a fresh database.

`Fine.amount` is treated as a derived value and is calculated from overdue days and `fine_rate`; it is not stored as a fixed property in this sample design.

## GitHub upload

Create a repository, choose **Add file → Upload files**, select these five files, and commit them to the repository. Keep the `.cypher` extension when saving the query files.
