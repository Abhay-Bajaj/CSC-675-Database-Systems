
USE `digitallib`;


INSERT INTO `RegisteredUsers` (registered_user_id, username, password_hash, first_name, last_name) VALUES
    (9, 'user01',    'hash_a1b2cdfgdfgdglkdga;skljfhaklfalrufaejlrfelruferfkerjhmjhm,ghm,3', 'User-Firstname',  'User-Lastname')

SELECT * FROM `RegisteredUsers`;


WITH CTE_PASSWORD_LENGTH AS (
    SELECT  registered_user_id          AS  'Registered_User_Id',
        username                        AS  'Username',
        password_hash                   AS  'Password_Hash',
        CHAR_LENGTH(password_hash)    AS  'Password_Length',
        first_name                      AS  'First_Name',
        last_name                       AS  'Last_Name'
    FROM digitallib.RegisteredUsers
)

SELECT * FROM CTE_PASSWORD_LENGTH
WHERE Password_Length < 40 OR Password_Length > 40;


CALL sp_listpassword_lengths();


USE `digitallib`;
SELECT * FROM AccountTypes;
SELECT * FROM UserAccounts;

SELECT * FROM UserAccounts;

INSERT INTO `UserAccounts` (user_account_id, record_timestamp, FK_USERACCOUNT_REGISTERED_USER_ID, FK_USERACCOUNTS_ACCOUNT_TYPE_ID) VALUES
    (9, '2025-01-10 09:00:00', 8, 3);


WITH CTE_USERACCOUNT_TYPES AS (
    SELECT  RegisteredUsers.registered_user_id              AS  'Registered_User_Id',
            RegisteredUsers. username                       AS  'Username',
            UserAccounts.FK_USERACCOUNTS_ACCOUNT_TYPE_ID    AS  'Account_Type_Id',
            COUNT(RegisteredUsers.registered_user_id)       AS  'Registered_User_Id_Count'
    FROM digitallib.RegisteredUsers
    JOIN UserAccounts ON UserAccounts.FK_USERACCOUNT_REGISTERED_USER_ID = RegisteredUsers.registered_user_id
    GROUP BY RegisteredUsers.registered_user_id
)

SELECT registered_user_id, Registered_User_Id_Count FROM CTE_USERACCOUNT_TYPES;


USE `digitallib`;
CALL sp_prevent_multipleaccounttypes(8, @TotalCount);
SELECT @TotalCount;


USE `digitallib`;
SELECT * FROM MediaVolumeSystemDecimals;


USE `digitallib`;
INSERT INTO `MediaVolumeSystemDecimals`
(decimal_id, decimal_value, topic, subject_description, record_timestamp, FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID) VALUES
(7, 513, 'Data Science II',         'Data analysis and machine learning II.',     '2025-01-06 09:20:00', 4);

SELECT MediaVolumeSystemClasses.*, MediaVolumeSystemDecimals.*  FROM MediaVolumeSystemDecimals
    JOIN MediaVolumeSystemClasses ON MediaVolumeSystemDecimals.FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID = MediaVolumeSystemClasses.class_id;

USE `digitallib`;
SELECT * FROM MediaVolumeSystemDecimals;

WITH CTE_MEDIAVOLUME_DECIMALS AS (
    SELECT  MediaVolumeSystemClasses.class_id           AS 'Class_Id',
            MediaVolumeSystemClasses.class_number       AS 'Class_Number',
            MediaVolumeSystemDecimals.decimal_id        AS 'Decimal_Id',
            MediaVolumeSystemDecimals.decimal_value     AS 'Decimal_Value',
            MediaVolumeSystemDecimals.subject_description AS 'Decimal_Description',
            COUNT(MediaVolumeSystemDecimals.decimal_value) AS 'Decimal_Value_Count'
    FROM digitallib.MediaVolumeSystemDecimals
    JOIN MediaVolumeSystemClasses ON MediaVolumeSystemClasses.class_id = MediaVolumeSystemDecimals.FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID
    GROUP BY MediaVolumeSystemClasses.class_id, MediaVolumeSystemDecimals.decimal_value
)
SELECT * FROM CTE_MEDIAVOLUME_DECIMALS;


USE `digitallib`;
CALL sp_prevent_multipledecimalvalues(6, 512, @DecimalCount);
SELECT @DecimalCount;


USE `digitallib`;
CALL sp_prevent_nonfortylengthpassword('fghlkjthhhhhhjhkkdfjirgnnkjlkeeuinghahrgZ', @PasswordLength);
SELECT @PasswordLength;

SELECT CHAR_LENGTH('fghlkjthhhhhhjhkkdfjirgnnkjlkeeuinghahrgg');

USE `digitallib`;
INSERT INTO `RegisteredUsers`
(registered_user_id, username, password_hash, first_name, last_name) VALUES
(13, 'jsmith6',    'fghlkjthhhhhhjhkkdfjirgnnkjlkeeuinghahrgZ', 'John',  'Smith');
