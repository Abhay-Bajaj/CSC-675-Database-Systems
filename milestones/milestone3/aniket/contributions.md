# Contributions
**Digital Media Library System**

---

# Milestone 3 Contributions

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
- Created and documented three Milestone 3 business requirements.
- Implemented SQL logic using triggers, a view, and a stored procedure.
- Connected the logic to RegisteredUsers, UserAccounts, and UserSessions.
- Tested duplicate username prevention.
- Tested one-account-per-registered-user prevention.
- Tested expired session logic.
- Reviewed team member business requirements for consistency.
- Helped merge approved SQL into the final business_requirements.sql.
- Prepared final Milestone 3 files.

## Abhay Bajaj

**Business Requirements:**
- Ensure only one default payment method exists per user account.
- Prevent media access events from being created for non-existent media volumes.
- Automatically record payment transaction timestamps when a transaction is created.

**Responsibilities:**
- Created and documented three Milestone 3 business requirements.
- Implemented SQL logic for assigned requirements.
- Tested SQL implementation.
- Wrote justification for assigned requirements.

## Jared Fanning

**Business Requirements:**
- Prevent duplicate subscriptions to the same content provider channel.
- Prevent users from checking out unavailable media volumes.
- Automatically generate checkout notifications before the due date.

**Responsibilities:**
- Created and documented three Milestone 3 business requirements.
- Implemented SQL logic for assigned requirements.
- Tested SQL implementation.
- Wrote justification for assigned requirements.

## Kashif Zada

**Business Requirements:**
- Prevent duplicate media uploads with the same title by the same user.
- Require every uploaded media volume to have a valid media type and classification.
- Automatically assign uploaded media to the correct decimal classification.

**Responsibilities:**
- Created and documented three Milestone 3 business requirements.
- Implemented SQL logic for assigned requirements.
- Tested SQL implementation.
- Wrote justification for assigned requirements.

## Tracy Brown

**Business Requirements:**
- Prevent users from submitting multiple reviews for the same media volume.
- Prevent duplicate rankings for the same media volume by the same user.
- Automatically mark checkout notifications as sent after delivery.

**Responsibilities:**
- Created and documented three Milestone 3 business requirements.
- Implemented SQL logic for assigned requirements.
- Tested SQL implementation.
- Wrote justification for assigned requirements.
