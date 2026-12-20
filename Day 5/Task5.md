# Task 5 – Database Denormalization
Understand when denormalization is useful in a database, why it is performed, and the trade-offs involved.

## What is Denormalization?

Denormalization is the process of intentionally adding redundant data to a normalized database to improve data retrieval and reporting performance.

In a normalized database, information is separated into multiple related tables to reduce duplication. Denormalization combines or duplicates selected information when faster read operations are important.

## When to use Denormalization?

| Situation | Example in Hospital Database | Why Denormalize? |
|---|---|---|
| Frequent reporting | Store DepartmentName along with visit reporting data | Reduces the need for repeated joins |
| Read-heavy applications | Frequently display patient visit summaries | Makes retrieving information faster |
| Dashboard requirements | Maintain a summary of visits by department | Reduces repeated calculations |
| Complex queries | Frequently retrieve patient, doctor, and department details together | Simplifies commonly used queries |

## Advantages of Denormalization

- **Faster data retrieval:** Reduces the number of joins required.
- **Improved reporting:** Makes frequently accessed reports easier to generate.
- **Simpler queries:** Frequently requested information can be retrieved with fewer query operations.
- **Better read performance:** Can improve performance in applications with many read operations.

## Disadvantages of Denormalization

- **Data duplication:** The same information may be stored in multiple places.
- **Update anomalies:** Updating duplicated information in only one place can cause inconsistent data.
- **Increased storage:** Duplicate data requires additional storage space.
- **Maintenance complexity:** Additional logic may be required to keep duplicated data synchronized.

## Normalization vs Denormalization

| Normalization | Denormalization |
|---|---|
| Reduces data duplication | Introduces controlled data duplication |
| Maintains data consistency | Requires extra care to maintain consistency |
| Uses separate related tables | May combine or duplicate selected data |
| Suitable for transaction processing | Useful for reporting and read-heavy workloads |
