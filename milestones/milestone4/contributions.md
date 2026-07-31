# Milestone 4 Contributions

## Team GOAT

### Project Architecture

The team implemented Milestone 4 using the required architecture:

**Services → Models → ORM → MySQL Database**

The team developed one shared ORM framework. Models represent the Digital Media Library database tables, services contain domain operations, and tests verify the ORM, models, services, relationships, and transaction behavior.

No raw SQL was placed inside the model or service layers. Database execution is handled through the shared ORM and connection layer.

---

## Aniket Soni — Team Lead

### ORM Contributions

- Served as the primary owner of `app/orm/columns.py`.
- Implemented column metadata and SQL-definition generation.
- Added support for:
  - Primary keys
  - Composite primary-key metadata
  - Foreign keys
  - Nullability
  - Unique constraints
  - Default values
  - Auto-increment
  - `ON DELETE`
  - `ON UPDATE`
- Added datatype-object validation through the datatype `to_sql()` interface.
- Corrected package-relative imports in `app/orm/base.py`.
- Contributed to the first version and integration of the shared `Base` ORM.
- Helped integrate models, services, and shared ORM components.

### Models

Created and integrated:

- `registered_user.py`
- `account_type.py`
- `user_account.py`
- `user_session.py`

These models represent:

- `RegisteredUsers`
- `AccountTypes`
- `UserAccounts`
- `UserSessions`

The models include the required fields, primary keys, foreign keys, unique constraints, nullability rules, and composite primary-key metadata.

### Services

Responsible for:

- `user_service.py`
- `account_service.py`
- `session_service.py`

Implemented or planned operations include:

- Create registered users
- Find users by ID
- Find users by username
- Update registered users
- Delete registered users
- Create one account for a registered user
- Retrieve user accounts
- Retrieve account-type information
- Change an account type
- Create user sessions
- List user sessions
- Log out sessions
- List active and expired sessions
- Expire old sessions

### Tests

Responsible for testing:

- Duplicate username rejection
- One-account-per-user enforcement
- Registered-user and user-account relationships
- Session creation
- Session logout
- Session expiration
- CRUD operations for assigned models
- Column metadata and SQL generation

Created and verified `tests/test_columns.py`, with all eight column tests passing.

### Team Lead Contributions

- Created the Milestone 4 and Milestone 5 work split.
- Assigned equal ORM, model, service, testing, and CLI responsibilities.
- Coordinated shared ORM development.
- Reviewed project architecture and folder structure.
- Assisted with merge-conflict resolution.
- Verified model imports and Python compilation.
- Helped integrate teammate contributions into the shared project.
- Maintained the README and contributions documentation.
- Reviewed Git branches and merge readiness.
- Verified that the shared backend follows the required architecture.

---

## Abhay Bajaj — Payments and Media Access

### ORM Contributions

Primary owner of:

- `app/orm/connection.py`

Implemented connection-layer functionality including:

- MySQL connection creation
- Cursor creation and management
- Parameterized SQL execution
- Transaction commits
- Transaction rollbacks
- Safe database-error handling
- Connection and cursor cleanup
- Reusable database-access behavior for the ORM

### Models

Created and integrated:

- `user_account_payment.py`
- `account_payment_transaction.py`
- `media_access_event.py`
- `media_upload_transaction.py`

These models represent:

- `UserAccountPayments`
- `AccountPaymentTransactions`
- `MediaAccessEvents`
- `MediaUploadTransactions`

### Services

Created and contributed to:

- `payment_service.py`
- `access_service.py`

Implemented operations including:

- Add payment methods
- Retrieve payment methods
- List payment methods for a user account
- Set or change the default payment method
- Enforce a single default payment method
- Create payment transactions
- Retrieve payment-transaction history
- Record media-access events
- Retrieve media-access history
- Record media-upload transactions
- Retrieve upload-transaction information

### Tests

Created and contributed to:

- `tests/test_payment_service.py`
- `tests/test_access_service.py`
- `tests/test_services.py`
- `tests/_harness.py`
- `tests/test_models.py`
- `tests/test_orm.py`

Test coverage includes:

- Payment-method creation
- Payment-method retrieval
- Single-default-payment enforcement
- Payment transaction and account relationships
- Media-access-event recording
- Invalid access-event rejection
- Upload-transaction behavior
- Successful transaction commits
- Transaction rollback after failure
- Database-resource cleanup
- Assigned model validation

---

## Kashif Zada — Media Catalogue

### ORM Contributions

Primary owner of:

- `app/orm/datatypes.py`

Implemented SQL-compatible datatype classes and validation for:

- Integer types
- Unsigned integer types
- String types
- `VARCHAR`
- `CHAR`
- Text types
- Floating-point types
- Decimal types
- Boolean values
- Dates
- Datetimes
- Timestamps
- Times
- Binary large objects

Implemented datatype validation and SQL-generation behavior through methods such as:

- `validate()`
- `to_sql()`

### Models

Created and integrated:

- `media_volume.py`
- `media_type.py`
- `media_volume_system_class.py`
- `media_volume_system_decimal.py`

These models represent the media and catalogue-classification portion of the Digital Media Library database.

### Services

Created and contributed to:

- `media_service.py`
- `catalogue_service.py`

Implemented operations including:

- Upload media
- Retrieve media volumes
- Update media information
- Safely delete media
- List media volumes
- Search media volumes
- Retrieve media by type
- Assign media types
- Assign system classifications
- Assign decimal classifications
- Retrieve catalogue classes
- Retrieve catalogue decimal classifications

### Tests

Created and contributed to:

- `tests/test_datatypes.py`
- `tests/test_media_models.py`
- `tests/test_media_service.py`
- `tests/test_catalogue_service.py`

Test coverage includes:

- Datatype validation
- Datatype SQL generation
- Media CRUD operations
- Media-type relationships
- System-class relationships
- Decimal-classification relationships
- Invalid foreign-key handling
- Duplicate upload handling
- Media-service behavior
- Catalogue-service behavior

---

## Jared — Checkouts, Reviews and Notifications

### ORM Contributions

Contributed to the shared ORM files, including:

- `app/orm/base.py`
- `app/orm/columns.py`
- `app/orm/relations.py`
- `app/orm/query.py`
- `app/orm/datatypes.py`

Primary responsibilities included:

- Shared `Base` ORM behavior
- Model metadata handling
- Query construction
- Relationship handling
- Loading related model objects
- Converting database rows into model instances
- Supporting methods such as:
  - `all()`
  - `get()`
  - `filter()`
- Reviewing compatibility between columns, datatypes, models, and the base ORM

### Models

Contributed checkout, review, and notification models, including:

- `media_volume_checkout.py`
- `media_volume_checkout_notification.py`
- `media_volume_review.py`
- Remaining checkout-related model files required by the final schema

### Services

Responsible for:

- `checkout_service.py`
- `review_service.py`
- `notification_service.py`

Implemented or planned operations include:

- Check out a media volume
- Return a media volume
- List active checkouts
- List overdue checkouts
- Reject duplicate active checkouts
- Create overdue notifications
- Retrieve checkout notifications
- Add media reviews
- Retrieve media reviews
- Update media reviews
- Delete media reviews
- Validate review information

### Tests

Contributed to:

- `tests/test_models.py`
- Tests for ORM base behavior
- Tests for relations and query behavior
- Checkout-service tests
- Review-service tests
- Notification-service tests

Test coverage includes:

- Model creation and metadata
- Database-row conversion
- Relationship loading
- Checkout creation
- Media returns
- Duplicate active-checkout rejection
- Overdue checkout detection
- Overdue notification creation
- Review creation
- Review validation
- Review updates and deletion

---

## Shared Team Contributions

All team members contributed to reviewing and integrating the shared project infrastructure, including:

- `app/orm/base.py`
- `app/orm/columns.py`
- `app/orm/datatypes.py`
- `app/orm/connection.py`
- `app/orm/query.py`
- `app/orm/relations.py`
- Model imports
- Service imports
- `README.md`
- `requirements.txt`
- Test configuration
- Git merge review
- Folder structure
- Application startup
- Shared ORM compatibility

The team coordinated changes before editing another member’s assigned files and completed work on personal branches before merging tested code into the default branch.

---

## Milestone 5 Preparation

Milestone 4 provides the backend required by Milestone 5.

The planned Milestone 5 architecture is:

**CLI → Services → Models/ORM → MySQL Database**

The command-line interface will call service methods and will not:

- Contain raw SQL
- Connect directly to MySQL
- Execute database queries directly
- Bypass the service layer

Planned CLI ownership:

- **Aniket:** user, account, and session commands
- **Abhay:** payment and media-access commands
- **Kashif:** media and catalogue commands
- **Jared:** checkout, review, and notification commands