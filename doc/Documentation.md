# Documentation
- The **Digital Library** database keeps track of the Library's **Author, Books, Category, Comments**
## Entities
- The **Author Table** is consisting of **ID (PK), Name**
- The **Books Table** is consisting of **ID (PK), Title, Description, Cover, File, Author ID, Category ID**
- The **Category Table** is consisting of **ID (PK), Name**
- The **Borrow Table** which contains **Borrow ID (PK), Book ID (FK), User ID (FK), Borrow Date, Return Date**
- The **User Table** which contains **ID (PK), Username (First Name, Last Name), Password, Email (Unique)**
- The **Comments Table** is consisting of **ID (PK), Username, Comment Text, Creation Time, Book ID (FK)**

## Relationships
- **Authors May have Books, Books Must have Author**
- **Category May have Books, Books Must have a Category**
- **Books May have Comments, Comments Must be in Books**
- **Books Is Borrowed By User**
- **Users Can Borrow a Book**