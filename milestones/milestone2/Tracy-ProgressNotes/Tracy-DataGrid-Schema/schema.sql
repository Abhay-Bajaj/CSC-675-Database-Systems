-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema medialibrarysystem
-- -----------------------------------------------------
DROP SCHEMA IF EXISTS `medialibrarysystem` ;

-- -----------------------------------------------------
-- Schema medialibrarysystem
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `medialibrarysystem` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `medialibrarysystem` ;

-- -----------------------------------------------------
-- Table `accounttypepermissions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `accounttypepermissions` ;

CREATE TABLE IF NOT EXISTS `accounttypepermissions` (
  `acctype_perm_code` CHAR(4) NOT NULL,
  `acctype_perm_desc` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`acctype_perm_code`),
  UNIQUE INDEX `uq_typedesc_AccountTypePermissions` (`acctype_perm_desc` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `accounttypes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `accounttypes` ;

CREATE TABLE IF NOT EXISTS `accounttypes` (
  `acctype_code` CHAR(3) NOT NULL,
  `acctype_perm_code` CHAR(4) NOT NULL,
  `typedesc` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`acctype_code`),
  UNIQUE INDEX `uq_typedesc_AccountType` (`typedesc` ASC) VISIBLE,
  INDEX `fk_acctype_perm_code_AccountTypes` (`acctype_perm_code` ASC) VISIBLE,
  CONSTRAINT `fk_acctype_perm_code_AccountTypes`
    FOREIGN KEY (`acctype_perm_code`)
    REFERENCES `accounttypepermissions` (`acctype_perm_code`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `addressstatecities`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `addressstatecities` ;

CREATE TABLE IF NOT EXISTS `addressstatecities` (
  `statecity_recid` INT UNSIGNED NOT NULL,
  `addr_state` CHAR(2) NOT NULL,
  `addr_city` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`statecity_recid`),
  UNIQUE INDEX `reguser_state_AddressStateCities` (`addr_state` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `contentproviderchannels`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `contentproviderchannels` ;

CREATE TABLE IF NOT EXISTS `contentproviderchannels` (
  `channel_recid` INT UNSIGNED NOT NULL,
  `owner_useracc_recid` INT UNSIGNED NOT NULL,
  `channel_name` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`channel_recid`),
  UNIQUE INDEX `channel_name_ContentProviderChannels` (`channel_name` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `contentproviderchanneldescriptions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `contentproviderchanneldescriptions` ;

CREATE TABLE IF NOT EXISTS `contentproviderchanneldescriptions` (
  `channel_desc_recid` INT UNSIGNED NOT NULL,
  `channel_recid` INT UNSIGNED NOT NULL,
  `channel_desc` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`channel_desc_recid`),
  UNIQUE INDEX `uq_channel_recid_ContentProviderChannelDescriptions` (`channel_recid` ASC) VISIBLE,
  CONSTRAINT `fk_channel_recid_ContentProviderChannelDescriptions`
    FOREIGN KEY (`channel_recid`)
    REFERENCES `contentproviderchannels` (`channel_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediatypesimages`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediatypesimages` ;

CREATE TABLE IF NOT EXISTS `mediatypesimages` (
  `medtype_image_recid` INT UNSIGNED NOT NULL,
  `medtype_code` CHAR(4) NOT NULL,
  `media_image_filepath` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`medtype_image_recid`),
  UNIQUE INDEX `uq_medtype_code_MediaTypesImages` (`medtype_code` ASC) VISIBLE,
  UNIQUE INDEX `uq_media_image_filepath_MediaTypesImages` (`media_image_filepath` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediatypesplayers`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediatypesplayers` ;

CREATE TABLE IF NOT EXISTS `mediatypesplayers` (
  `medtype_player_recid` INT UNSIGNED NOT NULL,
  `medtype_code` CHAR(4) NOT NULL,
  `media_player` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`medtype_player_recid`),
  UNIQUE INDEX `uq_medtype_code_MediaTypesPlayers` (`medtype_code` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediatypes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediatypes` ;

CREATE TABLE IF NOT EXISTS `mediatypes` (
  `medtype_code` CHAR(4) NOT NULL,
  `mediatype` VARCHAR(255) NOT NULL,
  `medtype_player_recid` INT UNSIGNED NOT NULL,
  `medtype_image_recid` INT UNSIGNED NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`medtype_code`),
  UNIQUE INDEX `uq_mediatype_MediaTypes` (`mediatype` ASC) VISIBLE,
  INDEX `fk_medtype_player_recid_MediaTypes` (`medtype_player_recid` ASC) VISIBLE,
  INDEX `fk_medtype_image_recid_MediaTypes` (`medtype_image_recid` ASC) VISIBLE,
  CONSTRAINT `fk_medtype_image_recid_MediaTypes`
    FOREIGN KEY (`medtype_image_recid`)
    REFERENCES `mediatypesimages` (`medtype_image_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_medtype_player_recid_MediaTypes`
    FOREIGN KEY (`medtype_player_recid`)
    REFERENCES `mediatypesplayers` (`medtype_player_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumes` ;

CREATE TABLE IF NOT EXISTS `mediavolumes` (
  `mediavl_recid` INT UNSIGNED NOT NULL,
  `medtype_code` CHAR(4) NOT NULL,
  `volumename` VARCHAR(50) NOT NULL,
  `volumedesc` VARCHAR(255) NOT NULL,
  `volumefilepath` VARCHAR(255) NOT NULL,
  `volumesizemb` INT UNSIGNED NOT NULL DEFAULT '0',
  `volumeviews` INT UNSIGNED NOT NULL DEFAULT '0',
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediavl_recid`),
  UNIQUE INDEX `uq_volumefilepath_MediaVolumes` (`volumefilepath` ASC) VISIBLE,
  INDEX `fk_medtype_code_MediaVolumes` (`medtype_code` ASC) VISIBLE,
  CONSTRAINT `fk_medtype_code_MediaVolumes`
    FOREIGN KEY (`medtype_code`)
    REFERENCES `mediatypes` (`medtype_code`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `contentproviderchannelmedia`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `contentproviderchannelmedia` ;

CREATE TABLE IF NOT EXISTS `contentproviderchannelmedia` (
  `channel_media_recid` INT UNSIGNED NOT NULL,
  `channel_recid` INT UNSIGNED NOT NULL,
  `mediavl_recid` INT UNSIGNED NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`channel_media_recid`),
  INDEX `fk_channel_recid_ContentProviderChannelMedia` (`channel_recid` ASC) VISIBLE,
  INDEX `fk_mediavl_recid_ContentProviderChannelMedia` (`mediavl_recid` ASC) VISIBLE,
  CONSTRAINT `fk_channel_recid_ContentProviderChannelMedia`
    FOREIGN KEY (`channel_recid`)
    REFERENCES `contentproviderchannels` (`channel_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_mediavl_recid_ContentProviderChannelMedia`
    FOREIGN KEY (`mediavl_recid`)
    REFERENCES `mediavolumes` (`mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `contentproviderchannelmediaviews`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `contentproviderchannelmediaviews` ;

CREATE TABLE IF NOT EXISTS `contentproviderchannelmediaviews` (
  `channel_media_views_recid` INT UNSIGNED NOT NULL,
  `channel_media_recid` INT UNSIGNED NOT NULL,
  `channelmedia_views` INT NOT NULL DEFAULT '0',
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`channel_media_views_recid`),
  UNIQUE INDEX `uq_channel_media_recid_ContentProviderChannelMediaViews` (`channel_media_recid` ASC) VISIBLE,
  CONSTRAINT `fk_channel_media_recid_ContentProviderChannelMediaViews`
    FOREIGN KEY (`channel_media_recid`)
    REFERENCES `contentproviderchannelmedia` (`channel_media_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediaaccesseventcodes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediaaccesseventcodes` ;

CREATE TABLE IF NOT EXISTS `mediaaccesseventcodes` (
  `mediaevent_code` CHAR(3) NOT NULL,
  `mediaevent_desc` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediaevent_code`),
  UNIQUE INDEX `uq_mediaevent_code_MediaAccessEventCodes` (`mediaevent_desc` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediaaccesseventtypes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediaaccesseventtypes` ;

CREATE TABLE IF NOT EXISTS `mediaaccesseventtypes` (
  `mediaevent_code` CHAR(3) NOT NULL,
  `mediaevent_desc` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediaevent_code`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumeuseraccounts`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumeuseraccounts` ;

CREATE TABLE IF NOT EXISTS `mediavolumeuseraccounts` (
  `useracc_mediavl_recid` INT UNSIGNED NOT NULL,
  `mediavl_recid` INT UNSIGNED NOT NULL,
  `useracc_recid` INT UNSIGNED NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`useracc_mediavl_recid`),
  UNIQUE INDEX `uq_mediavl_recid_MediaVolumeUserAccounts` (`mediavl_recid` ASC) VISIBLE,
  CONSTRAINT `fk_mediavl_recid_MediaVolumeUserAccounts`
    FOREIGN KEY (`mediavl_recid`)
    REFERENCES `mediavolumes` (`mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediaaccessevents`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediaaccessevents` ;

CREATE TABLE IF NOT EXISTS `mediaaccessevents` (
  `media_accessevents_recid` INT UNSIGNED NOT NULL,
  `useracc_mediavl_recid` INT UNSIGNED NOT NULL,
  `mediaevent_code` CHAR(3) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_accessevents_recid`),
  INDEX `fk_useracc_mediavl_recid_MediaAccessEvents` (`useracc_mediavl_recid` ASC) VISIBLE,
  INDEX `fk_mediaevent_code_MediaAccessEvents` (`mediaevent_code` ASC) VISIBLE,
  CONSTRAINT `fk_mediaevent_code_MediaAccessEvents`
    FOREIGN KEY (`mediaevent_code`)
    REFERENCES `mediaaccesseventcodes` (`mediaevent_code`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_mediaevent_code_recid_MediaAccessEvents`
    FOREIGN KEY (`mediaevent_code`)
    REFERENCES `mediaaccesseventtypes` (`mediaevent_code`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_useracc_mediavl_recid_MediaAccessEvents`
    FOREIGN KEY (`useracc_mediavl_recid`)
    REFERENCES `mediavolumeuseraccounts` (`useracc_mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediauploadtransactionsdates`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediauploadtransactionsdates` ;

CREATE TABLE IF NOT EXISTS `mediauploadtransactionsdates` (
  `media_uploadtrnx_date_recid` INT UNSIGNED NOT NULL,
  `useracc_mediavl_recid` INT UNSIGNED NOT NULL,
  `trnx_dateuploaded` DATE NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_uploadtrnx_date_recid`),
  UNIQUE INDEX `uq_useracc_mediavl_recid_MediaUploadTransactionsDate` (`useracc_mediavl_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_mediavl_recid_MediaUploadTransactionsDate`
    FOREIGN KEY (`useracc_mediavl_recid`)
    REFERENCES `mediavolumeuseraccounts` (`useracc_mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediauploadtransactionsevents`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediauploadtransactionsevents` ;

CREATE TABLE IF NOT EXISTS `mediauploadtransactionsevents` (
  `media_uploadtrnx_event_recid` INT UNSIGNED NOT NULL,
  `useracc_mediavl_recid` INT UNSIGNED NOT NULL,
  `media_tranx_event` VARCHAR(25) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_uploadtrnx_event_recid`),
  INDEX `fk_useracc_mediavl_recid_MediaUploadTransactionsEvents` (`useracc_mediavl_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_mediavl_recid_MediaUploadTransactionsEvents`
    FOREIGN KEY (`useracc_mediavl_recid`)
    REFERENCES `mediavolumeuseraccounts` (`useracc_mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumesystemclasses`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumesystemclasses` ;

CREATE TABLE IF NOT EXISTS `mediavolumesystemclasses` (
  `media_vol_catcode` CHAR(3) NOT NULL,
  `media_vol_catcode_parent` CHAR(3) NULL DEFAULT NULL,
  `category` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_vol_catcode`),
  UNIQUE INDEX `uq_category_MediaVolumeSystemClasses` (`category` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumesystemdecimals`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumesystemdecimals` ;

CREATE TABLE IF NOT EXISTS `mediavolumesystemdecimals` (
  `media_sysdec_recid` INT UNSIGNED NOT NULL,
  `media_vol_catcode` CHAR(3) NOT NULL,
  `mediasystemdecimal` CHAR(3) NOT NULL,
  `decimaldesc` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_sysdec_recid`),
  INDEX `fk_media_vol_catcode_SystemDecimals` (`media_vol_catcode` ASC) VISIBLE,
  CONSTRAINT `fk_media_vol_catcode_SystemDecimals`
    FOREIGN KEY (`media_vol_catcode`)
    REFERENCES `mediavolumesystemclasses` (`media_vol_catcode`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumecatalogs`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumecatalogs` ;

CREATE TABLE IF NOT EXISTS `mediavolumecatalogs` (
  `mediavl_catalog_recid` INT UNSIGNED NOT NULL,
  `mediavl_recid` INT UNSIGNED NOT NULL,
  `media_sysdec_recid` INT UNSIGNED NOT NULL,
  `cutternumber` CHAR(3) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediavl_catalog_recid`),
  UNIQUE INDEX `uq_mediavl_recid_MediaVolumeCatalog` (`mediavl_recid` ASC) VISIBLE,
  INDEX `fk_media_sysdec_recid_MediaVolumeCatalog` (`media_sysdec_recid` ASC) VISIBLE,
  CONSTRAINT `fk_media_sysdec_recid_MediaVolumeCatalog`
    FOREIGN KEY (`media_sysdec_recid`)
    REFERENCES `mediavolumesystemdecimals` (`media_sysdec_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_mediavl_recid_MediaVolumeCatalogs`
    FOREIGN KEY (`mediavl_recid`)
    REFERENCES `mediavolumes` (`mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `users`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `users` ;

CREATE TABLE IF NOT EXISTS `users` (
  `basuser_recid` INT UNSIGNED NOT NULL,
  `reguser_username` VARCHAR(50) NOT NULL,
  `reguser_emailaddress` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`basuser_recid`),
  UNIQUE INDEX `uq_reguser_emailaddress_Users` (`reguser_emailaddress` ASC) VISIBLE,
  UNIQUE INDEX `uq_reguser_username_Users` (`reguser_username` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `registeredusers`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `registeredusers` ;

CREATE TABLE IF NOT EXISTS `registeredusers` (
  `reguser_recid` INT UNSIGNED NOT NULL,
  `basuser_recid` INT UNSIGNED NOT NULL,
  `reguser_firstname` VARCHAR(255) NOT NULL DEFAULT 'FIRST NAME',
  `reguser_lastname` VARCHAR(255) NOT NULL DEFAULT 'LAST NAME',
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reguser_recid`),
  UNIQUE INDEX `uq_basuser_recid_RegisteredUsers` (`basuser_recid` ASC) VISIBLE,
  CONSTRAINT `fk_basuser_recid_RegisteredUsers`
    FOREIGN KEY (`basuser_recid`)
    REFERENCES `users` (`basuser_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccounts`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccounts` ;

CREATE TABLE IF NOT EXISTS `useraccounts` (
  `useracc_recid` INT UNSIGNED NOT NULL,
  `reguser_recid` INT UNSIGNED NOT NULL,
  `acctype_code` CHAR(3) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`useracc_recid`),
  UNIQUE INDEX `uq_reguser_recid_UserAccounts` (`reguser_recid` ASC) VISIBLE,
  INDEX `fk_acctype_code_UserAccounts` (`acctype_code` ASC) VISIBLE,
  CONSTRAINT `fk_acctype_code_UserAccounts`
    FOREIGN KEY (`acctype_code`)
    REFERENCES `accounttypes` (`acctype_code`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_reguser_recid_UserAccounts`
    FOREIGN KEY (`reguser_recid`)
    REFERENCES `registeredusers` (`reguser_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumecheckouts`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumecheckouts` ;

CREATE TABLE IF NOT EXISTS `mediavolumecheckouts` (
  `mchkout_recid` INT UNSIGNED NOT NULL,
  `useracc_recid` INT UNSIGNED NOT NULL,
  `channel_media_recid` INT UNSIGNED NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mchkout_recid`),
  INDEX `fk_useracc_recid_MediaVolumeCheckOuts` (`useracc_recid` ASC) VISIBLE,
  INDEX `fk_channel_media_recid_MediaVolumeCheckOuts` (`channel_media_recid` ASC) VISIBLE,
  CONSTRAINT `fk_channel_media_recid_MediaVolumeCheckOuts`
    FOREIGN KEY (`channel_media_recid`)
    REFERENCES `contentproviderchannelmedia` (`channel_media_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_useracc_recid_MediaVolumeCheckOuts`
    FOREIGN KEY (`useracc_recid`)
    REFERENCES `useraccounts` (`useracc_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumecheckindates`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumecheckindates` ;

CREATE TABLE IF NOT EXISTS `mediavolumecheckindates` (
  `mchekin_date_recid` INT UNSIGNED NOT NULL,
  `mchkout_recid` INT UNSIGNED NOT NULL,
  `datecheckedin` DATE NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mchekin_date_recid`),
  INDEX `fk_mchkout_recid_MediaVolumeCheckInDates` (`mchkout_recid` ASC) VISIBLE,
  CONSTRAINT `fk_mchkout_recid_MediaVolumeCheckInDates`
    FOREIGN KEY (`mchkout_recid`)
    REFERENCES `mediavolumecheckouts` (`mchkout_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumecheckintotaldays`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumecheckintotaldays` ;

CREATE TABLE IF NOT EXISTS `mediavolumecheckintotaldays` (
  `mediacheckin_datedays_recid` INT UNSIGNED NOT NULL,
  `mchekin_date_recid` INT UNSIGNED NOT NULL,
  `totaldayscheckedout` INT UNSIGNED NOT NULL DEFAULT '0',
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediacheckin_datedays_recid`),
  INDEX `fk_mchekin_date_recid_MediaVolumeCheckInTotalDays` (`mchekin_date_recid` ASC) VISIBLE,
  CONSTRAINT `fk_mchekin_date_recid_MediaVolumeCheckInTotalDays`
    FOREIGN KEY (`mchekin_date_recid`)
    REFERENCES `mediavolumecheckindates` (`mchekin_date_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumecheckoutdates`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumecheckoutdates` ;

CREATE TABLE IF NOT EXISTS `mediavolumecheckoutdates` (
  `mchkout_date_recid` INT UNSIGNED NOT NULL,
  `mchkout_recid` INT UNSIGNED NOT NULL,
  `datecheckedout` DATE NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mchkout_date_recid`),
  UNIQUE INDEX `uq_mchkout_recid_MediaVolumeCheckOutDates` (`mchkout_recid` ASC) VISIBLE,
  CONSTRAINT `fk_mchkout_recid_MediaVolumeCheckOutDates`
    FOREIGN KEY (`mchkout_recid`)
    REFERENCES `mediavolumecheckouts` (`mchkout_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumecheckoutnotifications`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumecheckoutnotifications` ;

CREATE TABLE IF NOT EXISTS `mediavolumecheckoutnotifications` (
  `mediavol_checkout_notification_recid` INT UNSIGNED NOT NULL,
  `mchkout_recid` INT UNSIGNED NOT NULL,
  `notification` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediavol_checkout_notification_recid`),
  INDEX `fk_mchkout_recid_MediaVolumeCheckOutNotifications` (`mchkout_recid` ASC) VISIBLE,
  CONSTRAINT `fk_mchkout_recid_MediaVolumeCheckOutNotifications`
    FOREIGN KEY (`mchkout_recid`)
    REFERENCES `mediavolumecheckouts` (`mchkout_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumecheckoutnotificationsdates`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumecheckoutnotificationsdates` ;

CREATE TABLE IF NOT EXISTS `mediavolumecheckoutnotificationsdates` (
  `mediavol_checkoutdate_notification_recid` INT UNSIGNED NOT NULL,
  `mediavol_checkout_notification_recid` INT UNSIGNED NOT NULL,
  `notificationdate` DATE NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`mediavol_checkoutdate_notification_recid`),
  INDEX `fk_mediavol_checkout_notification_recid_NotificationsDates` (`mediavol_checkout_notification_recid` ASC) VISIBLE,
  CONSTRAINT `fk_mediavol_checkout_notification_recid_NotificationsDates`
    FOREIGN KEY (`mediavol_checkout_notification_recid`)
    REFERENCES `mediavolumecheckoutnotifications` (`mediavol_checkout_notification_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumerankings`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumerankings` ;

CREATE TABLE IF NOT EXISTS `mediavolumerankings` (
  `media_rank_recid` INT UNSIGNED NOT NULL,
  `useracc_mediavl_recid` INT UNSIGNED NOT NULL,
  `ranking` CHAR(1) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_rank_recid`),
  INDEX `fk_useracc_mediavl_recid_MediaVolumeRankings` (`useracc_mediavl_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_mediavl_recid_MediaVolumeRankings`
    FOREIGN KEY (`useracc_mediavl_recid`)
    REFERENCES `mediavolumeuseraccounts` (`useracc_mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumerankingevents`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumerankingevents` ;

CREATE TABLE IF NOT EXISTS `mediavolumerankingevents` (
  `media_rank_event_recid` INT UNSIGNED NOT NULL,
  `media_rank_recid` INT UNSIGNED NOT NULL,
  `ranking_event` VARCHAR(25) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_rank_event_recid`),
  INDEX `fk_media_rank_recid_MediaVolumeRankingEvents` (`media_rank_recid` ASC) VISIBLE,
  CONSTRAINT `fk_media_rank_recid_MediaVolumeRankingEvents`
    FOREIGN KEY (`media_rank_recid`)
    REFERENCES `mediavolumerankings` (`media_rank_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `mediavolumereviews`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `mediavolumereviews` ;

CREATE TABLE IF NOT EXISTS `mediavolumereviews` (
  `media_reviews_recid` INT UNSIGNED NOT NULL,
  `useracc_mediavl_recid` INT UNSIGNED NOT NULL,
  `media_review` VARCHAR(300) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`media_reviews_recid`),
  INDEX `fk_useracc_mediavl_recid_MediaVolumeReviews` (`useracc_mediavl_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_mediavl_recid_MediaVolumeReviews`
    FOREIGN KEY (`useracc_mediavl_recid`)
    REFERENCES `mediavolumeuseraccounts` (`useracc_mediavl_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `paymentdefinitiontypes`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `paymentdefinitiontypes` ;

CREATE TABLE IF NOT EXISTS `paymentdefinitiontypes` (
  `paymentdeftype_code` CHAR(4) NOT NULL,
  `paymentdeftype_desc` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`paymentdeftype_code`),
  UNIQUE INDEX `paymentdeftype_desc_PaymentDefinitionTypes` (`paymentdeftype_desc` ASC) VISIBLE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `registereduseraddresses`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `registereduseraddresses` ;

CREATE TABLE IF NOT EXISTS `registereduseraddresses` (
  `reguseraddr_recid` INT UNSIGNED NOT NULL,
  `reguser_recid` INT UNSIGNED NOT NULL,
  `statecity_recid` INT UNSIGNED NOT NULL,
  `reguser_street_address_1` VARCHAR(255) NOT NULL,
  `reguser_street_address_2` VARCHAR(255) NULL DEFAULT NULL,
  `reguser_zipcode` CHAR(5) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`reguseraddr_recid`),
  UNIQUE INDEX `uq_reguser_recid_RegisteredUserAddresses` (`reguser_recid` ASC) VISIBLE,
  INDEX `fk_statecity_recid_RegisteredUserAddresses` (`statecity_recid` ASC) VISIBLE,
  CONSTRAINT `fk_reguser_recid_RegisteredUserAddresses`
    FOREIGN KEY (`reguser_recid`)
    REFERENCES `registeredusers` (`reguser_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_statecity_recid_RegisteredUserAddresses`
    FOREIGN KEY (`statecity_recid`)
    REFERENCES `addressstatecities` (`statecity_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountsubscriptions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountsubscriptions` ;

CREATE TABLE IF NOT EXISTS `useraccountsubscriptions` (
  `useracc_subr_recid` INT UNSIGNED NOT NULL,
  `useracc_recid` INT UNSIGNED NOT NULL,
  `channel_recid` INT UNSIGNED NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`useracc_subr_recid`),
  INDEX `fk_useracc_recid_UserAccountSubscriptions` (`useracc_recid` ASC) VISIBLE,
  INDEX `fk_channel_recid_UserAccountSubscriptions` (`channel_recid` ASC) VISIBLE,
  CONSTRAINT `fk_channel_recid_UserAccountSubscriptions`
    FOREIGN KEY (`channel_recid`)
    REFERENCES `contentproviderchannels` (`channel_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_useracc_recid_UserAccountSubscriptions`
    FOREIGN KEY (`useracc_recid`)
    REFERENCES `useraccounts` (`useracc_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountenablesubscriptions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountenablesubscriptions` ;

CREATE TABLE IF NOT EXISTS `useraccountenablesubscriptions` (
  `useracc_subr_enable_recid` INT UNSIGNED NOT NULL,
  `useracc_subr_recid` INT UNSIGNED NOT NULL,
  `is_enabled` TINYINT(1) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`useracc_subr_enable_recid`),
  UNIQUE INDEX `uq_useracc_subr_recid_UserAccountEnableSubscriptions` (`useracc_subr_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_subr_recid_UserAccountEnableSubscriptions`
    FOREIGN KEY (`useracc_subr_recid`)
    REFERENCES `useraccountsubscriptions` (`useracc_subr_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountmessages`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountmessages` ;

CREATE TABLE IF NOT EXISTS `useraccountmessages` (
  `usracc_message_recid` INT UNSIGNED NOT NULL,
  `useracc_recid` INT UNSIGNED NOT NULL,
  `user_message` VARCHAR(255) NOT NULL,
  `is_read` TINYINT(1) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usracc_message_recid`),
  INDEX `fk_useracc_recid_UserAccountMessages` (`useracc_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_recid_UserAccountMessages`
    FOREIGN KEY (`useracc_recid`)
    REFERENCES `useraccounts` (`useracc_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountmessageevents`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountmessageevents` ;

CREATE TABLE IF NOT EXISTS `useraccountmessageevents` (
  `usracc_message_event_recid` INT UNSIGNED NOT NULL,
  `usracc_message_recid` INT UNSIGNED NOT NULL,
  `message_event` VARCHAR(255) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usracc_message_event_recid`),
  INDEX `fk_usracc_message_event_recid_UserAccountMessageEvents` (`usracc_message_recid` ASC) VISIBLE,
  CONSTRAINT `fk_usracc_message_event_recid_UserAccountMessageEvents`
    FOREIGN KEY (`usracc_message_recid`)
    REFERENCES `useraccountmessages` (`usracc_message_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountpaymentdefinitions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountpaymentdefinitions` ;

CREATE TABLE IF NOT EXISTS `useraccountpaymentdefinitions` (
  `useracc_paymentdef_recid` INT UNSIGNED NOT NULL,
  `useracc_recid` INT UNSIGNED NOT NULL,
  `paymentdeftype_code` CHAR(4) NOT NULL,
  `creditcardnumber` CHAR(16) NOT NULL,
  `creditcardexpmonth` CHAR(2) NOT NULL,
  `creditcardexpyear` CHAR(2) NOT NULL,
  `creditcardcode` CHAR(3) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`useracc_paymentdef_recid`),
  UNIQUE INDEX `creditcardnumber_UserAccountPaymentDefinitions` (`creditcardnumber` ASC) VISIBLE,
  UNIQUE INDEX `uq_useracc_recid_UserAccountPaymentDefinitions` (`useracc_recid` ASC) VISIBLE,
  INDEX `fk_paymentdeftype_code_UserAccountPaymentDefinitions` (`paymentdeftype_code` ASC) VISIBLE,
  CONSTRAINT `fk_paymentdeftype_code_UserAccountPaymentDefinitions`
    FOREIGN KEY (`paymentdeftype_code`)
    REFERENCES `paymentdefinitiontypes` (`paymentdeftype_code`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_useracc_recid_UserAccountPaymentDefinitions`
    FOREIGN KEY (`useracc_recid`)
    REFERENCES `useraccounts` (`useracc_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountpaymentdefinitionsubscriptions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountpaymentdefinitionsubscriptions` ;

CREATE TABLE IF NOT EXISTS `useraccountpaymentdefinitionsubscriptions` (
  `useracc_paymentdef_subr_recid` INT UNSIGNED NOT NULL,
  `useracc_subr_recid` INT UNSIGNED NOT NULL,
  `useracc_paymentdef_recid` INT UNSIGNED NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`useracc_paymentdef_subr_recid`),
  INDEX `fk_useracc_subr_recid_PaymentDefinitionSubscriptions` (`useracc_subr_recid` ASC) VISIBLE,
  INDEX `fk_useracc_paymentdef_recid_PaymentDefinitionSubscriptions` (`useracc_paymentdef_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_paymentdef_recid_PaymentDefinitionSubscriptions`
    FOREIGN KEY (`useracc_paymentdef_recid`)
    REFERENCES `useraccountpaymentdefinitions` (`useracc_paymentdef_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE,
  CONSTRAINT `fk_useracc_subr_recid_PaymentDefinitionSubscriptions`
    FOREIGN KEY (`useracc_subr_recid`)
    REFERENCES `useraccountsubscriptions` (`useracc_subr_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountpaymenttransactions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountpaymenttransactions` ;

CREATE TABLE IF NOT EXISTS `useraccountpaymenttransactions` (
  `usracc_paytrans_recid` INT UNSIGNED NOT NULL,
  `useracc_paymentdef_subr_recid` INT UNSIGNED NOT NULL,
  `paymentamount` DECIMAL(10,0) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usracc_paytrans_recid`),
  INDEX `fk_useracc_paymentdef_subr_recid_AccountPaymentTransactions` (`useracc_paymentdef_subr_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_paymentdef_subr_recid_AccountPaymentTransactions`
    FOREIGN KEY (`useracc_paymentdef_subr_recid`)
    REFERENCES `useraccountpaymentdefinitionsubscriptions` (`useracc_paymentdef_subr_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountpaymenttransactionconfirmations`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountpaymenttransactionconfirmations` ;

CREATE TABLE IF NOT EXISTS `useraccountpaymenttransactionconfirmations` (
  `usracc_paytrans_confirm_recid` INT UNSIGNED NOT NULL,
  `usracc_paytrans_recid` INT UNSIGNED NOT NULL,
  `is_confirmed` TINYINT(1) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usracc_paytrans_confirm_recid`),
  UNIQUE INDEX `uq_usracc_paytrans_recid_TransactionConfirmations` (`usracc_paytrans_recid` ASC) VISIBLE,
  CONSTRAINT `fk_usracc_paytrans_timestamp_recid_TransactionConfirmations`
    FOREIGN KEY (`usracc_paytrans_recid`)
    REFERENCES `useraccountpaymenttransactions` (`usracc_paytrans_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `useraccountpaymenttransactionsdates`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `useraccountpaymenttransactionsdates` ;

CREATE TABLE IF NOT EXISTS `useraccountpaymenttransactionsdates` (
  `usracc_paytrans_date_recid` INT UNSIGNED NOT NULL,
  `usracc_paytrans_recid` INT UNSIGNED NOT NULL,
  `paymentdate` DATE NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usracc_paytrans_date_recid`),
  INDEX `fk_usracc_paytrans_recid_UserAccountPaymentTransactionsDates` (`usracc_paytrans_recid` ASC) VISIBLE,
  CONSTRAINT `fk_usracc_paytrans_recid_UserAccountPaymentTransactionsDates`
    FOREIGN KEY (`usracc_paytrans_recid`)
    REFERENCES `useraccountpaymenttransactions` (`usracc_paytrans_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `userpasswords`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `userpasswords` ;

CREATE TABLE IF NOT EXISTS `userpasswords` (
  `userpas_recid` INT UNSIGNED NOT NULL,
  `basuser_recid` INT UNSIGNED NOT NULL,
  `userpas_password` CHAR(56) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`userpas_recid`),
  UNIQUE INDEX `uq_basuser_recid_UserPasswords` (`basuser_recid` ASC) VISIBLE,
  CONSTRAINT `fk_basuser_recid_UserPasswords`
    FOREIGN KEY (`basuser_recid`)
    REFERENCES `users` (`basuser_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `usersessions`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `usersessions` ;

CREATE TABLE IF NOT EXISTS `usersessions` (
  `usrsession_recid` INT UNSIGNED NOT NULL,
  `useracc_recid` INT UNSIGNED NOT NULL,
  `sessionkey` CHAR(32) NOT NULL,
  `isactive` TINYINT(1) NOT NULL,
  `record_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usrsession_recid`),
  UNIQUE INDEX `uq_sessionkey_UserSessions` (`sessionkey` ASC) VISIBLE,
  INDEX `fk_useracc_recid_UserSessions` (`useracc_recid` ASC) VISIBLE,
  CONSTRAINT `fk_useracc_recid_UserSessions`
    FOREIGN KEY (`useracc_recid`)
    REFERENCES `useraccounts` (`useracc_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `usersessionlogins`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `usersessionlogins` ;

CREATE TABLE IF NOT EXISTS `usersessionlogins` (
  `usrsession_login_recid` INT UNSIGNED NOT NULL,
  `usrsession_recid` INT UNSIGNED NOT NULL,
  `login_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usrsession_login_recid`),
  UNIQUE INDEX `uq_usrsession_recid_UserSessionLogins` (`usrsession_recid` ASC) VISIBLE,
  CONSTRAINT `fk_usrsession_recid_UserSessionLogins`
    FOREIGN KEY (`usrsession_recid`)
    REFERENCES `usersessions` (`usrsession_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `usersessionlogouts`
-- -----------------------------------------------------
DROP TABLE IF EXISTS `usersessionlogouts` ;

CREATE TABLE IF NOT EXISTS `usersessionlogouts` (
  `usrsession_logouts_recid` INT UNSIGNED NOT NULL,
  `usrsession_recid` INT UNSIGNED NOT NULL,
  `logout_timestamp` TIMESTAMP NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`usrsession_logouts_recid`),
  UNIQUE INDEX `uq_usrsession_recid_UserSessionLogouts` (`usrsession_recid` ASC) VISIBLE,
  CONSTRAINT `fk_usrsession_recid_UserSessionLogouts`
    FOREIGN KEY (`usrsession_recid`)
    REFERENCES `usersessions` (`usrsession_recid`)
    ON DELETE RESTRICT
    ON UPDATE CASCADE)
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
