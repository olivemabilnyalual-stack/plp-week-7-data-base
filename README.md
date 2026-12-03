# Week 7 SQL Assignment: Database Design and Normalization

SQL solutions transforming unnormalized and partially dependent tables into **First Normal Form (1NF)** and **Second Normal Form (2NF)**.

## Repository Structure

```text
week-7-database-normalization/
├── README.md
├── .gitignore
└── answer.sql
```

## Solutions Included in `answer.sql`

- **Question 1: First Normal Form (1NF)** — Eliminates multi-valued cells in `ProductDetail` by creating `ProductDetail_1NF` with atomic product rows and a composite primary key `(OrderID, Product)`.
- **Question 2: Second Normal Form (2NF)** — Removes the partial dependency (`CustomerName` depending solely on `OrderID`) by splitting `OrderDetails` into `Orders` (`OrderID` PK) and `OrderItems` (`(OrderID, Product)` composite PK with `OrderID` FK).

## How to Run

1. Open MySQL Workbench or your preferred SQL client.
2. Select or create your target database (`USE <database_name>;`).
3. Run `answer.sql`.
