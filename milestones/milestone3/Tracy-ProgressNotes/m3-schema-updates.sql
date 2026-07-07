
USE `digitallib`;

DELIMITER //

-- CALL sp_listpassword_lengths();
DROP PROCEDURE IF EXISTS sp_listpassword_lengths;
CREATE PROCEDURE IF NOT EXISTS sp_listpassword_lengths ()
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