**Abhay Bajaj**

**Milestone 3 Phase 1**

## Requirement 1: Ensure Only One Default Payment Method Exists Per User Account

**Owner:** Abhay Bajaj

**Purpose:**
- Users can save multiple payment methods, but the system needs one default payment method for subscriptions and future purchases.

**Description:**
- The system must ensure that each user account has no more than one payment method marked as the default.

**Rules:**
- A user account may have multiple payment methods.
- Only one payment method can have `is_default = TRUE`.
- If a new payment method is marked as the default, any previous default payment method for that user must automatically be changed to `FALSE`.
- A user may temporarily have no default payment method.

**Schema Reference:**
- UserAccountPayments
  - `payment_id`
  - `user_account_id`
  - `is_default`
- UserAccounts
  - `user_account_id`

**Database Role:**
  - The database should automatically enforce this rule so duplicate default payment methods cannot exist.

**Enforcement Type:**
- Trigger

**Challenges:**
- The database must identify all payment methods belonging to the same user and update the previous default payment method whenever a new default is selected.

**Assumptions:**
- Users can save multiple payment methods.
- Only one payment method should be used as the default at any time.

**Planned Approach:**
- Create a trigger that runs before inserting or updating a payment method. If the new payment method is marked as the default, the trigger updates any existing default payment methods for that user to `FALSE`.

**Counterexample:**
- User account 25 has three saved payment methods, and two of them are marked as the default.

---

## Requirement 2: Prevent Media Access Events from Being Created for Non-Existent Media Volumes

**Owner:** Abhay Bajaj

**Purpose:**
- Media access events should only be recorded for media that actually exists in the library. This keeps access history accurate and prevents invalid records.

**Description:**
- The system must prevent media access events from being created unless the referenced media volume exists.

**Rules:**
- Every media access event must reference an existing media volume.
- Every media access event must reference an existing user account.
- The event should not be created if either record does not exist.

**Schema Reference:**
- MediaAccessEvents
  - `access_event_id`
  - `user_account_id`
  - `media_volume_id`
  - `access_type`
  - `access_timestamp`
- MediaVolumes
  - `media_volume_id`
- UserAccounts
  - `user_account_id`

**Database Role:**
- The database should validate that the referenced media volume and user account exist before recording the access event.

**Enforcement Type:**
- Stored Procedure and Trigger

**Challenges:**
- The database must verify multiple related records before allowing a new access event to be inserted while maintaining data integrity.

**Assumptions:**
- Media access events are created only after a user interacts with an existing media volume.
- Deleted media volumes cannot receive new access events.

**Planned Approach:**
- Create a stored procedure that checks whether the user account and media volume exist. A trigger will call the procedure before inserting a new media access event.

**Counterexample:**
- A media access event is created using `media_volume_id = 500`, but no media volume with ID 500 exists in the database.

---

## Requirement 3: Automatically Record Payment Transaction Timestamps When a Transaction Is Created

**Owner:** Abhay Bajaj

**Purpose:**
- Every payment transaction should have an accurate timestamp so the system can maintain a reliable payment history and transaction log.

**Description:**
- The system must automatically record the current date and time whenever a new payment transaction is created.

**Rules:**
- Every payment transaction must have a timestamp.
- The timestamp should reflect when the transaction is inserted into the database.
- Users should not manually enter or modify the transaction timestamp.

**Schema Reference:**
- AccountPaymentTransactions
  - `payment_id`
  - `transaction_num`
  - `payment_datetime`
  - `payment_amount`
  - `confirmation_number`
- UserAccountPayments
  - `payment_id`

**Database Role:**
- The database should automatically generate the payment timestamp to ensure consistency and accuracy.

**Enforcement Type:**
- Trigger

**Challenges:**
- The database must automatically assign the correct timestamp during every insert while preventing inconsistent or manually entered values.

**Assumptions:**
- All payment transactions are recorded immediately after they are completed.
- The database server time is the official system time.

**Planned Approach:**
- Create a trigger that automatically sets `payment_datetime` to the current timestamp whenever a new payment transaction is inserted.

**Counterexample:**
- A payment transaction is inserted without a timestamp or with a manually entered date from several months ago.

---

## Requirement 4: Automatically Record Media Upload Transactions

**Owner:** Abhay Bajaj

**Purpose:**
- Every uploaded media volume should have an upload transaction so the system can maintain a complete history of uploaded content.

**Description:**
- The system must automatically create an upload transaction whenever a new media volume is added to the library.

**Rules:**
- Every new media volume must have one upload transaction.
- The upload transaction must reference the correct user account.
- The upload transaction must reference the correct media volume.
- The upload status should initially be set to `SUCCESS`.

**Schema Reference:**
- MediaVolumes
  - `media_volume_id`
  - `user_account_id`
  - `upload_date`
- MediaUploadTransactions
  - `upload_transaction_id`
  - `user_account_id`
  - `media_volume_id`
  - `upload_timestamp`
  - `upload_status`
  - `record_timestamp`

**Database Role:**
- The database should automatically create an upload transaction whenever a new media volume is inserted.

**Enforcement Type:**
- Trigger

**Challenges:**
- The database must automatically insert a related record into another table while ensuring duplicate upload transaction records are not created.

**Assumptions:**
- Each media volume is uploaded only once when it is first added to the system.
- Later edits to the media volume are not considered new uploads.

**Planned Approach:**
- Create an `AFTER INSERT` trigger on the `MediaVolumes` table. When a new media volume is inserted, the trigger creates a corresponding record in `MediaUploadTransactions` with the current timestamp and an upload status of `SUCCESS`.

**Counterexample:**
- A content provider uploads a new media volume, but no upload transaction is created, leaving no record of when the upload occurred.