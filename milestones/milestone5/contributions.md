# Milestone 5 Contributions

## Project Architecture

Milestone 5 adds a command-line interface on top of the Milestone 4 backend.

The required application flow is:

CLI → Services → Models/ORM → Database

The CLI does not contain raw SQL, connect directly to the database, or call ORM methods directly. Each CLI command calls the appropriate service-layer function.

---

## Aniket Soni — Team Lead  
### Users, Accounts, and Sessions

#### CLI Files
- `user_commands.py`
- `account_commands.py`
- `session_commands.py`

#### CLI Workflows
- Register a new user.
- Find a registered user by ID or username.
- Update registered-user information.
- Delete a registered user.
- Create a user account.
- Retrieve a user account.
- Retrieve account-type information.
- Change an account type.
- Create a user session.
- Retrieve and list sessions.
- Log out a session.
- List active sessions.
- List expired sessions.
- Run session-expiration operations.

#### Supporting Backend Integration
- Integrated the `RegisteredUser`, `AccountType`, `UserAccount`, and `UserSession` models.
- Integrated `user_service.py`, `account_service.py`, and `session_service.py`.
- Updated the shared `Base` ORM to support exact table names and composite primary keys.
- Added composite-key support for `UserSessions`.
- Verified model and service imports and compilation.

#### Team Lead Responsibilities
- Coordinated the Milestone 5 work split.
- Reviewed the final folder structure.
- Managed Git integration and branch updates.
- Reviewed imports and shared ORM compatibility.
- Prepared the contributions file.
- Assisted with merge review and final application verification.

---

## Abhay  
### Payments and Media Access

#### CLI Files
- `payment_commands.py`
- `access_commands.py`

#### CLI Workflows
- Add a payment method.
- List payment methods.
- Change the default payment method.
- Record a payment transaction.
- Display payment history.
- Record media-access events.
- Display media-access history.

#### Supporting Services
- `payment_service.py`
- `access_service.py`

---

## Kashif  
### Media Catalogue

#### CLI Files
- `media_commands.py`
- `catalogue_commands.py`

#### CLI Workflows
- Upload media.
- Retrieve media.
- Search or list media.
- Update media information.
- Delete media safely.
- List media types.
- List catalogue classes.
- List decimal classifications.
- Assign media classifications.

#### Supporting Services
- `media_service.py`
- `catalogue_service.py`

---

## Jared  
### Checkouts, Reviews, and Notifications

#### CLI Files
- `checkout_commands.py`
- `review_commands.py`
- `notification_commands.py`

#### CLI Workflows
- Check out media.
- Return checked-out media.
- List active checkouts.
- List overdue checkouts.
- Create overdue notifications.
- List notifications.
- Add reviews.
- Retrieve reviews.
- Update reviews.
- Delete reviews.

#### Supporting Services
- `checkout_service.py`
- `review_service.py`
- `notification_service.py`

---

## Shared Milestone 5 Work

All team members are responsible for:

- Reviewing CLI-to-service integration.
- Confirming that CLI files contain no raw SQL.
- Confirming that CLI files do not connect directly to MySQL.
- Reviewing `base.py`, `relations.py`, imports, and requirements.
- Testing their assigned CLI commands.
- Understanding and explaining their own code.
- Reviewing the README and final folder structure.
- Merging completed and tested work into the default branch.

Only code merged into the default branch is part of the final graded submission.
