-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema digitallib
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `digitallib`;
USE `digitallib` ;
-- -----------------------------------------------------
-- Table `RegisteredUsers`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `RegisteredUsers` ;

CREATE TABLE IF NOT EXISTS `RegisteredUsers` (
  `registered_user_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(50) NOT NULL,
  `password_hash` VARCHAR(255) NOT NULL,
  `first_name` VARCHAR(50) NOT NULL,
  `last_name` VARCHAR(50) NULL,
  PRIMARY KEY (`registered_user_id`),
  UNIQUE INDEX `username_UNIQUE` (`username` ASC) VISIBLE,
  UNIQUE INDEX `registered_user_id_UNIQUE` (`registered_user_id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `AccountTypes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `AccountTypes` ;

CREATE TABLE IF NOT EXISTS `AccountTypes` (
  `account_type_id` INT NOT NULL AUTO_INCREMENT,
  `type_description` VARCHAR(45) NOT NULL,
  `permission_description` TEXT NOT NULL,
  PRIMARY KEY (`account_type_id`),
  UNIQUE INDEX `type_description_UNIQUE` (`type_description` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `UserAccounts`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `UserAccounts` ;

CREATE TABLE IF NOT EXISTS `UserAccounts` (
  `user_account_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `record_timestamp` DATETIME NOT NULL,
  `FK_USERACCOUNT_REGISTERED_USER_ID` INT UNSIGNED NOT NULL,
  `FK_USERACCOUNTS_ACCOUNT_TYPE_ID` INT NOT NULL,
  PRIMARY KEY (`user_account_id`),
  INDEX `fk_UserAccounts_RegisteredUsers_idx` (`FK_USERACCOUNT_REGISTERED_USER_ID` ASC) VISIBLE,
  UNIQUE INDEX `user_account_id_UNIQUE` (`user_account_id` ASC) VISIBLE,
  INDEX `fk_UserAccounts_AccountTypes1_idx` (`FK_USERACCOUNTS_ACCOUNT_TYPE_ID` ASC) VISIBLE,
  CONSTRAINT `fk_UserAccounts_RegisteredUsers`
    FOREIGN KEY (`FK_USERACCOUNT_REGISTERED_USER_ID`)
    REFERENCES `RegisteredUsers` (`registered_user_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_UserAccounts_AccountTypes1`
    FOREIGN KEY (`FK_USERACCOUNTS_ACCOUNT_TYPE_ID`)
    REFERENCES `AccountTypes` (`account_type_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaType`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaType` ;

CREATE TABLE IF NOT EXISTS `MediaType` (
  `media_type_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `media_type_name` VARCHAR(50) NOT NULL,
  `media_type_description` TEXT NULL,
  PRIMARY KEY (`media_type_id`),
  UNIQUE INDEX `media_type_name_UNIQUE` (`media_type_name` ASC) VISIBLE,
  UNIQUE INDEX `media_type_id_UNIQUE` (`media_type_id` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaVolumeSystemClasses`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaVolumeSystemClasses` ;

CREATE TABLE IF NOT EXISTS `MediaVolumeSystemClasses` (
  `class_id` INT UNSIGNED NOT NULL,
  `parent_class_id` INT NULL,
  `class_number` INT NOT NULL,
  `class_name` VARCHAR(45) NOT NULL,
  `record_timestamp` VARCHAR(45) NOT NULL,
  PRIMARY KEY (`class_id`),
  UNIQUE INDEX `class_id_UNIQUE` (`class_id` ASC) VISIBLE,
  UNIQUE INDEX `class_number_UNIQUE` (`class_number` ASC) VISIBLE)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaVolumeSystemDecimals`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaVolumeSystemDecimals` ;

CREATE TABLE IF NOT EXISTS `MediaVolumeSystemDecimals` (
  `decimal_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `decimal_value` DECIMAL UNSIGNED NOT NULL,
  `topic` VARCHAR(60) NOT NULL,
  `subject_description` TEXT NULL,
  `record_timestamp` DATETIME NOT NULL,
  `FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`decimal_id`),
  UNIQUE INDEX `decimal_id_UNIQUE` (`decimal_id` ASC) VISIBLE,
  UNIQUE INDEX `decimal_value_UNIQUE` (`decimal_value` ASC) VISIBLE,
  INDEX `fk_MediaVolumeSystemDecimals_MediaVolumeSystemClasses1_idx` (`FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID` ASC) VISIBLE,
  CONSTRAINT `fk_MediaVolumeSystemDecimals_MediaVolumeSystemClasses1`
    FOREIGN KEY (`FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID`)
    REFERENCES `MediaVolumeSystemClasses` (`class_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `ContentProviderChannels`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `ContentProviderChannels` ;

CREATE TABLE IF NOT EXISTS `ContentProviderChannels` (
  `channel_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `channel_name` VARCHAR(100) NOT NULL,
  `channel_description` TEXT NULL,
  `creation_date` DATE NOT NULL,
  `record_timestamp` DATETIME NOT NULL,
  `FK_CONTENTPROVIDERCHANNEL_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`channel_id`),
  UNIQUE INDEX `channel_name_UNIQUE` (`channel_name` ASC) VISIBLE,
  INDEX `fk_ContentProviderChannel_UserAccounts2_idx` (`FK_CONTENTPROVIDERCHANNEL_USER_ACCOUNT_ID` ASC) VISIBLE,
  CONSTRAINT `fk_ContentProviderChannel_UserAccounts2`
    FOREIGN KEY (`FK_CONTENTPROVIDERCHANNEL_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaVolumes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaVolumes` ;

CREATE TABLE IF NOT EXISTS `MediaVolumes` (
  `media_volume_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `media_title` VARCHAR(60) NOT NULL,
  `media_description` TEXT NULL,
  `file_location` VARCHAR(255) NOT NULL,
  `upload_date` DATE NOT NULL,
  `record_timestamp` DATETIME NOT NULL,
  `FK_MEDIAVOLUMES_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  `FK_MEDIAVOLUMES_MEDIA_TYPE_ID` INT UNSIGNED NOT NULL,
  `FK_MEDIAVOUMES_DECIMAL_ID` INT UNSIGNED NOT NULL,
  `FK_MEDIAVOLUMES_CHANNEL_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`media_volume_id`),
  INDEX `fk_MediaVolumes_UserAccounts1_idx` (`FK_MEDIAVOLUMES_USER_ACCOUNT_ID` ASC) VISIBLE,
  INDEX `fk_MediaVolumes_MediaType1_idx` (`FK_MEDIAVOLUMES_MEDIA_TYPE_ID` ASC) VISIBLE,
  UNIQUE INDEX `media_volume_id_UNIQUE` (`media_volume_id` ASC) VISIBLE,
  INDEX `fk_MediaVolumes_MediaVolumeSystemDecimals1_idx` (`FK_MEDIAVOUMES_DECIMAL_ID` ASC) VISIBLE,
  INDEX `fk_MediaVolumes_ContentProviderChannels1_idx` (`FK_MEDIAVOLUMES_CHANNEL_ID` ASC) VISIBLE,
  CONSTRAINT `fk_MediaVolumes_UserAccounts1`
    FOREIGN KEY (`FK_MEDIAVOLUMES_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MediaVolumes_MediaType1`
    FOREIGN KEY (`FK_MEDIAVOLUMES_MEDIA_TYPE_ID`)
    REFERENCES `MediaType` (`media_type_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MediaVolumes_MediaVolumeSystemDecimals1`
    FOREIGN KEY (`FK_MEDIAVOUMES_DECIMAL_ID`)
    REFERENCES `MediaVolumeSystemDecimals` (`decimal_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MediaVolumes_ContentProviderChannels1`
    FOREIGN KEY (`FK_MEDIAVOLUMES_CHANNEL_ID`)
    REFERENCES `ContentProviderChannels` (`channel_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `AccountSubscriptions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `AccountSubscriptions` ;

CREATE TABLE IF NOT EXISTS `AccountSubscriptions` (
  `account_subscription_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `subscription_start_date` DATE NOT NULL,
  `subscription_status` VARCHAR(20) NULL,
  `FK_ACCOUNTSUBSCRIPTIONS_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  `FK_ACCOUNTSUBSCRIPTIONS_CHANNEL_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`account_subscription_id`),
  INDEX `fk_AccountSubscriptions_UserAccounts1_idx` (`FK_ACCOUNTSUBSCRIPTIONS_USER_ACCOUNT_ID` ASC) VISIBLE,
  INDEX `fk_AccountSubscriptions_ContentProviderChannel1_idx` (`FK_ACCOUNTSUBSCRIPTIONS_CHANNEL_ID` ASC) VISIBLE,
  CONSTRAINT `fk_AccountSubscriptions_UserAccounts1`
    FOREIGN KEY (`FK_ACCOUNTSUBSCRIPTIONS_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_AccountSubscriptions_ContentProviderChannel1`
    FOREIGN KEY (`FK_ACCOUNTSUBSCRIPTIONS_CHANNEL_ID`)
    REFERENCES `ContentProviderChannels` (`channel_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaVolumeRankings`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaVolumeRankings` ;

CREATE TABLE IF NOT EXISTS `MediaVolumeRankings` (
  `ranking_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `ranking_value` CHAR NOT NULL,
  `record_timestamp` DATETIME NOT NULL,
  `MEDIAVOLUMESYSTEMRANKING_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  `MEDIAVOLUMESYSTEMRANKINGS_MEDIA_VOLUME_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`ranking_id`),
  INDEX `fk_MediaVolumeRankings_UserAccounts1_idx` (`MEDIAVOLUMESYSTEMRANKING_USER_ACCOUNT_ID` ASC) VISIBLE,
  INDEX `fk_MediaVolumeRankings_MediaVolumes1_idx` (`MEDIAVOLUMESYSTEMRANKINGS_MEDIA_VOLUME_ID` ASC) VISIBLE,
  CONSTRAINT `fk_MediaVolumeRankings_UserAccounts1`
    FOREIGN KEY (`MEDIAVOLUMESYSTEMRANKING_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MediaVolumeRankings_MediaVolumes1`
    FOREIGN KEY (`MEDIAVOLUMESYSTEMRANKINGS_MEDIA_VOLUME_ID`)
    REFERENCES `MediaVolumes` (`media_volume_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaVolumeCheckouts`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaVolumeCheckouts` ;

CREATE TABLE IF NOT EXISTS `MediaVolumeCheckouts` (
  `checkout_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `checkout_timestamp` DATETIME NOT NULL,
  `due_date` DATE NOT NULL,
  `late_fee` DECIMAL NULL,
  `checkout_status` VARCHAR(45) NOT NULL,
  `MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  `MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`checkout_id`),
  UNIQUE INDEX `checkout_id_UNIQUE` (`checkout_id` ASC) VISIBLE,
  INDEX `fk_MediaVolumeCheckouts_UserAccounts1_idx` (`MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID` ASC) VISIBLE,
  INDEX `fk_MediaVolumeCheckouts_MediaVolumes1_idx` (`MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID` ASC) VISIBLE,
  CONSTRAINT `fk_MediaVolumeCheckouts_UserAccounts1`
    FOREIGN KEY (`MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MediaVolumeCheckouts_MediaVolumes1`
    FOREIGN KEY (`MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID`)
    REFERENCES `MediaVolumes` (`media_volume_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `UserAccountMessages`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `UserAccountMessages` ;

CREATE TABLE IF NOT EXISTS `UserAccountMessages` (
  `message_num` INT NOT NULL,
  `message_text` TEXT NOT NULL,
  `message_type` VARCHAR(45) NOT NULL,
  `read_status` TINYINT NOT NULL,
  `record_timestamp` DATETIME NOT NULL,
  `FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`message_num`, `FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID`),
  INDEX `fk_UserAccountMessages_UserAccounts1_idx` (`FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID` ASC) VISIBLE,
  CONSTRAINT `fk_UserAccountMessages_UserAccounts1`
    FOREIGN KEY (`FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `UserAccountPayments`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `UserAccountPayments` ;

CREATE TABLE IF NOT EXISTS `UserAccountPayments` (
  `payment_id` INT NOT NULL AUTO_INCREMENT,
  `card_type` VARCHAR(45) NOT NULL,
  `encrypted_card_number` VARCHAR(255) NOT NULL,
  `expiration_month` INT NOT NULL,
  `expiration_year` INT NOT NULL,
  `is_default` TINYINT(1) NOT NULL,
  `record_timestamp` DATETIME NOT NULL,
  `FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`payment_id`),
  INDEX `fk_UserAccountPayments_UserAccounts1_idx` (`FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID` ASC) VISIBLE,
  CONSTRAINT `fk_UserAccountPayments_UserAccounts1`
    FOREIGN KEY (`FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `AccountPaymentTransactions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `AccountPaymentTransactions` ;

CREATE TABLE IF NOT EXISTS `AccountPaymentTransactions` (
  `payment_id` INT UNSIGNED NOT NULL,
  `transaction_num` INT NOT NULL,
  `confirmation_number` VARCHAR(45) NOT NULL,
  `payment_datetime` DATETIME NOT NULL,
  `payment_amount` DECIMAL NOT NULL,
  `FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID` INT NOT NULL,
  PRIMARY KEY (`payment_id`, `transaction_num`, `FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID`),
  UNIQUE INDEX `confirmation_number_UNIQUE` (`confirmation_number` ASC) VISIBLE,
  INDEX `fk_AccountPaymentTransactions_UserAccountPayments1_idx` (`FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID` ASC) VISIBLE,
  CONSTRAINT `fk_AccountPaymentTransactions_UserAccountPayments1`
    FOREIGN KEY (`FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID`)
    REFERENCES `UserAccountPayments` (`payment_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `UserSessions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `UserSessions` ;

CREATE TABLE IF NOT EXISTS `UserSessions` (
  `session_num` INT NOT NULL,
  `session_key` VARCHAR(45) NOT NULL,
  `login_timestamp` DATETIME NOT NULL,
  `logout_timestamp` DATETIME NULL,
  `expiration_timestamp` DATETIME NOT NULL,
  `FK_USERSESSIONS_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`session_num`, `FK_USERSESSIONS_USER_ACCOUNT_ID`),
  UNIQUE INDEX `session_key_UNIQUE` (`session_key` ASC) VISIBLE,
  INDEX `fk_UserSessions_UserAccounts1_idx` (`FK_USERSESSIONS_USER_ACCOUNT_ID` ASC) VISIBLE,
  CONSTRAINT `fk_UserSessions_UserAccounts1`
    FOREIGN KEY (`FK_USERSESSIONS_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaVolumeReviews`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaVolumeReviews` ;

CREATE TABLE IF NOT EXISTS `MediaVolumeReviews` (
  `review_id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `rating_number` INT NOT NULL,
  `review_text` TEXT NULL,
  `review_timestamp` DATETIME NOT NULL,
  `FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  `FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`review_id`),
  INDEX `fk_MediaVolumeReviews_UserAccounts1_idx` (`FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID` ASC) VISIBLE,
  INDEX `fk_MediaVolumeReviews_MediaVolumes1_idx` (`FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID` ASC) VISIBLE,
  UNIQUE INDEX `FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID_UNIQUE` (`FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID` ASC) VISIBLE,
  UNIQUE INDEX `FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID_UNIQUE` (`FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID` ASC) VISIBLE,
  CONSTRAINT `fk_MediaVolumeReviews_UserAccounts1`
    FOREIGN KEY (`FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MediaVolumeReviews_MediaVolumes1`
    FOREIGN KEY (`FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID`)
    REFERENCES `MediaVolumes` (`media_volume_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaAccessEvents`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaAccessEvents` ;

CREATE TABLE IF NOT EXISTS `MediaAccessEvents` (
  `access_event_id` INT NOT NULL AUTO_INCREMENT,
  `access_type` VARCHAR(45) NOT NULL,
  `access_timestamp` DATETIME NOT NULL,
  `access_status` VARCHAR(45) NOT NULL,
  `FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID` INT UNSIGNED NOT NULL,
  `FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`access_event_id`),
  INDEX `fk_MediaAccessEvents_UserAccounts1_idx` (`FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID` ASC) VISIBLE,
  INDEX `fk_MediaAccessEvents_MediaVolumes1_idx` (`FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID` ASC) VISIBLE,
  CONSTRAINT `fk_MediaAccessEvents_UserAccounts1`
    FOREIGN KEY (`FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID`)
    REFERENCES `UserAccounts` (`user_account_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION,
  CONSTRAINT `fk_MediaAccessEvents_MediaVolumes1`
    FOREIGN KEY (`FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID`)
    REFERENCES `MediaVolumes` (`media_volume_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


-- -----------------------------------------------------
-- Table `MediaCheckoutNotifications`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `MediaCheckoutNotifications` ;

CREATE TABLE IF NOT EXISTS `MediaCheckoutNotifications` (
  `notification_num` INT UNSIGNED NOT NULL,
  `notification_date` DATE NOT NULL,
  `notification_message` TEXT NOT NULL,
  `notification_status` VARCHAR(45) NOT NULL,
  `record_timestamp` DATETIME NOT NULL,
  `FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`notification_num`, `FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID`),
  INDEX `fk_MediaCheckoutNotifications_MediaVolumeCheckouts1_idx` (`FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID` ASC) VISIBLE,
  CONSTRAINT `fk_MediaCheckoutNotifications_MediaVolumeCheckouts1`
    FOREIGN KEY (`FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID`)
    REFERENCES `MediaVolumeCheckouts` (`checkout_id`)
    ON DELETE NO ACTION
    ON UPDATE NO ACTION)
ENGINE = InnoDB;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
