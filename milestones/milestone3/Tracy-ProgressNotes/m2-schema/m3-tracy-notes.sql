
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

