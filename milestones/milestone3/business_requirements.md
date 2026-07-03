**Milestone #3** 
**Business Requirements**
--> [X] Business Requirements due July 7th
--> [ ] Implementation due July 14th

--> **Tracy S Brown**
--> **CSC 675 Database Systems**

-----------------------------------------------------------------------------------------------------

**Business Requirements #1** – Listing all password lengths from registered users that have password hashes greater than 40 characters.

**Owner:** Tracy Steven Brown (CSC 675 Database Systems)

**Purpose:** 
The purpose of this business requirement is to find password hashes that do not conform to the SHA one-way encryption resulting in a 40 character hashed password phrase. 

**Description:**
Retrieve all registered users from the database where the password hash is greater than 40 characters. 

**Rules:**
- search and list all registered users.
- Search much find all records in the registered users table.
- Password hash length must be greater than 40 characters.
- Calculate the password hash length as, ‘password length’.

**Schema Reference:**
- `RegisteredUsers(registered_user_id, password_hash)`

**Database Role:**
The database must show the length of the password hash when listing all password lengths from registered users that have a password hash greater than 40 characters.

**Enforcement Type:**
Select with Where clause and built-in Length function. Database enforcement includes column restrains for null values.

**Challenges:**
Detecting password hashes that are greater than 40 characters is non-trivial because built-in functions for length are needed to calculate character lengths.

**Assumptions:**
- Password hashes are greater than 40 characters when a hashing method or function is used that creates hashed strings greater than 40 characters.

**Planned Approach:**
- A stored procedure will list calculated password hashes.

**Counterexample:**
- a query of password hash lengths that are within or below character lengths of 40. For example, a password has of 25 characters as being below the 40. 


SQL Notes:

SELECT 
	registered_user_id		AS 'Id', 
	LENGTH(password_hash)	AS 'Password Length'
FROM RegisteredUser
WHERE LENGTH(password_hash) > ‘40’;

-----------------------------------------------------------------------------------------------------

**Business Requirements #2** – Prevent registered users from creating user accounts with multiple account types.

**Owner:** Tracy Steven Brown (CSC 675 Database Systems)

**Purpose:** 
The purpose of this business requirement is to prevent a registered user from creating multiple user accounts with different accounts types. 

**Description:**
To prevent a registered user from trying and inputting multiple user accounts to set different user account types.

**Rules:**
- A registered user cannot have more than one user account using the same registered user account identifier.
- Deleted registered users should delete the associated user account.
- User accounts must have a valid registered user account identifier.
- Deleted user accounts should not delete the associated registered user.

**Schema Reference:**
- `RegisteredUsers(registered_user_id)`
- `UserAccount(user_account_id, FK_USERACCOUNT_REGISTERED_USER_ID, FK_USERACCOUNTS_ACCOUNT_TYPE_ID)`
- `AccountTypes(account_type_id, permission_description)`

- Relationship:
(1)	`RegisteredUsers.registered_user_id` → `UserAccount. FK_USERACCOUNT_REGISTERED_USER_ID`
(2)	`UserAccount.FK_USERACCOUNTS_ACCOUNT_TYPE_ID` →  `AccountTypes. account_type_id`


**Database Role:**
The database must validate that overlapping account types do not exist before a new registered user is inserted or updated.

**Enforcement Type:**
Trigger and Stored Procedure

**Challenges:**
Detecting overlapping account types on the same registered user is non-trivial without database enforcement types preventing non unique registered user identifiers.

**Assumptions:**
- Registered users are stored as unique within user accounts.
- Only one account type can be stored as an association with a registered user.

**Planned Approach:**
- A stored procedure will validate whether overlapping registered users and account types exist for the requested registered user. A trigger will call this validation before inserts or updates occur.

**Counterexample:**
- Jsmith registered user has an account with a user account of type “administrator” and the registered user attempts to create a new user account with the same registered user identifier with a new account type of type “media volume maintainer”.

-----------------------------------------------------------------------------------------------------

**Business Requirements #3** – Decimal sub-category decimal values and topics need to be unique within a media volume system catalog class.

**Owner:** Tracy Steven Brown (CSC 675 Database Systems)

**Purpose:** 
The purpose of this business requirement is to prevent a decimal sub-category value from being duplicated within a media volume system catalog class.

**Description:**
The system must guarantee that a decimal sub-category is not duplicated within a media volume system catalog class.

**Rules:**
- A media volume system catalog class cannot have overlapping sub-category decimal categories.
- Deleted sub-cateogry decimal values should not block future sub-categories using the same decimal category.
- Decimal values should have a topic and subject description.
- Topics and subject descriptions should be unique to a sub-category decimal value.

**Schema Reference:**
-`MediaVolumeSystemClasses(class_id, class_number, class_name)`
-`MediaVolumeSystemDecimals(decimal_id, decimal_value, topic, subject_description, FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID)`

- relationship:
(1)  `MediaVolumeSystemDecimals. FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID` →  `MediaVolumeSystemClasses. class_id`

**Database Role:**
The database must validate that overlapping decimal sub-categories do not exist before a new decimal sub-category is inserted or updated.

**Enforcement Type:**
Trigger and Stored Procedure

**Challenges:**
Detecting overlapping decimal sub-categories on the same media volume system category class user is non-trivial because sub-categories may partially overlap in different ways. Updates and inserts must be validated.

**Assumptions:**
- Decimal sub-categories are stored as unique decimal sub-categories of a media volume system catalog class.
- Only one decimal sub-category topic definition of a specific topic can be stored as an association with a media volume system catalog class.

**Planned Approach:**
- A stored procedure will validate whether overlapping decimal sub-categories exist for the requested media volume catalog class. A trigger will call this validation before inserts or updates occur.

**Counterexample:**
- The “Comedy” main media volume catalog class has a sub-category of “Western Romance Comedy” of decimal ‘234’. The decimal sub-category of “Western Spaghetti Comedy” with the same decimal ‘234’ is attempted as an insert to create a new sub-category with the same sub-category decimal value.

-----------------------------------------------------------------------------------------------------

**Business Requirements #4** – Password lengths from registered users have to be 40 characters in length as a function of a one-way hash method for producing 40 character password hashes.

**Owner:** Tracy Steven Brown (CSC 675 Database Systems)

**Purpose:** 
The purpose of this business requirement is to require password hashes to conform to the SHA one-way encryption resulting in a 40 character hashed password phrase. 

**Description:**
Verify and require that all registered users from the database have a password hash that is 40 characters in length. 

**Rules:**
- Password hash length must be 40 characters in length.

**Schema Reference:**
- `RegisteredUsers(registered_user_id, password_hash)`

**Database Role:**
The database must validate that the length of the password hash from registered users be 40 characters in length.

**Enforcement Type:**
Database enforcement includes a trigger and stored procedure.

**Challenges:**
Passwords are designed around a specific hashing function. The challenge is to enforce a length and type of one-way hahing method.

**Assumptions:**
- Password hashes are less than or greater than 40 characters when a hashing method is used that is not the designed hashing method or function.

**Planned Approach:**
- A stored procedure will validate the length of a password hash.

**Counterexample:**
- a password that is attempted to be stored in the database tht has a character hash length greater or less than 40 characters. 






-----------------------------------------------------------------------------------------------------
 Reference Notes
-----------------------------------------------------------------------------------------------------

This file must contain at least 15 business requirements that:

Each business requirement must include:

- **Owner**: The team member responsible for this requirement  
- **Purpose**: What problem does this requirement solve?  
- **Description**: What must the system guarantee, support, or prevent?  
- **Rules**: Describe all the rules that will be implemented to complete this requirement
- **Schema Reference**: Specific tables, attributes, or relationships involved  
- **Database Role**: What part of this requirement should be enforced by the database?  
- **Enforcement Type**: Triggers, procedures, functions, views, events, or not enforced in database  
- **Challenges**: Why is this requirement non-trivial?  
- **Assumptions**: Any constraints or assumptions being made  
- **Planned Approach**: High-level description of how it will be implemented (no SQL yet)  
- **Counterexample**: An example of data or behavior that would violate this requirement  
-----------------------------------------------------------------------------------------------------
