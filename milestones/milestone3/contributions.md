# Contributions
**Digital Media Library System**

---

# Milestone 2 Contributions

## Aniket Soni (Team Lead)

**Entities:**
- RegisteredUsers
- UserAccounts
- AccountTypes
- MediaType
- UserSessions

**Responsibilities:**
- Normalized RegisteredUsers, AccountTypes, UserAccounts, MediaType, and UserSessions.
- Identified candidate keys, functional dependencies, normal forms, and fixes.
- Added the unique rule for one RegisteredUser to one UserAccount.
- Implemented assigned tables in MySQL Workbench.
- Added sample data for assigned tables.
- Helped merge teammate SQL into the final schema.sql.
- Helped test inserts.sql order and foreign key relationships.
- Prepared final Milestone 2 files.

## Abhay Bajaj

**Entities:**
- UserAccountPayments
- AccountPaymentTransactions
- MediaVolumeSystemClasses
- MediaVolumeReviews
- MediaAccessEvents

**Responsibilities:**
- Normalized assigned entities.
- Implemented assigned tables in MySQL Workbench.
- Added foreign keys.
- Created sample inserts.
- Verified referential integrity.

## Jared Fanning

**Entities:**
- AccountType
- MediaVolumeCheckOuts
- MediaVolumeSystemDecimals
- UserSessions

**Responsibilities:**
- Normalized assigned entities.
- Implemented assigned tables in MySQL Workbench.
- Created sample inserts.
- Generated the final schema.sql after all tables were complete.

## Kashif Zada

**Entities:**
- MediaVolumes
- MediaVolumeSystemDecimals
- MediaVolumeCheckOutNotifications
- MediaType
- RegisteredUser

**Responsibilities:**
- Normalized assigned entities.
- Implemented MediaVolumes and related tables.
- Created sample inserts.
- Verified MediaVolumes foreign key relationships.

## Tracy Brown

**Entities:**
- Initial and post-normalized prototype entities

**Responsibilities:**
- Normalized database code.
- Produced an initial MySQL Workbench diagram for draft forward engineering.
- Helped produce schema.sql from forward engineering.
- Added inserts for testing and debugging database code.
- Designed initial database SQL for foreign key debugging.

---

# Milestone 3 Contributions

## Aniket Soni (Team Lead)

**Business Requirements:**
- Prevent duplicate usernames during registration.
- Restrict each registered user to exactly one user account.
- Automatically expire inactive user sessions.

**Responsibilities:**
- Created and documented three approved Milestone 3 business requirements.
- Implemented Requirement 1 using a stored procedure and trigger to prevent duplicate usernames.
- Implemented Requirement 2 using a stored procedure and trigger to restrict each registered user to one user account.
- Implemented Requirement 3 using a view and stored procedure to identify and expire old user sessions.
- Connected the implementation to RegisteredUsers, UserAccounts, and UserSessions.
- Tested duplicate username prevention.
- Tested one-account-per-registered-user prevention.
- Tested expired session logic.
- Prepared explanation and justification for m3.pdf.
- Reviewed teammate contributions and helped organize the final Milestone 3 submission.

## Abhay Bajaj

**Business Requirements:**
- Ensure only one default payment method exists per user account.
- Prevent media access events from being created for non-existent media volumes.
- Automatically record payment transaction timestamps when a transaction is created.
- Automatically record media upload transactions.

**Responsibilities:**
- Implemented Requirement 1: Ensure only one default payment method exists per user account.
- Implemented Requirement 2: Prevent media access events from being created for non-existent media volumes.
- Implemented Requirement 3: Automatically record payment transaction timestamps when a transaction is created.
- Implemented Requirement 4: Automatically record media upload transactions.
- Helped format the Milestone 3 document.
- Prepared explanations for assigned business requirements.

## Jared Fanning

**Business Requirements:**
- Prevent duplicate active checkouts of the same media volume.
- Automatically flag overdue checkouts and notify the user.
- Enforce valid reviews per user for media volumes.

**Responsibilities:**
- Created and documented three Milestone 3 business requirements.
- Implemented SQL logic for assigned requirements.
- Tested SQL implementation.
- Wrote justification for assigned requirements.

## Kashif Zada

**Business Requirements:**
- Prevent duplicate media uploads from the same user.
- Require a valid media type and decimal classification before saving a media volume.
- Automatically assign a default decimal classification during media upload.

**Responsibilities:**
- Implemented Requirement 9: Prevent duplicate media uploads from the same user.
- Implemented Requirement 10: Require a valid media type and decimal classification before saving a media volume.
- Implemented Requirement 11: Automatically assign a default decimal classification during media upload.
- Connected assigned requirements to MediaVolumes, MediaType, and MediaVolumeSystemDecimals.
- Prepared explanations for assigned business requirements.

## Tracy Brown

**Business Requirements:**
- List password lengths from registered users that have password hashes greater than 40 characters.
- Prevent registered users from creating user accounts with multiple account types.
- Require decimal sub-category values and topics to be unique within a media volume system catalog class.
- Require password hashes from registered users to be exactly 40 characters in length.

**Responsibilities:**
- Created and documented four Milestone 3 business requirements.
- Implemented SQL logic for assigned requirements.
- Tested SQL implementation.
- Wrote justification for assigned requirements.