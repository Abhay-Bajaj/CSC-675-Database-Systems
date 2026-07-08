/**
 * Tracy Steven Brown
 * Milestone #3: SQL Implementation Business Requirements
 */

USE `digitallib`;


/**
 * Business Requirements #1 –
 *      Listing all password lengths from registered users that have password hashes
 *      greater than 40 characters.
 */

DROP PROCEDURE IF EXISTS sp_listpassword_lengths;

DELIMITER //
-- CALL sp_listpassword_lengths();
CREATE PROCEDURE IF NOT EXISTS sp_listpassword_lengths()
BEGIN

    WITH CTE_PASSWORD_LENGTH AS (
        SELECT  registered_user_id      AS  'Registered_User_Id',
                username                    AS  'Username',
                password_hash               AS  'Password_Hash',
                CHAR_LENGTH(password_hash)  AS  'Password_Length',
                first_name                  AS  'First_Name',
                last_name                   AS  'Last_Name'
        FROM digitallib.RegisteredUsers
    )

    SELECT * FROM CTE_PASSWORD_LENGTH
    WHERE Password_Length < 40 OR Password_Length > 40;
END //
DELIMITER ;


/**
 * Business Requirements #2 –
 *      Prevent registered users from creating user accounts with multiple account types.
 */

DROP PROCEDURE IF EXISTS sp_prevent_multipleaccounttypes;

DELIMITER //
-- CALL sp_prevent_multipleaccounttypes();
CREATE PROCEDURE IF NOT EXISTS sp_prevent_multipleaccounttypes(
    IN  RegisteredUserId    INT,
    OUT TotalCount          INT
)
BEGIN

    WITH CTE_ACCOUNT_TYPES AS (
        SELECT  RegisteredUsers.registered_user_id              AS  'Registered_User_Id',
                RegisteredUsers. username                       AS  'Username',
                UserAccounts.FK_USERACCOUNTS_ACCOUNT_TYPE_ID    AS  'Account_Type_Id',
                COUNT(RegisteredUsers.registered_user_id)       AS  'Registered_User_Id_Count'
        FROM digitallib.RegisteredUsers
                 JOIN UserAccounts ON UserAccounts.FK_USERACCOUNT_REGISTERED_USER_ID = RegisteredUsers.registered_user_id
        GROUP BY RegisteredUsers.registered_user_id
    )

    SELECT Registered_User_Id_Count INTO TotalCount FROM CTE_ACCOUNT_TYPES WHERE registered_user_id = RegisteredUserId;

END //
DELIMITER ;

DROP TRIGGER IF EXISTS tr_prevent_multipleaccounttypes;

DELIMITER //
CREATE TRIGGER tr_prevent_multipleaccounttypes
    BEFORE INSERT ON UserAccounts
    FOR EACH ROW
BEGIN
    DECLARE v_total_count   INT;
    CALL sp_prevent_multipleaccounttypes(NEW.FK_USERACCOUNT_REGISTERED_USER_ID, v_total_count);

    IF v_total_count > 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Account Type defined already in UserAccounts for Registered User';
    ELSE
        INSERT INTO UserAccounts (user_account_id, record_timestamp, FK_USERACCOUNT_REGISTERED_USER_ID, FK_USERACCOUNTS_ACCOUNT_TYPE_ID) VALUES
            (NEW.user_account_id, NEW.record_timestamp, NEW.FK_USERACCOUNT_REGISTERED_USER_ID, NEW.FK_USERACCOUNTS_ACCOUNT_TYPE_ID);
    END IF;
END //


/**
 * Business Requirements #3* –
 *      Decimal sub-category decimal values and topics need to be unique within a media volume system catalog class.
 */

-- (1) STORED PROCEDURE
DROP PROCEDURE IF EXISTS sp_prevent_multipledecimalvalues;

DELIMITER //
-- CALL sp_prevent_multipledecimalvalues();
CREATE PROCEDURE IF NOT EXISTS sp_prevent_multipledecimalvalues(
    IN  ClassId         INT,
    IN  DecimalValue    INT,
    OUT DecimalCount    INT
)
BEGIN

    WITH CTE_MEDIAVOLUME_DECIMALS AS (
        SELECT  MediaVolumeSystemClasses.class_id               AS 'Class_Id',
                MediaVolumeSystemClasses.class_number           AS 'Class_Number',
                MediaVolumeSystemDecimals.decimal_id            AS 'Decimal_Id',
                MediaVolumeSystemDecimals.decimal_value         AS 'Decimal_Value',
                MediaVolumeSystemDecimals.subject_description   AS 'Decimal_Description',
                COUNT(MediaVolumeSystemDecimals.decimal_value)  AS 'Decimal_Value_Count'
        FROM digitallib.MediaVolumeSystemDecimals
                 JOIN MediaVolumeSystemClasses ON MediaVolumeSystemClasses.class_id = MediaVolumeSystemDecimals.FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID
        WHERE MediaVolumeSystemClasses.class_id = ClassId AND MediaVolumeSystemDecimals.decimal_value = DecimalValue
        GROUP BY MediaVolumeSystemClasses.class_id, MediaVolumeSystemDecimals.decimal_value
    )
    SELECT Decimal_Value_Count INTO DecimalCount FROM CTE_MEDIAVOLUME_DECIMALS;

END //
DELIMITER ;

-- (2) TRIGGER
DROP TRIGGER IF EXISTS tr_prevent_multipledecimalvalues;

DELIMITER //
CREATE TRIGGER tr_prevent_multipledecimalvalues
    BEFORE INSERT ON MediaVolumeSystemDecimals
    FOR EACH ROW
BEGIN
    DECLARE v_decimal_count   INT;
    CALL sp_prevent_multipledecimalvalues(NEW.FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID, NEW.decimal_value, v_decimal_count);

    IF v_decimal_count > 0 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Class decimal defined already in MediaVolumeSystemDecimals for MediaVolumeSystemClass';
    ELSE

        SET NEW.decimal_id          = TRIM(NEW.decimal_id),
            NEW.decimal_value       = TRIM(NEW.decimal_value),
            NEW.topic               = TIME(NEW.topic),
            NEW.subject_description = TRIM(NEW.subject_description),
            NEW.record_timestamp    = TRIM(NEW.record_timestamp),
            NEW.FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID = TRIM(NEW.FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID);

    END IF;
END //


/**
 * Business Requirements #4* –
 *      Password lengths from registered users have to be 40 characters in length as a function of a one-way hash
 *      method for producing 40 character password hashes.
 */

-- (1) STORED PROCEDURE
DROP PROCEDURE IF EXISTS sp_prevent_nonfortylengthpassword;

DELIMITER //
-- CALL sp_prevent_multipleaccounttypes();
CREATE PROCEDURE IF NOT EXISTS sp_prevent_nonfortylengthpassword(
    IN  UserPassword    VARCHAR(255),
    OUT PasswordLength  INT
)
BEGIN

    WITH CTE_PASSWORD_LENGTH AS (
        SELECT  CHAR_LENGTH(UserPassword) AS  'User_Password_Length'
    )
    SELECT User_Password_Length INTO PasswordLength FROM CTE_PASSWORD_LENGTH;

END //
DELIMITER ;

-- (2) TRIGGER
DROP TRIGGER IF EXISTS tr_prevent_nonfortylengthpassword;

DELIMITER //
CREATE TRIGGER tr_prevent_nonfortylengthpassword
    BEFORE INSERT ON RegisteredUsers
    FOR EACH ROW
BEGIN
    DECLARE v_password_length   INT;
    CALL sp_prevent_nonfortylengthpassword(NEW.password_hash, v_password_length);

    IF v_password_length <> 40 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Application Logic: Password lenth is not 40 characters long.';
    ELSE

        SET NEW.registered_user_id  = TRIM(NEW.registered_user_id),
            NEW.username            = TRIM(NEW.username),
            NEW.password_hash       = TRIM(NEW.password_hash),
            NEW.first_name          = TRIM(NEW.first_name),
            NEW.last_name           = TRIM(NEW.last_name);

    END IF;
END //

