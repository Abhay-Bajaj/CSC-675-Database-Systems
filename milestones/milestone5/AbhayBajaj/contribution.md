Jared
-made the cli

Abhay
- Payment CLI (app/cli/payment_commands.py): add a payment method, list payment
  methods, change the default payment method, record a transaction, show payment
  history. All calls go through payment_service (no SQL / no direct ORM access).
- Media access CLI (app/cli/access_commands.py): record and list media access
  events, plus record/list media uploads, all through access_service.
- Brought the supporting payment/access models and services into the CLI app
  (user_account_payment, account_payment_transaction, media_access_event,
  media_upload_transaction; payment_service, access_service).
- Wired options 8 (Payments) and 9 (Media access) into app/cli/main.py.
- CLI unit tests (tests/test_cli.py): mock the service layer and script input to
  verify argument parsing and menu routing without a database.