-- =========================================================
-- Milestone 3 - Phase 2 Implementation
-- Owner: Kashif Zada
-- Requirements 9-11
-- =========================================================

USE digitallib;

CREATE TABLE MediaTypeDefaultDecimals (
    media_type_id INT UNSIGNED NOT NULL,
    default_decimal_id INT UNSIGNED NOT NULL,
    PRIMARY KEY (media_type_id),
    CONSTRAINT fk_MediaTypeDefaultDecimals_MediaType1
        FOREIGN KEY (media_type_id)
        REFERENCES MediaType (media_type_id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,
    CONSTRAINT fk_MediaTypeDefaultDecimals_MediaVolumeSystemDecimals1
        FOREIGN KEY (default_decimal_id)
        REFERENCES MediaVolumeSystemDecimals (decimal_id)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION
) ENGINE = InnoDB;

DELIMITER //

-- =========================================================
-- Requirement 11:
-- Auto-Assign a Default Classification on Upload
-- =========================================================

CREATE FUNCTION get_default_decimal_for_type(
    p_media_type_id INT UNSIGNED
)
RETURNS INT UNSIGNED
DETERMINISTIC
READS SQL DATA
BEGIN
    DECLARE v_decimal_id INT UNSIGNED DEFAULT NULL;

    SELECT default_decimal_id
    INTO v_decimal_id
    FROM MediaTypeDefaultDecimals
    WHERE media_type_id = p_media_type_id
    LIMIT 1;

    RETURN v_decimal_id;
END//

CREATE TRIGGER before_mediavolumes_insert_r11
BEFORE INSERT ON MediaVolumes
FOR EACH ROW
BEGIN
    IF NEW.FK_MEDIAVOLUMES_DECIMAL_ID IS NULL THEN
        SET NEW.FK_MEDIAVOLUMES_DECIMAL_ID =
            get_default_decimal_for_type(NEW.FK_MEDIAVOLUMES_MEDIA_TYPE_ID);
    END IF;
END//

-- =========================================================
-- Requirement 9:
-- Prevent Duplicate Media Uploads From the Same User
-- =========================================================

CREATE PROCEDURE validate_unique_media_title(
    IN p_user_account_id INT UNSIGNED,
    IN p_media_title VARCHAR(60),
    IN p_media_volume_id INT UNSIGNED
)
BEGIN
    IF EXISTS (
        SELECT 1
        FROM MediaVolumes
        WHERE FK_MEDIAVOLUMES_USER_ACCOUNT_ID = p_user_account_id
          AND LOWER(TRIM(media_title)) = LOWER(TRIM(p_media_title))
          AND (
                p_media_volume_id IS NULL
                OR media_volume_id <> p_media_volume_id
              )
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'This user account already has a media volume with a matching title';
    END IF;
END//

CREATE TRIGGER before_mediavolumes_insert_r9
BEFORE INSERT ON MediaVolumes
FOR EACH ROW
FOLLOWS before_mediavolumes_insert_r11
BEGIN
    CALL validate_unique_media_title(
        NEW.FK_MEDIAVOLUMES_USER_ACCOUNT_ID,
        NEW.media_title,
        NULL
    );
END//

CREATE TRIGGER before_mediavolumes_update_r9
BEFORE UPDATE ON MediaVolumes
FOR EACH ROW
BEGIN
    CALL validate_unique_media_title(
        NEW.FK_MEDIAVOLUMES_USER_ACCOUNT_ID,
        NEW.media_title,
        NEW.media_volume_id
    );
END//

-- =========================================================
-- Requirement 10:
-- Require a Valid Media Type and Classification Before a
-- Media Volume Can Be Saved
-- =========================================================

CREATE PROCEDURE validate_media_classification(
    IN p_media_type_id INT UNSIGNED,
    IN p_decimal_id INT UNSIGNED
)
BEGIN
    IF p_media_type_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Media volume must have a media type before it can be saved';
    END IF;

    IF p_decimal_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Media volume must have a decimal classification before it can be saved';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM MediaType
        WHERE media_type_id = p_media_type_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Media volume references a media type that does not exist';
    END IF;

    IF NOT EXISTS (
        SELECT 1
        FROM MediaVolumeSystemDecimals
        WHERE decimal_id = p_decimal_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Media volume references a decimal classification that does not exist';
    END IF;
END//

CREATE TRIGGER before_mediavolumes_insert_r10
BEFORE INSERT ON MediaVolumes
FOR EACH ROW
FOLLOWS before_mediavolumes_insert_r9
BEGIN
    CALL validate_media_classification(
        NEW.FK_MEDIAVOLUMES_MEDIA_TYPE_ID,
        NEW.FK_MEDIAVOLUMES_DECIMAL_ID
    );
END//

CREATE TRIGGER before_mediavolumes_update_r10
BEFORE UPDATE ON MediaVolumes
FOR EACH ROW
FOLLOWS before_mediavolumes_update_r9
BEGIN
    CALL validate_media_classification(
        NEW.FK_MEDIAVOLUMES_MEDIA_TYPE_ID,
        NEW.FK_MEDIAVOLUMES_DECIMAL_ID
    );
END//

DELIMITER ;