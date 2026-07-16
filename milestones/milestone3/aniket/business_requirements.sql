-- ============================================
-- Digital Media Library System
-- Database: digitallib
-- Author: Aniket Soni
-- Milestone 3, Phase 2
-- This file only covers Aniket's 3 approved requirements.
-- ============================================
USE digitallib;
-- ============================================
-- Requirement 1: Prevent duplicate usernames
-- A stored procedure checks if a username is empty
-- or already exists in RegisteredUsers.
-- A trigger calls this procedure before every insert.
-- ============================================
DROP PROCEDURE IF EXISTS sp_check_username_valid;
DELIMITER //
CREATE PROCEDURE sp_check_username_valid(
    IN p_username VARCHAR(100)
)
BEGIN
    DECLARE existing_count INT;
    IF p_username IS NULL OR TRIM(p_username) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Username cannot be empty.';
    END IF;
   SELECT COUNT(*) INTO existing_count
    FROM RegisteredUsers
    WHERE username = p_username
    IF existing_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This username already exists. Please choose another username.';
    END IF;
END //
DELIMITER ;
DROP TRIGGER IF EXISTS trg_check_username_before_insert;
DELIMITER //
CREATE TRIGGER trg_check_username_before_insert
BEFORE INSERT ON RegisteredUsers
FOR EACH ROW
BEGIN
    CALL sp_check_username_valid(NEW.username);
END //
DELIMITER ;
-- ============================================
-- Requirement 2: Restrict each registered user to one user account
-- A stored procedure checks if a registered user already
-- has a row in UserAccounts.
-- A trigger calls this procedure before every insert.
-- ============================================
DROP PROCEDURE IF EXISTS sp_check_one_account_per_user;
DELIMITER //
CREATE PROCEDURE sp_check_one_account_per_user(
    IN p_registered_user_id INT
)
BEGIN
    DECLARE existing_count INT;
    SELECT COUNT(*) INTO existing_count
    FROM UserAccounts
    WHERE FK_USERACCOUNT_REGISTERED_USER_ID = p_registered_user_id;
    IF existing_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This registered user already has an account. Only one account is allowed per user.';
    END IF;
END //
DELIMITER ;
DROP TRIGGER IF EXISTS trg_check_one_account_before_insert;
DELIMITER //
CREATE TRIGGER trg_check_one_account_before_insert
BEFORE INSERT ON UserAccounts
FOR EACH ROW
BEGIN
    CALL sp_check_one_account_per_user(NEW.FK_USERACCOUNT_REGISTERED_USER_ID);
END //
DELIMITER ;
-- ============================================
-- Requirement 3: Automatically expire old user sessions
-- A view shows each session with a calculated status.
-- A stored procedure closes out sessions that already expired.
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
        WHEN expiration_timestamp < NOW() THEN 'Expired'
        ELSE 'Active'
    END AS session_status
FROM UserSessions;
DROP PROCEDURE IF EXISTS expire_old_user_sessions;
DELIMITER //
CREATE PROCEDURE expire_old_user_sessions()
BEGIN
    UPDATE UserSessions
    SET logout_timestamp = NOW()
    WHERE expiration_timestamp < NOW()
      AND logout_timestamp IS NULL;
END //
DELIMITER ;