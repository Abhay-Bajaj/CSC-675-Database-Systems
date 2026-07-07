-- ============================================
-- Digital Media Library System
-- Team: Goat
-- Author: Aniket Soni
-- This file only covers Aniket's assigned business requirements.
-- ============================================
USE digitallib;
-- ============================================
-- Requirement 1: Stop duplicate usernames
-- This trigger checks the username before a new row
-- gets inserted into RegisteredUsers.
-- If the username already exists, the insert is blocked.
-- ============================================
DROP TRIGGER IF EXISTS trg_stop_duplicate_username;
DELIMITER //
CREATE TRIGGER trg_stop_duplicate_username
BEFORE INSERT ON RegisteredUsers
FOR EACH ROW
BEGIN
    DECLARE existing_count INT;
    SELECT COUNT(*) INTO existing_count
    FROM RegisteredUsers
    WHERE username = NEW.username;
    IF existing_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This username already exists. Please choose another username.';
    END IF;
END //
DELIMITER ;
-- ============================================
-- Requirement 2: Make sure each registered user only
-- has one row in UserAccounts.
-- This trigger checks the foreign key value before a
-- new row gets inserted into UserAccounts.
-- If that registered user already has an account, the insert is blocked.
-- ============================================
DROP TRIGGER IF EXISTS trg_one_account_per_user;
DELIMITER //
CREATE TRIGGER trg_one_account_per_user
BEFORE INSERT ON UserAccounts
FOR EACH ROW
BEGIN
    DECLARE existing_count INT;
    SELECT COUNT(*) INTO existing_count
    FROM UserAccounts
    WHERE FK_USERACCOUNT_REGISTERED_USER_ID = NEW.FK_USERACCOUNT_REGISTERED_USER_ID;
 IF existing_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This registered user already has an account. Only one account is allowed per user.';
    END IF;
END //
DELIMITER ;
-- ============================================
-- Requirement 3: Expire old user sessions
-- This view shows whether each session is Active or Expired.
-- ============================================
DROP VIEW IF EXISTS vw_user_session_status;
CREATE VIEW vw_user_session_status AS
SELECT
    session_num,
    session_key,
    login_timestamp,
    logout_timestamp,
    expiration_timestamp,
    FK_USERSESSIONS_USER_ACCOUNT_ID,
    CASE
        WHEN logout_timestamp IS NOT NULL THEN 'Expired'
        WHEN expiration_timestamp < NOW() THEN 'Expired'
        ELSE 'Active'
    END AS session_status
FROM UserSessions;
-- ============================================
-- Requirement 3 (continued): Expire old user sessions
-- This stored procedure sets logout_timestamp for any
-- session that has passed its expiration_timestamp but
-- still has no logout_timestamp recorded.
-- ============================================
DROP PROCEDURE IF EXISTS sp_expire_old_sessions;
DELIMITER //
CREATE PROCEDURE sp_expire_old_sessions()
BEGIN
    UPDATE UserSessions
    SET logout_timestamp = NOW()
    WHERE expiration_timestamp < NOW()
      AND logout_timestamp IS NULL;
END //
DELIMITER ;
-- Example call to run the procedure:
-- CALL sp_expire_old_sessions();