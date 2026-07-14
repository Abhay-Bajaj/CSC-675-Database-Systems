### **Tracy Brown (Teammate)**

**Milestone #3** 
**Business Requirements**

Entities:

* RegisteredUser  
* UserAccount  
* AccountTypes  
* MediaVolumeSystemClasses  
* MediaVolumeSystemDecimals  

Business Requirements:

* Business Requirements #1 – Listing all password lengths from registered users that have password hashes greater than 40 characters.
* Business Requirements #2 – Prevent registered users from creating user accounts with multiple account types.
* Business Requirements #3 – Decimal sub-category decimal values and topics need to be unique within a media volume system catalog class.
* Business Requirements #4 – Password lengths from registered users have to be 40 characters in length as a function of a one-way hash method for producing 40 character password hashes.

Responsibilities:

* A stored procedure to list calculated password hashes.
* A trigger and stored procedure to validate whether overlapping registered users and account types exist.
* A trigger and stored procedure to validate whether overlapping decimal sub-categories exist for media volume catalog classes.
* A trigger and stored procedure to validate the length of a password hash.
