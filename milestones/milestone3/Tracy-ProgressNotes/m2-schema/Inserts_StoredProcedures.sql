USE `digitallib` ;


DELIMITER $$

-- CALL sp_RegisteredUsers_Insert('jsmith', '$2y$10$examplehashvalue...', 'John', 'Smith', @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_RegisteredUsers_Insert (
    IN  p_username      VARCHAR(50),
    IN  p_password_hash VARCHAR(255),
    IN  p_first_name    VARCHAR(50),
    IN  p_last_name     VARCHAR(50),
    OUT p_new_id         INT UNSIGNED,
    OUT p_result_msg     VARCHAR(100)
)
BEGIN
    -- duplicate key (username_UNIQUE)
    DECLARE EXIT HANDLER FOR 1062
BEGIN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error (1062): on insert, the username already exists';
END;

INSERT INTO RegisteredUsers (username, password_hash, first_name, last_name)
VALUES (p_username, p_password_hash, p_first_name, p_last_name);

SET p_new_id = LAST_INSERT_ID();
    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_AccountTypes_Insert('Administrator', 'Full read/write access to all system resources', @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_AccountTypes_Insert (
    IN  p_type_description       VARCHAR(45),
    IN  p_permission_description TEXT,
    OUT p_new_id                 INT,
    OUT p_result_msg             VARCHAR(100)
)
BEGIN
    -- duplicate key (type_description_UNIQUE)
    DECLARE EXIT HANDLER FOR 1062
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error (1062): on insert, type_description already exists';
        END;

    INSERT INTO AccountTypes (type_description, permission_description)
    VALUES (p_type_description, p_permission_description);

    SET p_new_id = LAST_INSERT_ID();
    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_UserAccounts_Insert(1, 2, NULL, @new_id, @msg);  -- NULL timestamp -> defaults to NOW()
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_UserAccounts_Insert (
    IN  p_registered_user_id INT UNSIGNED,
    IN  p_account_type_id    INT,
    IN  p_record_timestamp   DATETIME,
    OUT p_new_id              INT UNSIGNED,
    OUT p_result_msg          VARCHAR(100)
)
BEGIN
    -- FK constraint failure
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error (1452): on insert, invalid registered_user_id or account_type_id';
        END;

    INSERT INTO UserAccounts (record_timestamp, FK_USERACCOUNT_REGISTERED_USER_ID, FK_USERACCOUNTS_ACCOUNT_TYPE_ID)
    VALUES (IFNULL(p_record_timestamp, NOW()), p_registered_user_id, p_account_type_id);

    SET p_new_id = LAST_INSERT_ID();
    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaType_Insert('Video', 'MP4, MOV, and AVI video files', @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_MediaType_Insert (
    IN  p_media_type_name        VARCHAR(50),
    IN  p_media_type_description TEXT,
    OUT p_new_id                  INT UNSIGNED,
    OUT p_result_msg              VARCHAR(100)
)
BEGIN
    -- duplicate key (media_type_name_UNIQUE)
    DECLARE EXIT HANDLER FOR 1062
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error (1062): on insert, media_type_name already exists';
        END;

    INSERT INTO MediaType (media_type_name, media_type_description)
    VALUES (p_media_type_name, p_media_type_description);

    SET p_new_id = LAST_INSERT_ID();
    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaVolumeSystemClasses_Insert(100, NULL, 1, 'Root Volume', '2026-07-12 12:00:00', @msg);
-- SELECT @msg;

CREATE PROCEDURE sp_MediaVolumeSystemClasses_Insert (
    IN  p_class_id         INT UNSIGNED,
    IN  p_parent_class_id  INT,
    IN  p_class_number     INT,
    IN  p_class_name       VARCHAR(45),
    IN  p_record_timestamp VARCHAR(45),
    OUT p_result_msg       VARCHAR(100)
)
BEGIN
    -- duplicate key (class_id or class_number)
    DECLARE EXIT HANDLER FOR 1062
        BEGIN
            SET p_result_msg = 'Error (1062): on insert, class_id or class_number already exists';
        END;

    INSERT INTO MediaVolumeSystemClasses (class_id, parent_class_id, class_number, class_name, record_timestamp)
    VALUES (p_class_id, p_parent_class_id, p_class_number, p_class_name, p_record_timestamp);

    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaVolumeSystemDecimals_Insert(1.000, 'General Works', 'Encyclopedias, bibliographies', NULL, 100, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_MediaVolumeSystemDecimals_Insert (
    IN  p_decimal_value       DECIMAL UNSIGNED,
    IN  p_topic               VARCHAR(60),
    IN  p_subject_description TEXT,
    IN  p_record_timestamp    DATETIME,
    IN  p_class_id            INT UNSIGNED,
    OUT p_new_id               INT UNSIGNED,
    OUT p_result_msg           VARCHAR(100)
)
BEGIN
    -- duplicate key (decimal_id or decimal_value)
    DECLARE EXIT HANDLER FOR 1062
    end $$
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error (1062): on insert, decimal_value already exists';
        END;

    -- FK constraint failure
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error (1452): on insert, invalid class_id';
        END;

    INSERT INTO MediaVolumeSystemDecimals (decimal_value, topic, subject_description, record_timestamp, FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID)
    VALUES (p_decimal_value, p_topic, p_subject_description, IFNULL(p_record_timestamp, NOW()), p_class_id);

    SET p_new_id = LAST_INSERT_ID();
    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_ContentProviderChannels_Insert('Tech Reviews Daily', 'Weekly tech product reviews', NULL, NULL, 1, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_ContentProviderChannels_Insert (
    IN  p_channel_name        VARCHAR(100),
    IN  p_channel_description TEXT,
    IN  p_creation_date       DATE,
    IN  p_record_timestamp    DATETIME,
    IN  p_user_account_id     INT UNSIGNED,
    OUT p_new_id               INT UNSIGNED,
    OUT p_result_msg           VARCHAR(100)
)
BEGIN
    -- duplicate key (channel_name_UNIQUE)
    DECLARE EXIT HANDLER FOR 1062
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error (1062): on insert, channel_name already exists';
        END;

    -- FK constraint failure
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error (1452): on insert, invalid user_account_id';
        END;

    INSERT INTO ContentProviderChannels (channel_name, channel_description, creation_date, record_timestamp, FK_CONTENTPROVIDERCHANNEL_USER_ACCOUNT_ID)
    VALUES (p_channel_name, p_channel_description, IFNULL(p_creation_date, CURDATE()), IFNULL(p_record_timestamp, NOW()), p_user_account_id);

    SET p_new_id = LAST_INSERT_ID();
    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaVolumes_Insert(
-- 'Getting Started with Raspberry Pi Clusters',
--     'A walkthrough of building a monitoring stack across 10 nodes',
--     '/media/videos/2026/07/rpi-cluster-intro.mp4',
--     NULL, NULL,
--     1, 1, 1, 1,
--     @new_id, @msg
-- );
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_MediaVolumes_Insert (
    IN  p_media_title       VARCHAR(60),
    IN  p_media_description TEXT,
    IN  p_file_location     VARCHAR(255),
    IN  p_upload_date       DATE,
    IN  p_record_timestamp  DATETIME,
    IN  p_user_account_id   INT UNSIGNED,
    IN  p_media_type_id     INT UNSIGNED,
    IN  p_decimal_id        INT UNSIGNED,
    IN  p_channel_id        INT UNSIGNED,
    OUT p_new_id             INT UNSIGNED,
    OUT p_result_msg         VARCHAR(150)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452  -- FK constraint failure
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: invalid user_account_id, media_type_id, decimal_id, or channel_id';
        END;

    -- Pre-check each FK individually so the caller knows exactly which one failed
    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSEIF NOT EXISTS (SELECT 1 FROM MediaType WHERE media_type_id = p_media_type_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: media_type_id does not exist';
    ELSEIF NOT EXISTS (SELECT 1 FROM MediaVolumeSystemDecimals WHERE decimal_id = p_decimal_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: decimal_id does not exist';
    ELSEIF NOT EXISTS (SELECT 1 FROM ContentProviderChannels WHERE channel_id = p_channel_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: channel_id does not exist';
    ELSE
        INSERT INTO MediaVolumes (media_title, media_description, file_location, upload_date, record_timestamp,
                                  FK_MEDIAVOLUMES_USER_ACCOUNT_ID, FK_MEDIAVOLUMES_MEDIA_TYPE_ID,
                                  FK_MEDIAVOUMES_DECIMAL_ID, FK_MEDIAVOLUMES_CHANNEL_ID)
        VALUES (p_media_title, p_media_description, p_file_location, IFNULL(p_upload_date, CURDATE()),
                IFNULL(p_record_timestamp, NOW()), p_user_account_id, p_media_type_id, p_decimal_id, p_channel_id);

        SET p_new_id = LAST_INSERT_ID();
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_AccountSubscriptions_Insert(NULL, 'active', 1, 1, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_AccountSubscriptions_Insert (
    IN  p_subscription_start_date DATE,
    IN  p_subscription_status     VARCHAR(20),
    IN  p_user_account_id         INT UNSIGNED,
    IN  p_channel_id              INT UNSIGNED,
    OUT p_new_id                   INT UNSIGNED,
    OUT p_result_msg               VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452  -- FK constraint failure
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: invalid user_account_id or channel_id';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSEIF NOT EXISTS (SELECT 1 FROM ContentProviderChannels WHERE channel_id = p_channel_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: channel_id does not exist';
    ELSE
        INSERT INTO AccountSubscriptions (subscription_start_date, subscription_status,
                                          FK_ACCOUNTSUBSCRIPTIONS_USER_ACCOUNT_ID, FK_ACCOUNTSUBSCRIPTIONS_CHANNEL_ID)
        VALUES (IFNULL(p_subscription_start_date, CURDATE()), p_subscription_status, p_user_account_id, p_channel_id);

        SET p_new_id = LAST_INSERT_ID();
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaVolumeRankings_Insert('5', NULL, 1, 1, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_MediaVolumeRankings_Insert (
    IN  p_ranking_value     CHAR(1),
    IN  p_record_timestamp  DATETIME,
    IN  p_user_account_id   INT UNSIGNED,
    IN  p_media_volume_id   INT UNSIGNED,
    OUT p_new_id             INT UNSIGNED,
    OUT p_result_msg         VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452  -- FK constraint failure
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: invalid user_account_id or media_volume_id';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSEIF NOT EXISTS (SELECT 1 FROM MediaVolumes WHERE media_volume_id = p_media_volume_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: media_volume_id does not exist';
    ELSE
        INSERT INTO MediaVolumeRankings (ranking_value, record_timestamp,
                                         MEDIAVOLUMESYSTEMRANKING_USER_ACCOUNT_ID, MEDIAVOLUMESYSTEMRANKINGS_MEDIA_VOLUME_ID)
        VALUES (p_ranking_value, IFNULL(p_record_timestamp, NOW()), p_user_account_id, p_media_volume_id);

        SET p_new_id = LAST_INSERT_ID();
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaVolumeCheckouts_Insert(NULL, '2026-07-26', NULL, 'checked_out', 1, 1, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_MediaVolumeCheckouts_Insert (
    IN  p_checkout_timestamp DATETIME,
    IN  p_due_date           DATE,
    IN  p_late_fee           DECIMAL(6,2) UNSIGNED,
    IN  p_checkout_status    VARCHAR(45),
    IN  p_user_account_id    INT UNSIGNED,
    IN  p_media_volume_id    INT UNSIGNED,
    OUT p_new_id              INT UNSIGNED,
    OUT p_result_msg          VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452  -- FK constraint failure
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: invalid user_account_id or media_volume_id';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSEIF NOT EXISTS (SELECT 1 FROM MediaVolumes WHERE media_volume_id = p_media_volume_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: media_volume_id does not exist';
    ELSE
        INSERT INTO MediaVolumeCheckouts (checkout_timestamp, due_date, late_fee, checkout_status,
                                          MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID, MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID)
        VALUES (IFNULL(p_checkout_timestamp, NOW()), p_due_date, p_late_fee, p_checkout_status,
                p_user_account_id, p_media_volume_id);

        SET p_new_id = LAST_INSERT_ID();
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

--  CALL sp_UserAccountMessages_Insert('Your checkout is due tomorrow', 'reminder', 0, NULL, 1, @new_num, @msg);
-- SELECT @new_num, @msg;

CREATE PROCEDURE sp_UserAccountMessages_Insert (
    IN  p_message_text     TEXT,
    IN  p_message_type     VARCHAR(45),
    IN  p_read_status      TINYINT,
    IN  p_record_timestamp DATETIME,
    IN  p_user_account_id  INT UNSIGNED,
    OUT p_new_message_num   INT,
    OUT p_result_msg        VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452  -- FK constraint failure
        BEGIN
            ROLLBACK;
            SET p_new_message_num = NULL;
            SET p_result_msg = 'Error: invalid user_account_id';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_message_num = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSE
        START TRANSACTION;

        -- Lock this user's existing message rows to prevent a race on the next number
        SELECT COALESCE(MAX(message_num), 0) + 1 INTO p_new_message_num
        FROM UserAccountMessages
        WHERE FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID = p_user_account_id
            FOR UPDATE;

        INSERT INTO UserAccountMessages (message_num, message_text, message_type, read_status,
                                         record_timestamp, FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID)
        VALUES (p_new_message_num, p_message_text, p_message_type, p_read_status,
                IFNULL(p_record_timestamp, NOW()), p_user_account_id);

        COMMIT;
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_UserAccountPayments_Insert('Visa', '<encrypted-or-tokenized-value>', 11, 2029, 1, NULL, 1, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_UserAccountPayments_Insert (
    IN  p_card_type              VARCHAR(45),
    IN  p_encrypted_card_number  VARCHAR(255),
    IN  p_expiration_month       INT,
    IN  p_expiration_year        INT,
    IN  p_is_default             TINYINT(1),
    IN  p_record_timestamp       DATETIME,
    IN  p_user_account_id        INT UNSIGNED,
    OUT p_new_id                  INT,
    OUT p_result_msg              VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            ROLLBACK;
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: invalid user_account_id';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSEIF p_expiration_month < 1 OR p_expiration_month > 12 THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: expiration_month must be between 1 and 12';
    ELSE
        START TRANSACTION;

        -- If this card is being set as default, unset any existing default for this user first
        IF p_is_default = 1 THEN
            UPDATE UserAccountPayments
            SET is_default = 0
            WHERE FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID = p_user_account_id
              AND is_default = 1;
        END IF;

        INSERT INTO UserAccountPayments (card_type, encrypted_card_number, expiration_month, expiration_year,
                                         is_default, record_timestamp, FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID)
        VALUES (p_card_type, p_encrypted_card_number, p_expiration_month, p_expiration_year,
                p_is_default, IFNULL(p_record_timestamp, NOW()), p_user_account_id);

        COMMIT;
        SET p_new_id = LAST_INSERT_ID();
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_AccountPaymentTransactions_Insert(1, 'CONF-2026-0712-9981', NULL, 49.99, @new_txn, @msg);
-- SELECT @new_txn, @msg;

CREATE PROCEDURE sp_AccountPaymentTransactions_Insert (
    IN  p_payment_id          INT UNSIGNED,
    IN  p_confirmation_number VARCHAR(45),
    IN  p_payment_datetime    DATETIME,
    IN  p_payment_amount      DECIMAL(10,2) UNSIGNED,
    OUT p_new_transaction_num  INT,
    OUT p_result_msg           VARCHAR(150)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            ROLLBACK;
            SET p_new_transaction_num = NULL;
            SET p_result_msg = 'Error: invalid payment_id';
        END;

    DECLARE EXIT HANDLER FOR 1062
        BEGIN
            ROLLBACK;
            SET p_new_transaction_num = NULL;
            SET p_result_msg = 'Error: confirmation_number already exists';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccountPayments WHERE payment_id = p_payment_id) THEN
        SET p_new_transaction_num = NULL;
        SET p_result_msg = 'Error: payment_id does not exist in UserAccountPayments';
    ELSE
        START TRANSACTION;

        SELECT COALESCE(MAX(transaction_num), 0) + 1 INTO p_new_transaction_num
        FROM AccountPaymentTransactions
        WHERE payment_id = p_payment_id
            FOR UPDATE;

        INSERT INTO AccountPaymentTransactions (payment_id, transaction_num, confirmation_number,
                                                payment_datetime, payment_amount,
                                                FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID)
        VALUES (p_payment_id, p_new_transaction_num, p_confirmation_number,
                IFNULL(p_payment_datetime, NOW()), p_payment_amount, p_payment_id);

        COMMIT;
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_UserSessions_Insert('a1b2c3d4e5f6...', NULL, DATE_ADD(NOW(), INTERVAL 24 HOUR), 1, @new_num, @msg);
-- SELECT @new_num, @msg;

DELIMITER $$

CREATE PROCEDURE sp_UserSessions_Insert (
    IN  p_session_key            VARCHAR(45),
    IN  p_login_timestamp        DATETIME,
    IN  p_expiration_timestamp   DATETIME,
    IN  p_user_account_id        INT UNSIGNED,
    OUT p_new_session_num         INT,
    OUT p_result_msg              VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            ROLLBACK;
            SET p_new_session_num = NULL;
            SET p_result_msg = 'Error: invalid user_account_id';
        END;

    DECLARE EXIT HANDLER FOR 1062
        BEGIN
            ROLLBACK;
            SET p_new_session_num = NULL;
            SET p_result_msg = 'Error: session_key collision';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_session_num = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSE
        START TRANSACTION;

        SELECT COALESCE(MAX(session_num), 0) + 1 INTO p_new_session_num
        FROM UserSessions
        WHERE FK_USERSESSIONS_USER_ACCOUNT_ID = p_user_account_id
            FOR UPDATE;

        INSERT INTO UserSessions (session_num, session_key, login_timestamp,
                                  expiration_timestamp, FK_USERSESSIONS_USER_ACCOUNT_ID)
        VALUES (p_new_session_num, p_session_key, IFNULL(p_login_timestamp, NOW()),
                p_expiration_timestamp, p_user_account_id);

        COMMIT;
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaVolumeReviews_Insert(4, 'Really solid intro tutorial, well paced.', NULL, 1, 1, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_MediaVolumeReviews_Insert (
    IN  p_rating_number      INT,
    IN  p_review_text        TEXT,
    IN  p_review_timestamp   DATETIME,
    IN  p_user_account_id    INT UNSIGNED,
    IN  p_media_volume_id    INT UNSIGNED,
    OUT p_new_id              INT UNSIGNED,
    OUT p_result_msg          VARCHAR(150)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: invalid user_account_id or media_volume_id';
        END;

    DECLARE EXIT HANDLER FOR 1062
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: this user has already reviewed this media volume';
        END;

    IF NOT EXISTS (SELECT 1 FROM UserAccounts WHERE user_account_id = p_user_account_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: user_account_id does not exist';
    ELSEIF NOT EXISTS (SELECT 1 FROM MediaVolumes WHERE media_volume_id = p_media_volume_id) THEN
        SET p_new_id = NULL;
        SET p_result_msg = 'Error: media_volume_id does not exist';
    ELSE
        INSERT INTO MediaVolumeReviews (rating_number, review_text, review_timestamp,
                                        FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID, FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID)
        VALUES (p_rating_number, p_review_text, IFNULL(p_review_timestamp, NOW()),
                p_user_account_id, p_media_volume_id);

        SET p_new_id = LAST_INSERT_ID();
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaAccessEvents_Insert('stream', NULL, 'success', 1, 1, @new_id, @msg);
-- SELECT @new_id, @msg;

CREATE PROCEDURE sp_MediaAccessEvents_Insert (
    IN  p_access_type      VARCHAR(45),
    IN  p_access_timestamp DATETIME,
    IN  p_access_status    VARCHAR(45),
    IN  p_user_account_id  INT UNSIGNED,
    IN  p_media_volume_id  INT UNSIGNED,
    OUT p_new_id            INT,
    OUT p_result_msg        VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            SET p_new_id = NULL;
            SET p_result_msg = 'Error: invalid user_account_id or media_volume_id';
        END;

    INSERT INTO MediaAccessEvents (access_type, access_timestamp, access_status,
                                   FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID, FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID)
    VALUES (p_access_type, IFNULL(p_access_timestamp, NOW()), p_access_status,
            p_user_account_id, p_media_volume_id);

    SET p_new_id = LAST_INSERT_ID();
    SET p_result_msg = 'Success';
END$$

DELIMITER ;



DELIMITER $$

-- CALL sp_MediaCheckoutNotifications_Insert(NULL, 'Your checkout is due in 2 days', 'pending', NULL, 1, @new_num, @msg);
-- SELECT @new_num, @msg;

CREATE PROCEDURE sp_MediaCheckoutNotifications_Insert (
    IN  p_notification_date    DATE,
    IN  p_notification_message TEXT,
    IN  p_notification_status  VARCHAR(45),
    IN  p_record_timestamp     DATETIME,
    IN  p_checkout_id          INT UNSIGNED,
    OUT p_new_notification_num  INT UNSIGNED,
    OUT p_result_msg            VARCHAR(100)
)
BEGIN
    DECLARE EXIT HANDLER FOR 1452
        BEGIN
            ROLLBACK;
            SET p_new_notification_num = NULL;
            SET p_result_msg = 'Error: invalid checkout_id';
        END;

    IF NOT EXISTS (SELECT 1 FROM MediaVolumeCheckouts WHERE checkout_id = p_checkout_id) THEN
        SET p_new_notification_num = NULL;
        SET p_result_msg = 'Error: checkout_id does not exist';
    ELSE
        START TRANSACTION;

        SELECT COALESCE(MAX(notification_num), 0) + 1 INTO p_new_notification_num
        FROM MediaCheckoutNotifications
        WHERE FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID = p_checkout_id
            FOR UPDATE;

        INSERT INTO MediaCheckoutNotifications (notification_num, notification_date, notification_message,
                                                notification_status, record_timestamp,
                                                FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID)
        VALUES (p_new_notification_num, IFNULL(p_notification_date, CURDATE()), p_notification_message,
                p_notification_status, IFNULL(p_record_timestamp, NOW()), p_checkout_id);

        COMMIT;
        SET p_result_msg = 'Success';
    END IF;
END$$

DELIMITER ;





