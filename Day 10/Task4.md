# Task 4 – Hospital Bed Capacity Control

## 1. Constraints

Constraints are preferred when the validation rule is simple and depends on values within the same row. They automatically maintain data integrity.

Example:

```sql
CHECK(Capacity>0)
```

This constraint ensures that ward capacity is always positive. However, a normal SQL Server CHECK constraint cannot directly count admission records from another table to determine bed availability.

## 2. Stored Procedures

Stored procedures are preferred when a business operation involves multiple steps, such as checking bed availability, validating patient details, inserting admissions and managing transactions.

They provide reusable business logic and meaningful error messages. However, direct INSERT operations can bypass the procedure unless table access permissions are restricted. Concurrent admissions also require appropriate transaction handling and locking.

## 3. Triggers

Triggers execute automatically when a specified database operation occurs.

- The INSTEAD OF INSERT trigger checks existing occupancy and incoming admissions before inserting records. If capacity is exceeded, it raises an error and rejects the entire INSERT statement.
- The AFTER trigger records successful admission inserts, updates and deletes in the AdmissionAudit table.

## 4. Comparison

| Feature | Constraint | Stored Procedure | Trigger |
|---|---|---|---|
| Execution | Automatic | Explicit | Automatic |
| Simple validation | Preferred | Supported | Supported |
| Cross-table validation | Limited | Supported | Supported |
| Complex business workflow | Limited | Preferred | Supported |
| Audit history | Not suitable | Possible | Suitable |
| Direct INSERT enforcement | Yes, for supported rules | Only with restricted access | Yes |

## 5. Justification

The INSTEAD OF INSERT trigger is suitable for hospital bed capacity control because the rule depends on the capacity stored in the Wards table and the number of records in the Admissions table. It automatically validates admissions regardless of which application performs the INSERT operation.

The AFTER trigger is suitable for maintaining admission history because it automatically captures old and new values whenever admission records are inserted, updated or deleted.

A constraint is better for simple rules such as ensuring positive ward capacity. A stored procedure is better when the hospital requires a controlled, multi-step admission workflow with restricted direct table access.

