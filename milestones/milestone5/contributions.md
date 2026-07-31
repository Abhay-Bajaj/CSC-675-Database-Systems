# Milestone 5 Contributions

## Project Architecture

Milestone 5 adds a command-line interface on top of the Milestone 4 backend.

The required application flow is:

CLI → Services → Models/ORM → Database

The CLI does not contain raw SQL, connect directly to MySQL, or call ORM methods directly. Each CLI command uses the appropriate service-layer operation.

---

## Aniket Soni — Team Lead

### Assigned Domain

Users, accounts, and sessions.

### Completed CLI Files

- `app/cli/user_commands.py`
- `app/cli/account_commands.py`
- `app/cli/session_commands.py`

### Completed User CLI Workflows

- Register a user.
- List registered users.
- Find a user by ID.
- Find a user by username.
- Update a user's first and last name.
- Delete a user.

### Completed Account CLI Workflows

- Create a user account.
- Retrieve an account by ID.
- List accounts belonging to a registered user.
- Delete an account.

### Completed Session CLI Workflows

- Create a session.
- Retrieve a session using its composite primary key.
- List sessions belonging to a user account.
- Log out a session.
- List active sessions.
- List expired sessions.
- Expire old sessions.
- Delete a session.

### Supporting Backend Work

- Added the `RegisteredUser` model.
- Added the `AccountType` model.
- Added the `UserAccount` model.
- Added the `UserSession` model.
- Integrated `user_service.py`.
- Integrated `account_service.py`.
- Implemented `session_service.py`.
- Updated the shared `Base` ORM to use exact table names through `__table_name__`.
- Added support for single and composite primary keys.
- Added correct composite-key CRUD behavior for `UserSessions`.
- Added parameterized SQL construction and identifier validation.
- Preserved transaction commit, rollback, cursor cleanup, and connection cleanup.
- Updated `app/cli/main.py` to open the user, account, session, media, and catalogue menus.
- Updated `run.py` so the CLI starts with `python3 run.py`.

### Verification Completed

- Verified Python compilation for the assigned ORM, service, model, and CLI files.
- Verified model imports.
- Verified service imports.
- Verified CLI-module imports.
- Verified exact database table-name detection.
- Verified single and composite primary-key metadata.
- Verified composite-key schema generation for `UserSessions`.
- Verified that the CLI starts, handles invalid menu input, and exits successfully.

### Testing Limitation

Automated behavioral tests for duplicate usernames, one-account-per-user enforcement, user/account relationships, session expiration, and full CRUD behavior were assigned but were not completed in this contribution.

### Team Lead Responsibilities

- Coordinated the Milestone 4 and Milestone 5 work split.
- Managed Git branches, commits, pushes, pull requests, and merge verification.
- Reviewed the final Milestone 5 folder structure.
- Verified imports and application startup.
- Prepared and corrected the Milestone 5 contributions file.
- Helped integrate the shared ORM with models, services, and CLI modules.

---

## Kashif — Media Catalogue

### Confirmed Milestone 5 Files Present

- `app/cli/media_commands.py`
- `app/cli/catalogue_commands.py`
- `app/services/media_service.py`
- `app/services/catalogue_service.py`

The exact completed contribution details for this domain should be confirmed and maintained by Kashif.

---

## Abhay — Payments and Media Access

### Assigned Milestone 5 Files

- `payment_commands.py`
- `access_commands.py`

### Assigned Workflows

- Add and list payment methods.
- Change the default payment method.
- Record payment transactions.
- Display payment history.
- Record and list media-access events.

These items are listed as team assignments. Their completion should be confirmed by Abhay before they are described as completed contributions.

---

## Jared — Checkouts, Reviews, and Notifications

### Assigned Milestone 5 Files

- `checkout_commands.py`
- `review_commands.py`
- `notification_commands.py`

### Assigned Workflows

- Check out and return media.
- List active and overdue checkouts.
- Create and list notifications.
- Add, retrieve, update, and delete reviews.

These items are listed as team assignments. Their completion should be confirmed by Jared before they are described as completed contributions.

---

## Shared Team Responsibilities

All team members are responsible for:

- Maintaining the architecture `CLI → Services → Models/ORM → Database`.
- Keeping raw SQL out of models, services, and CLI files.
- Testing and understanding their assigned code.
- Reviewing shared ORM and relationship behavior.
- Reviewing imports, requirements, README content, and application startup.
- Merging completed and tested work into the default branch.

Only code merged into the default branch is included in the final submission.
