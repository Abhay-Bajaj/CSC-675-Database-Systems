# Aniket Soni — Milestone 3 Phase 1 Business Requirements

## Requirement 1 — Prevent Duplicate Usernames

**Owner:** Aniket Soni

**Purpose:**  
This requirement stops two users from having the same username.

**Description:**  
The system must make sure every username is unique. A new registered user should not be added if their username is already being used.

**Rules:**  
- A username cannot be empty.
- A username cannot be used by more than one registered user.
- The database should reject a new user if the username already exists.

**Schema Reference:**  
- `RegisteredUsers(registered_user_id, username, password_hash, first_name, last_name)`

**Database Role:**  
The database should check the `RegisteredUsers` table before a new user is added. If the username already exists, the database should stop the insert.

**Enforcement Type:**  
Trigger or unique constraint.

**Challenges:**  
The application may forget to check if a username already exists. The database should still protect the data.

**Assumptions:**  
- All usernames are stored in the `RegisteredUsers` table.
- Each username should identify only one registered user.

**Planned Approach:**  
Create a database rule that checks the username before a new registered user is inserted. If the username is already in the table, the insert will be rejected.

**Counterexample:**  
A user named `jsmith` already exists. Another person tries to register with the username `jsmith`. The database should reject this.

---

## Requirement 2 — Restrict Each Registered User to One User Account

**Owner:** Aniket Soni

**Purpose:**  
This requirement stops one registered user from having more than one user account.

**Description:**  
Each registered user should be connected to only one user account. The same registered user should not appear in multiple user account records.

**Rules:**  
- A user account must belong to one registered user.
- One registered user can only have one user account.
- The database should reject a second user account for the same registered user.

**Schema Reference:**  
- `RegisteredUsers(registered_user_id)`
- `UserAccounts(user_account_id, record_timestamp, FK_USERACCOUNT_REGISTERED_USER_ID, FK_USERACCOUNTS_ACCOUNT_TYPE_ID)`

**Relationship:**  
- `RegisteredUsers.registered_user_id` → `UserAccounts.FK_USERACCOUNT_REGISTERED_USER_ID`

**Database Role:**  
The database should enforce the one-to-one relationship between `RegisteredUsers` and `UserAccounts`.

**Enforcement Type:**  
Trigger or unique constraint.

**Challenges:**  
A foreign key only checks that the registered user exists. It does not always stop the same registered user from being used in more than one account record. A database rule is needed to stop duplicate user accounts.

**Assumptions:**  
- Every user account must have a valid registered user.
- Each registered user should only have one user account.

**Planned Approach:**  
Create a database rule that checks if the registered user already has a user account before a new account is inserted. If the registered user already has an account, the insert will be rejected.

**Counterexample:**  
Registered user `1` already has user account `10`. The system tries to create another user account with `FK_USERACCOUNT_REGISTERED_USER_ID = 1`. The database should reject this.

---

## Requirement 3 — Automatically Expire Old User Sessions

**Owner:** Aniket Soni

**Purpose:**  
This requirement helps stop old login sessions from staying active forever.

**Description:**  
A user session should be treated as expired when the expiration time has already passed.

**Rules:**  
- Every user session has an expiration timestamp.
- If `expiration_timestamp` is before the current time, the session is expired.
- Expired sessions should not be treated as active.
- If a session is expired and does not have a logout time, the database should be able to update it.

**Schema Reference:**  
- `UserSessions(session_num, session_key, login_timestamp, logout_timestamp, expiration_timestamp, FK_USERSESSIONS_USER_ACCOUNT_ID)`
- `UserAccounts(user_account_id)`

**Relationship:**  
- `UserAccounts.user_account_id` → `UserSessions.FK_USERSESSIONS_USER_ACCOUNT_ID`

**Database Role:**  
The database should help identify which sessions are active and which sessions are expired.

**Enforcement Type:**  
View and stored procedure.

**Challenges:**  
Session status changes over time because it depends on the current time. A session that is active now may become expired later.

**Assumptions:**  
- A session is expired when `expiration_timestamp` is earlier than the current time.
- The database server time is the official time for checking session expiration.
- `logout_timestamp` can be updated when an expired session has not been logged out yet.

**Planned Approach:**  
Create a view that shows each session as either `Active` or `Expired`. Also create a stored procedure that updates old expired sessions by setting `logout_timestamp`.

**Counterexample:**  
A session expired yesterday, but it still has no `logout_timestamp`. The system should not treat this session as active.
