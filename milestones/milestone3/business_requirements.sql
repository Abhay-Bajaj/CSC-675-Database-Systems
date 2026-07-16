
DELIMITER $$

DROP PROCEDURE IF EXISTS CHECK_MEDIA_VOLUME_CHECKOUT $$

CREATE PROCEDURE CHECK_MEDIA_VOLUME_CHECKOUT(
	IN check_user_account_id INT,
    IN check_media_volume_id INT,
    IN check_checkout_status VARCHAR(55),
    IN check_checkout_timestamp DATETIME,
    IN check_due_date DATETIME
)

BEGIN

	IF check_due_date <= check_checkout_timestamp THEN
		SIGNAL SQLSTATE '45000';
	END IF;
    
    IF check_checkout_status = 'ACTIVE' THEN
		IF EXISTS(
			SELECT * FROM MediaVolumeCheckouts
			WHERE MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID = check_user_account_id
			AND MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID = check_media_volume_id
			AND checkout_status IN ('ACTIVE', 'OVERDUE')
		) THEN
			SIGNAL SQLSTATE '45000';
		END IF;
	END IF;

END $$

DROP TRIGGER IF EXISTS BEFORE_CHECKOUT_INSERT $$

CREATE TRIGGER BEFORE_CHECKOUT_INSERT
BEFORE INSERT ON MediaVolumeCheckouts
FOR EACH ROW
BEGIN

    CALL CHECK_MEDIA_VOLUME_CHECKOUT(
        NEW.MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID,
        NEW.MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID,
        NEW.checkout_status,
        NEW.checkout_timestamp,
        NEW.due_date
    );

END $$

DROP PROCEDURE IF EXISTS NOTIFY_OVERDUE_CHECKOUTS $$

CREATE PROCEDURE NOTIFY_OVERDUE_CHECKOUTS()
BEGIN
	INSERT INTO MediaCheckoutNotifications (
        notification_date,
        notification_mesage,
        notification_status,
        record_timestamp,
        FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID
    )
    SELECT CURRENT_DATE, 'Checkout overdue, late fee applied.', 'UNREAD', NOW(), checkout_id
    FROM MediaVolumeCheckouts
    WHERE checkout_status = 'ACTIVE'
	AND due_date < CURRENT_DATE;
    
    UPDATE MediaVolumeCheckouts
    SET checkout_status = 'OVERDUE', late_fee = 5.00
    WHERE checkout_status = 'ACTIVE'
	AND due_date < CURRENT_DATE;
    
END $$

DROP EVENT IF EXISTS OVERDUE_CHECK $$

CREATE EVENT OVERDUE_CHECK
ON SCHEDULE EVERY 1 DAY
DO
BEGIN
    CALL NOTIFY_OVERDUE_CHECKOUTS();
END $$

DROP PROCEDURE IF EXISTS CHECK_MEDIA_REVIEW $$

CREATE PROCEDURE CHECK_MEDIA_REVIEW(
    IN check_user_account_id INT,
    IN check_media_volume_id INT,
    IN check_rating_number INT,
    IN check_review_id INT
)

BEGIN
	IF check_rating_number < 1 OR check_rating_number > 5 THEN
		SIGNAL SQLSTATE '45000';
	END IF;
    
	IF EXISTS (
        SELECT * FROM MediaVolumeReviews
        WHERE FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID = check_user_account_id
		AND FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID = check_media_volume_id
		AND (check_review_id IS NULL
		OR review_id != check_review_id)
        ) THEN
			SIGNAL SQLSTATE '45000';
	END IF;
    
    IF NOT EXISTS (
        SELECT * FROM MediaVolumeCheckouts
        WHERE MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID = check_user_account_id
		AND MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID = check_media_volume_id) THEN
        SIGNAL SQLSTATE '45000';
	END IF;
    
END $$
    
DROP TRIGGER IF EXISTS BEFORE_REVIEW_INSERT $$
    
CREATE TRIGGER BEFORE_REVIEW_INSERT
BEFORE INSERT ON MediaVolumeReviews
FOR EACH ROW
BEGIN

    CALL CHECK_MEDIA_REVIEW(
        NEW.FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID,
        NEW.FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID,
        NEW.rating_number,
        NULL
    );

END $$

DROP TRIGGER IF EXISTS BEFORE_REVIEW_UPDATE $$

CREATE TRIGGER BEFORE_REVIEW_UPDATE
BEFORE UPDATE ON MediaVolumeReviews
FOR EACH ROW
BEGIN

    CALL CHECK_MEDIA_REVIEW(
        NEW.FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID,
        NEW.FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID,
        NEW.rating_number,
        NEW.review_id
    );

END $$


DELIMITER ;



