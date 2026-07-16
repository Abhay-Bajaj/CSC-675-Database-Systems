/**
 * Abhay Bajaj
 * Milestone #3: SQL Implementation Business Requirements
 */

USE `digitallib`;


/**
 * Requirement 1: Ensure Only One Default Payment Method Exists Per User Account
 */

DROP PROCEDURE IF EXISTS sp_set_default_payment;

DELIMITER //

CREATE PROCEDURE sp_set_default_payment(
    IN p_payment_id INT,
    IN p_user_account_id INT UNSIGNED
)
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM UserAccountPayments
        WHERE payment_id = p_payment_id
          AND FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID = p_user_account_id
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Payment method does not exist for the specified user account';

    END IF;

    UPDATE UserAccountPayments
    SET is_default = FALSE
    WHERE FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID = p_user_account_id
      AND is_default = TRUE;

    UPDATE UserAccountPayments
    SET is_default = TRUE
    WHERE payment_id = p_payment_id
      AND FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID = p_user_account_id;

END//

DELIMITER ;


DROP TRIGGER IF EXISTS tr_prevent_multiple_default_payments_insert;

DELIMITER //

CREATE TRIGGER tr_prevent_multiple_default_payments_insert
BEFORE INSERT ON UserAccountPayments
FOR EACH ROW
BEGIN

    IF NEW.is_default = TRUE
       AND EXISTS (
            SELECT 1
            FROM UserAccountPayments
            WHERE FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID =
                  NEW.FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID
              AND is_default = TRUE
       ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User account already has a default payment method';

    END IF;

END//

DELIMITER ;


DROP TRIGGER IF EXISTS tr_prevent_multiple_default_payments_update;

DELIMITER //

CREATE TRIGGER tr_prevent_multiple_default_payments_update
BEFORE UPDATE ON UserAccountPayments
FOR EACH ROW
BEGIN

    IF NEW.is_default = TRUE
       AND EXISTS (
            SELECT 1
            FROM UserAccountPayments
            WHERE FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID =
                  NEW.FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID
              AND payment_id <> OLD.payment_id
              AND is_default = TRUE
       ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'User account already has a default payment method';

    END IF;

END//

DELIMITER ;



/**
 * Requirement 2: Prevent Media Access Events from Being Created for Non-Existent Media Volumes
 */

DROP PROCEDURE IF EXISTS sp_validate_media_access_event;

DELIMITER //

CREATE PROCEDURE sp_validate_media_access_event(
    IN p_user_account_id INT UNSIGNED,
    IN p_media_volume_id INT UNSIGNED
)
BEGIN

    IF NOT EXISTS (
        SELECT 1
        FROM UserAccounts
        WHERE user_account_id = p_user_account_id
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Media access event rejected because the user account does not exist';

    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM MediaVolumes
        WHERE media_volume_id = p_media_volume_id
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Media access event rejected because the media volume does not exist';

    END IF;

END//

DELIMITER ;


DROP TRIGGER IF EXISTS tr_validate_media_access_event_insert;

DELIMITER //

CREATE TRIGGER tr_validate_media_access_event_insert
BEFORE INSERT ON MediaAccessEvents
FOR EACH ROW
BEGIN

    CALL sp_validate_media_access_event(
        NEW.FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID,
        NEW.FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID
    );

END//

DELIMITER ;


DROP TRIGGER IF EXISTS tr_validate_media_access_event_update;

DELIMITER //

CREATE TRIGGER tr_validate_media_access_event_update
BEFORE UPDATE ON MediaAccessEvents
FOR EACH ROW
BEGIN

    CALL sp_validate_media_access_event(
        NEW.FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID,
        NEW.FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID
    );

END//

DELIMITER ;



/**
 * Requirement 3: Automatically Record Payment Transaction Timestamps When a Transaction Is Created
 */

DROP TRIGGER IF EXISTS tr_set_payment_transaction_timestamp;

DELIMITER //

CREATE TRIGGER tr_set_payment_transaction_timestamp
BEFORE INSERT ON AccountPaymentTransactions
FOR EACH ROW
BEGIN

    SET NEW.payment_datetime = CURRENT_TIMESTAMP;

END//

DELIMITER ;


DROP TRIGGER IF EXISTS tr_preserve_payment_transaction_timestamp;

DELIMITER //

CREATE TRIGGER tr_preserve_payment_transaction_timestamp
BEFORE UPDATE ON AccountPaymentTransactions
FOR EACH ROW
BEGIN

    SET NEW.payment_datetime = OLD.payment_datetime;

END//

DELIMITER ;



/**
 * Requirement 4: Automatically Record Media Upload Transactions
 */

DROP PROCEDURE IF EXISTS sp_create_media_upload_transaction;

DELIMITER //

CREATE PROCEDURE sp_create_media_upload_transaction(
    IN p_user_account_id INT UNSIGNED,
    IN p_media_volume_id INT UNSIGNED
)
BEGIN

    IF EXISTS (
        SELECT 1
        FROM MediaUploadTransactions
        WHERE FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID = p_media_volume_id
    ) THEN

        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'An upload transaction already exists for this media volume';

    ELSE

        INSERT INTO MediaUploadTransactions (
            upload_timestamp,
            upload_status,
            record_timestamp,
            FK_MEDIAUPLOADTRANSACTIONS_USER_ACCOUNT_ID,
            FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID
        )
        VALUES (
            CURRENT_TIMESTAMP,
            'SUCCESS',
            CURRENT_TIMESTAMP,
            p_user_account_id,
            p_media_volume_id
        );

    END IF;

END//

DELIMITER ;


DROP TRIGGER IF EXISTS tr_create_media_upload_transaction;

DELIMITER //

CREATE TRIGGER tr_create_media_upload_transaction
AFTER INSERT ON MediaVolumes
FOR EACH ROW
BEGIN

    CALL sp_create_media_upload_transaction(
        NEW.FK_MEDIAVOLUMES_USER_ACCOUNT_ID,
        NEW.media_volume_id
    );

END//

DELIMITER ;