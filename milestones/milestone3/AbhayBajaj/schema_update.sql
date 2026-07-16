-- -----------------------------------------------------
-- Table `MediaUploadTransactions`
-- I need to add this to the main schema_sql to meet my
-- business requirements.
-- -----------------------------------------------------

DROP TABLE IF EXISTS `MediaUploadTransactions`;

CREATE TABLE IF NOT EXISTS `MediaUploadTransactions` (
    `upload_transaction_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `upload_timestamp` DATETIME NOT NULL,
    `upload_status` VARCHAR(45) NOT NULL,
    `record_timestamp` DATETIME NOT NULL,
    `FK_MEDIAUPLOADTRANSACTIONS_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
    `FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID` INT UNSIGNED NOT NULL,

    PRIMARY KEY (`upload_transaction_id`),

    UNIQUE INDEX `media_upload_volume_UNIQUE`
        (`FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID` ASC) VISIBLE,

    INDEX `fk_MediaUploadTransactions_UserAccounts_idx`
        (`FK_MEDIAUPLOADTRANSACTIONS_USER_ACCOUNT_ID` ASC) VISIBLE,

    INDEX `fk_MediaUploadTransactions_MediaVolumes_idx`
        (`FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID` ASC) VISIBLE,

    CONSTRAINT `fk_MediaUploadTransactions_UserAccounts`
        FOREIGN KEY (`FK_MEDIAUPLOADTRANSACTIONS_USER_ACCOUNT_ID`)
        REFERENCES `UserAccounts` (`user_account_id`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION,

    CONSTRAINT `fk_MediaUploadTransactions_MediaVolumes`
        FOREIGN KEY (`FK_MEDIAUPLOADTRANSACTIONS_MEDIA_VOLUME_ID`)
        REFERENCES `MediaVolumes` (`media_volume_id`)
        ON DELETE NO ACTION
        ON UPDATE NO ACTION

)
ENGINE = InnoDB;