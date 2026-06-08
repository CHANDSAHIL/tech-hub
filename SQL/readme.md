SQL(Structured Query Language) is a query language to be worked upon tables.
It is very consistent, transaction-properties friendly, fixed-schema, indexing-friendly, not-horizontal-scaling friendly but vertical.
Normalization is used to efficiently store the data, to remove duplicacy and distribute a table a specific task.
A primary key is used to uniquely to define a row(an entity). Primary key could be a single column or a combination of column with which a unique key is made.
Indexing is always done for Primary key column.
Indexing reduces search time with trade-off space-complexity, increased CUD(Create, Update, Delete) action time and reduced R(Read) action time. Because we have to update the hash table also while CUD action. 
We can have a stored procedure.
We can have a transaction block to support Atomicty in ACID(either all or none).
Locking, mutex must be used to perform isolated tasks.
