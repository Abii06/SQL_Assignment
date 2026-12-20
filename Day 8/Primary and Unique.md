# RetailDB -- Primary Key, UNIQUE Constraint, and Over-Indexing

## Primary Key Behaviour

A **Primary Key** is a column, or combination of columns, that uniquely
identifies every row in a table.

-   Each row must have a unique Primary Key value.
-   A Primary Key cannot contain NULL values.
-   A table can have only one Primary Key constraint.
-   SQL Server enforces the Primary Key using a unique index.
-   By default, SQL Server creates a clustered index for a Primary Key
    when the table does not already have a clustered index. A Primary
    Key can also be nonclustered.

If an attempt is made to insert a row with a Primary Key value that
already exists, SQL Server rejects the row with a Primary Key constraint
violation.

## UNIQUE Constraint Behaviour

A **UNIQUE constraint** ensures that values in a column, or combination
of columns, are not duplicated.

-   A table can have multiple UNIQUE constraints.
-   SQL Server enforces a UNIQUE constraint using a unique index.
-   A UNIQUE constraint can be backed by a clustered or nonclustered
    index.
-   For a single-column UNIQUE constraint in SQL Server, one NULL value
    is allowed; a second NULL value is rejected.

If an attempt is made to insert a duplicate value, SQL Server rejects
the row with a UNIQUE constraint violation.

## Differences Between Primary Key and UNIQUE Constraint
```
  -----------------------------------------------------------------------
  Primary Key                         UNIQUE constraint
  ----------------------------------- -----------------------------------
  Identifies each row in a table      Ensures values are not duplicated

  Only one is allowed per table       Multiple are allowed per table

  Does not allow NULL values          A single-column constraint allows
                                      one NULL in SQL Server

  Enforced using a unique index       Enforced using a unique index

  Can be clustered or nonclustered    Can be clustered or nonclustered
  -----------------------------------------------------------------------
```

## Over-Indexing

**Over-indexing** means creating more indexes than are useful for the
table's actual queries and workload.

Indexes can make data retrieval faster, but every additional index uses
storage and needs maintenance when the underlying data changes.  SQL Server's query optimizer chooses whether to use an index based on factors such as
the query, available indexes, statistics, and estimated cost.

## How Too Many Indexes Affect INSERT, UPDATE, and DELETE

-   **INSERT:** SQL Server must add the new row's index entries to every
    relevant index. More indexes mean more maintenance work for each
    inserted row.
-   **UPDATE:** When an indexed key or included-column value changes,
    SQL Server must update the corresponding index entries. Updating a
    column that appears in several indexes can require maintenance of
    several indexes.
-   **DELETE:** SQL Server must remove the deleted row's entries from
    the relevant indexes. More indexes mean more index entries to
    maintain.

Therefore, too many indexes can increase write-operation overhead and
storage use, even if some read queries become faster.

