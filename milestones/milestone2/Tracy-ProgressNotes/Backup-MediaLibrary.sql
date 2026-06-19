-- Create a new database: MediaLibrarySystem
-- CREATE DATABASE MediaLibrarySystem;

USE MediaLibrarySystem;

-- 1. Create the Users Table (BCNF)
CREATE TABLE IF NOT EXISTS Users (
    basuser_recid               INT AUTO_INCREMENT PRIMARY KEY,

    reguser_username            VARCHAR(50) NOT NULL UNIQUE,
    reguser_emailaddress        VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- ------------------------------ --
--  Users [HAS-A] UsersTimeStamp  --
-- ------------------------------ --

-- 2. Create the Users Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS UsersTimeStamp (
    basuser_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- Users (one-to-one)
    basuser_recid               INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------- --
--  Users [HAS-A] UserPasswords  --
-- ----------------------------- --

-- 3. Create the UserPasswords Users Table (4NF)
CREATE TABLE IF NOT EXISTS UserPasswords (
    userpas_recid               INT AUTO_INCREMENT PRIMARY KEY,

    -- Users (one-to-one)
    basuser_recid               INT NOT NULL UNIQUE,
    userpas_password            CHAR(56) NOT NULL
) ENGINE=InnoDB;

-- ---------------------------------------------- --
--  UserPasswords [HAS-A] UserPasswordsTimeStamp  --
-- ---------------------------------------------- --

-- 4. Create the User Passwords Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS UserPasswordsTimeStamp (
    userpas_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- UserPasswords (one-to-one)
    userpas_recid               INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------- --
--  Users [IS-A] RegisteredUser  --
-- ----------------------------- --

-- 5. Create the Registered Users Table (4NF)
CREATE TABLE IF NOT EXISTS RegisteredUsers (
    reguser_recid               INT AUTO_INCREMENT PRIMARY KEY,

    -- Users (one-to-one)
    basuser_recid               INT NOT NULL UNIQUE,

    reguser_firstname           VARCHAR(255) NOT NULL DEFAULT 'FIRST NAME',
    reguser_lastname            VARCHAR(255) NOT NULL DEFAULT 'LAST NAME'
) ENGINE=InnoDB;

-- -------------------------------------------------- --
--  RegisteredUsers [HAS-A] RegisteredUsersTimeStamp  --
-- -------------------------------------------------- --

-- 6. Create the Registered User Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS RegisteredUsersTimeStamp (
    reguser_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- RegisteredUsers (one-to-one)
    reguser_recid               INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------- --
--  RegisteredUsers [HAS-A] RegisteredUserAddress  --
-- ----------------------------------------------- --

-- 7. Create the Registered User Address Table (3NF)
CREATE TABLE IF NOT EXISTS RegisteredUserAddresses (
    reguseraddr_recid           INT AUTO_INCREMENT PRIMARY KEY,

    -- RegisteredUsers (one-to-one)
    reguser_recid               INT NOT NULL UNIQUE,

    reguser_street_address_1    VARCHAR(255) DEFAULT NULL,
    reguser_street_address_2    VARCHAR(255) DEFAULT NULL,
    reguser_city                VARCHAR(255) DEFAULT NULL,
    reguser_state               CHAR(2) DEFAULT NULL,
    reguser_zipcode             CHAR(5) DEFAULT NULL
) ENGINE=InnoDB;

-- -------------------------------------------------------------------- --
--  RegisteredUsersAddresses [HAS-A] RegisteredUsersAddressesTimeStamp  --
-- -------------------------------------------------------------------- --

-- 8. Create the Registered User Addresses Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS RegisteredUsersAddressesTimeStamp (
    reguseraddr_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- RegisteredUserAddresses (one-to-one)
    reguseraddr_recid               INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------- --
--  RegisteredUsers [HAS-A] UserAccount            --
--   AND                                           --
--  RegisteredUsers [HAS-A] AccountType            --
-- ----------------------------------------------- --

-- 9. Create the UserAccounts Table (one-to-many) (3NF)
CREATE TABLE IF NOT EXISTS UserAccounts (
    useracc_recid       INT AUTO_INCREMENT PRIMARY KEY,

    -- RegisteredUsers (one)
    reguser_recid       INT NOT NULL UNIQUE,
    -- AccountType (multiple)
    acctype_code        CHAR(3) NOT NULL
) ENGINE=InnoDB;

-- -------------------------------------------- --
--  UserAccounts [HAS-A] UserAccountsTimeStamp  --
-- -------------------------------------------- --

-- 10. Create the User Accounts Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS UserAccountsTimeStamp (
    useracc_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccount (one-to-one)
    useracc_recid               INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------- --
--  AccountTypes --
-- ------------- --

-- 11. Create the AccountType Table (4NF)
CREATE TABLE IF NOT EXISTS AccountType (
    -- type codes are unique
    acctype_code        CHAR(3) NOT NULL PRIMARY KEY,
    -- type descriptions are unique
    typedesc            VARCHAR(255) NOT NULL
) ENGINE=InnoDB;

-- -------------------------------------------- --
--  AccountType [HAS-A] AccountTypeTimeStamp  --
-- -------------------------------------------- --

-- 12. Create the Account Type Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS AccountTypeTimeStamp (
    acctype_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- AccountType (one-to-one)
    acctype_code               CHAR(3) NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp           TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------- --
--  UserAccounts [HAS-A] UserAccountSubscription   --
--   AND                                           --
--  UserAccounts [HAS-A] ContentProviderChannel    --
-- ----------------------------------------------- --

-- 13. Create the UserAccountSubscriptions Table (many-to-many) (BCNF)
CREATE TABLE IF NOT EXISTS UserAccountSubscriptions (
    useracc_subr_recid  INT AUTO_INCREMENT PRIMARY KEY,

    -- useracc_recid and channel_recid are a combined
    -- unique key

    -- UserAccounts (multiple)
    useracc_recid       INT NOT NULL,
    -- ContentProviderChannels (multiple)
    channel_recid       INT NOT NULL
) ENGINE=InnoDB;

-- -------------------------------------------------------------------- --
--  UserAccountSubscriptions [HAS-A] UserAccountSubscriptionsTimeStamp  --
-- -------------------------------------------------------------------- --

-- 14. Create the User Account Subscriptions Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS UserAccountSubscriptionsTimeStamp (
    useracc_subr_timestamp_recid    INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccountSubscriptions (one-to-one)
    useracc_subr_recid              INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- --------------------------------------------------- --
--  UserAccounts [HAS-A] UserAccountPaymentDefinition  --
--   AND                                               --
--  UserAccounts [HAS-A] PaymentDefinitionType         --
-- --------------------------------------------------- --

-- 15. Create the UserAccountPaymentDefinitions Table (3NF)
CREATE TABLE IF NOT EXISTS UserAccountPaymentDefinitions (
    useracc_paymentdef_recid   INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (one) -- unique key
    useracc_recid           INT NOT NULL UNIQUE,
    -- PaymentDefinitionTypes (multiple)
    paymentdeftype_code     CHAR(4) NOT NULL,

    creditcardnumber    CHAR(16) NOT NULL UNIQUE,
    creditcardexpmonth  CHAR(2),
    creditcardexpyear   CHAR(2),
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------------------------ --
--  UserAccountPaymentDefinitions [HAS-A] UserAccountPaymentDefinitionsTimeStamp  --
-- ------------------------------------------------------------------------------ --

-- 16. Create the User Account Payment Definitions Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS UserAccountPaymentDefinitionsTimeStamp (
    useracc_paymentdef_timestamp_recid  INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccountPaymentDefinitions (one-to-one)
    useracc_paymentdef_recid            INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------- --
--  PaymentDefinitionTypes --
-- ----------------------- --

-- 17. Create the PaymentDefinitionTypes Table
CREATE TABLE IF NOT EXISTS PaymentDefinitionTypes (
    paymentdeftype_code CHAR(4) NOT NULL PRIMARY KEY,

    paymentdeftype_desc VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------------------------- --
--  PaymentDefinitionTypes [HAS-A] PaymentDefinitionTypesTimeStamp  --
-- ---------------------------------------------------------------- --

-- 18. Create the User Account Payment Definitions Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS PaymentDefinitionTypesTimeStamp (
    paymentdeftype_code_timestamp_recid  INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccountPaymentDefinitions (one-to-one)
    paymentdeftype_code                 CHAR(4) NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------------- --
--  UserAccountPayments [HAS-A] UserAccountPaymentTransaction  --
--   AND                                                       --
--  UserAccountPayments [HAS-A] UserAccountPaymentDefinitions  --
-- ----------------------------------------------------------- --

-- 19. Create the UserAccountPaymentTransactions Table (many-to-many) (3NF)
CREATE TABLE IF NOT EXISTS UserAccountPaymentTransactions (
    usracc_paytrans_recid   INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccountPaymentDefinitions (multiple)
    useracc_paymentdef_recid   INT NOT NULL,

    paymentdate             DATE,
    paymentamount           DECIMAL
) ENGINE=InnoDB;

-- -------------------------------------------------------------------------------- --
--  UserAccountPaymentTransactions [HAS-A] UserAccountPaymentTransactionsTimeStamp  --
-- -------------------------------------------------------------------------------- --

-- 20. Create the User Account Payment Definitions Timestamp Table (4NF)
CREATE TABLE IF NOT EXISTS UserAccountPaymentTransactionsTimeStamp (
    usracc_paytrans_timestamp_recid INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccountPaymentTransactions (one-to-one)
    usracc_paytrans_recid           INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------- --
--  UserSessions [HAS-A] UserAccount  --
-- ---------------------------------- --

-- 21. Create the UserSessions Table (one-to-many) (4NF)
CREATE TABLE IF NOT EXISTS UserSessions (
    usrsession_recid    INT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple)
    useracc_recid       INT NOT NULL UNIQUE,

    sessionkey          CHAR(32) NOT NULL UNIQUE,

    -- usrsession_recid, useracc_recid, and session key are
    -- a unique key

    isactive            BOOL NOT NULL
) ENGINE=InnoDB;

-- -------------------------------------------- --
--  UserSessions [HAS-A] UserSessionsTimeStamp  --
-- -------------------------------------------- --

-- 22. Create the User Sessions TimeStamps Table (4NF)
CREATE TABLE IF NOT EXISTS UserSessionsTimeStamp (
    usrsession_timestamp_recid  INT AUTO_INCREMENT PRIMARY KEY,

    -- UserSessions (one-to-one)
    usrsession_recid            INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------- --
--  MediaVolumes [HAS-A] UserAccount  --
--   AND                              --
--  MediaVolumes [HS-A] MediaType     --
-- ---------------------------------- --

-- 23. Create the MediaVolumes Table (3NF)
CREATE TABLE IF NOT EXISTS MediaVolumes (
    mediavl_recid       INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaType (multiple)
    medtype_code        CHAR(4) NOT NULL,

    volumename          VARCHAR(50) NOT NULL,
    volumedesc          TEXT NOT NULL,
    volumefilepath      TEXT NOT NULL UNIQUE,
    volumesizemb        INT NOT NULL DEFAULT 0,
    volumeviews         INT NOT NULL DEFAULT 0
) ENGINE=InnoDB;

-- -------------------------------------------- --
--  MediaVolumes [HAS-A] MediaVolumesTimeStamp  --
-- -------------------------------------------- --

-- 24. Create the Media Volume TimeStamps Table (4NF)
CREATE TABLE IF NOT EXISTS MediaVolumesTimeStamp (
    mediavl_timestamp_recid  INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumes (one-to-one)
    mediavl_recid            INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ---------------------------------------------- --
--  MediaVolume [HAS-A] MediaVolumeUserAccounts   --
--   AND                                          --
--  MediaVolumeUserAccounts [HAS-A] UserAccount   --
-- ---------------------------------------------- --

-- 25. Create the MediaVolumeUserAccounts Table
CREATE TABLE IF NOT EXISTS MediaVolumeUserAccounts (
    useracc_mediavl_recid   INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumes (one-to-one)
    mediavl_recid           INT NOT NULL UNIQUE,
    -- UserAccounts (multiple)
    useracc_recid           INT NOT NULL
) ENGINE=InnoDB;

-- ------------------------------------------------------------------ --
--  MediaVolumeUserAccounts [HAS-A] MediaVolumeUserAccountsTimeStamp  --
-- ------------------------------------------------------------------ --

-- 24. Create the Media Volume User Accounts TimeStamps Table (4NF)
CREATE TABLE IF NOT EXISTS MediaVolumeUserAccountsTimeStamp (
    mediavl_useracc_timestamp_recid INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeUserAccounts (one-to-one)
    useracc_mediavl_recid           INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------- --
--  MediaVolume [HAS-A] MediaVolumeCatalog               --
--   AND                                                 --
--  MediaVolumeCatalog [HAS-A] MediaVolumeSystemDecimals --
-- ----------------------------------------------------- --

-- 25. Create the MediaVolumeCatalog Table (3NF)
CREATE TABLE IF NOT EXISTS MediaVolumeCatalog (
    mediavl_catalog_recid   INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumes (one)
    mediavl_recid           INT NOT NULL UNIQUE,
    -- MediaVolumeSystemDecimals (multiple)
    msysdec_recid           INT NOT NULL,

    -- set of three letters and numbers, first three letters
    -- of the user account registered user last name
    cutternumber            CHAR(3) NOT NULL
) ENGINE=InnoDB;

-- -------------------------------------------------------- --
--  MediaVolumeCatalog [HAS-A] MediaVolumeCatalogTimeStamp  --
-- -------------------------------------------------------- --

-- 26. Create the Media Volume User Accounts TimeStamps Table (4NF)
CREATE TABLE IF NOT EXISTS MediaVolumeCatalogTimeStamp (
    mediavl_catalog_timestamp_recid INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeCatalog (one-to-one)
    mediavl_catalog_recid           INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------------ --
--  MediaVolumeUserAccounts [HAS-A] MediaVolumeUserAccountsTimeStamp  --
-- ------------------------------------------------------------------ --

-- 27. Create the Media Volume User Accounts TimeStamps Table (4NF)
CREATE TABLE IF NOT EXISTS MediaVolumeUserAccountsTimeStamp (
    mediavl_useracc_timestamp_recid INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeUserAccounts (one-to-one)
    useracc_mediavl_recid           INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp                TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------- --
--  MediaTypes --
-- ----------- --

-- 27. Create the MediaTypes Table (BCNF)
CREATE TABLE IF NOT EXISTS MediaTypes (
    medtype_code    CHAR(4) NOT NULL PRIMARY KEY,

    -- digital book, digital movie, digital television show,
    -- digital personal video, digital music video,
    -- digital music audio
    mediatype       VARCHAR(255) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- ---------------------------------------- --
--  MediaTypes [HAS-A] MediaTypesTimeStamp  --
-- ---------------------------------------- --

-- 28. Create the Media Types TimeStamps Table (4NF)
CREATE TABLE IF NOT EXISTS MediaTypesTimeStamp (
    medtype_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- MediaTypes (one-to-one)
    medtype_code                CHAR(4) NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ----------------------------------------------------- --
--  ContentProviderChannels [HAS-A] UserAccounts         --
--   AND                                                 --
--  MediaVolumeCatalog [HAS-A] MediaVolumeSystemDecimals --
-- ----------------------------------------------------- --

-- 29. Create the ContentProviderChannels Table (4NF)
CREATE TABLE IF NOT EXISTS ContentProviderChannels (
    channel_recid       INT AUTO_INCREMENT PRIMARY KEY,

    -- unique key
    channel_name        VARCHAR(255) NOT NULL UNIQUE,

    -- UserAccounts (multiple) (channel owner)
    useracc_recid       INT NOT NULL
) ENGINE=InnoDB;

-- ------------------------------------------------------------------- --
--  ContentProviderChannels [HAS-A] ContentProviderChannelDescription  --
--   AND                                                               --
--  ContentProviderChannelDescription [HAS-A] ContentProviderChannels  --
-- ------------------------------------------------------------------- --

-- 30. Create the ContentProviderChannels Table (4NF)
CREATE TABLE IF NOT EXISTS ContentProviderChannelDescription (
    channel_desc_recid       INT AUTO_INCREMENT PRIMARY KEY,

    -- ContentProviderChannels (one)
    channel_recid       INT NOT NULL UNIQUE,
    channel_desc        TEXT NOT NULL
) ENGINE=InnoDB;

-- ------------------------------------------------------------------ --
--  ContentProviderChannels [HAS-A] ContentProviderChannelsTimeStamp  --
-- ------------------------------------------------------------------ --

-- 31. Create the Content Provider Channels TimeStamps Table (4NF)
CREATE TABLE IF NOT EXISTS ContentProviderChannelsTimeStamp (
    channel_timestamp_recid     INT AUTO_INCREMENT PRIMARY KEY,

    -- ContentProviderChannels (one-to-one)
    channel_recid               INT NOT NULL UNIQUE,
    -- record_timestamps are multiple value
    record_timestamp            TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------- --
--  ContentProviderChannels [HAS-A] ContentProviderChannelMedia  --
--   AND                                                         --
--  ContentProviderChannel Media [HAS-A] MediaVolume             --
-- ------------------------------------------------------------- --

-- 32. Create the ContentProviderChannelMedia Table (BCNF)
CREATE TABLE IF NOT EXISTS ContentProviderChannelMedia (
    channel_media_recid       INT AUTO_INCREMENT PRIMARY KEY,

    -- ContentProviderChannels (multiple)
    channel_recid       INT NOT NULL,
    -- MediaVolumes (multiple)
    mediavl_recid       INT NOT NULL
) ENGINE=InnoDB;


-- -------------------------------------- --
--  ContentProviderChannelMediaTimeStamp  --
-- -------------------------------------- --

-- 33. Create the ContentProviderChannelMedia Table (4NF)
CREATE TABLE IF NOT EXISTS ContentProviderChannelMediaTimeStamp (
    channel_media_timestamp_recid INT AUTO_INCREMENT PRIMARY KEY,

    -- ContentProviderChannelMedia (one)
    channel_media_recid           INT NOT NULL UNIQUE,
    record_timestamp              TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------- --
--  ContentProviderChannelMedia [HAS-A] ContentProviderChannelMediaViews  --
--   AND                                                         --
--  ContentProviderChannel Media [HAS-A] MediaVolume             --
-- ------------------------------------------------------------- --

-- 34. Create the ContentProviderChannelMediaViews Table (4NF)
CREATE TABLE IF NOT EXISTS ContentProviderChannelMediaViews (
    channel_media_views_recid   INT AUTO_INCREMENT PRIMARY KEY,

    channel_media_recid         INT NOT NULL UNIQUE,
    channelmedia_views          INT DEFAULT NULL
) ENGINE=InnoDB;

-- ------------------------------------------- --
--  ContentProviderChannelMediaViewsTimeStamp  --
-- ------------------------------------------- --

-- 33. Create the CREATE TABLE IF NOT EXISTS ContentProviderChannelMediaViewsTimeStamp Table (4NF)
CREATE TABLE IF NOT EXISTS ContentProviderChannelMediaViewsTimeStamp (
    channel_media_timestamp_recid INT AUTO_INCREMENT PRIMARY KEY,

    -- ContentProviderChannelMedia (one)
    channel_media_recid           INT NOT NULL UNIQUE,
    record_timestamp              TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;





-- 12. Create the MediaVolumeCheckOut Table
CREATE TABLE IF NOT EXISTS MediaVolumeCheckOut (
                                                   mchkout_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
                                                   useracc_recid       BIGINT NOT NULL,
    -- ContentProviderChannelMedia (multiple)
                                                   channel_media_recid       BIGINT NOT NULL,

                                                   datecheckedout      DATE NOT NULL,
                                                   record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 13. Create the MediaVolumeCheckIn Table
CREATE TABLE IF NOT EXISTS MediaVolumeCheckIn (
                                                  mchekin_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeCheckOut (multiple)
                                                  mchkout_recid       BIGINT NOT NULL,

                                                  datecheckedin       DATE NOT NULL,
                                                  totaldayscheckedout INT NOT NULL DEFAULT 0,
                                                  record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 14. Create the MediaUploadTransactions Table
CREATE TABLE IF NOT EXISTS MediaUploadTransactions (
                                                       mduptrn_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (who uploaded the media)
                                                       useracc_recid       BIGINT NOT NULL,
    -- MediaVolumes (multiple)
                                                       mediavl_recid       BIGINT NOT NULL,

                                                       dateuploaded        DATE,
                                                       record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 15. Create the MediaVolumeSystemClasses Table
CREATE TABLE IF NOT EXISTS MediaVolumeSystemClasses (
                                                        volsysc_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

                                                        categorynumber      CHAR(3) NOT NULL UNIQUE,
    category            VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP

    ) ENGINE=InnoDB;

-- 16. Create the MediaVolumeSystemDecimals Table
CREATE TABLE IF NOT EXISTS MediaVolumeSystemDecimals (
                                                         msysdec_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeSystemClasses
                                                         volsysc_recid       BIGINT NOT NULL,
                                                         mediasystemdecimal  CHAR(3) NOT NULL UNIQUE,

    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 17. Create the MediaVolumeReviews Table
CREATE TABLE IF NOT EXISTS MediaVolumeReviews (
                                                  medvrev_recid        BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
                                                  useracc_recid       BIGINT NOT NULL,
    -- MediaVolumes (multiple)
                                                  mediavl_recid       BIGINT NOT NULL,

                                                  review              TEXT NOT NULL,
                                                  record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 18. Create the MediaVolumeCheckOutNotifications Table
CREATE TABLE IF NOT EXISTS MediaVolumeCheckOutNotifications (
                                                                coutnot_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeCheckOut (multiple)
                                                                mchkout_recid       BIGINT NOT NULL,

                                                                notification        VARCHAR(255) NOT NULL,
    notificationdate    DATE NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 19.  Create the UserAccountMessages Table
CREATE TABLE IF NOT EXISTS UserAccountMessages (
                                                   uamessg_recid    BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
                                                   useracc_recid    BIGINT NOT NULL,

                                                   message          VARCHAR(255) NOT NULL,
    record_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 20.  Create the MediaVolumeRankings Table
CREATE TABLE IF NOT EXISTS MediaVolumeRankings (
                                                   mdvrank_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
                                                   useracc_wrecid      BIGINT NOT NULL,
    -- MediaVolumes (multiple)
                                                   mediavl_recid       BIGINT NOT NULL,

                                                   ranking             CHAR(1) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;


-- unneeded --


-- 21	Create the MediaCompanies Table
CREATE TABLE IF NOT EXISTS MediaAccessEvents (
                                                 company_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- ein taxno is a unique key
                                                 ein_taxno           VARCHAR(50) NOT NULL UNIQUE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;


-- Inserting values into MediaVolumeSystemClasses
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '000', category = 'Music';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '001', category = 'Music - Popular Music (Pop)';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '002', category = 'Music - Rock';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '003', category = 'Music - Hip-Hop and Rap';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '004', category = 'Music - Electronic Dance Music (EDM)';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '005', category = 'Music - R&B and Soul';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '006', category = 'Music - Country';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '007', category = 'Music - Jazz';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '008', category = 'Music - Classical';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '009', category = 'Music - Traditional, Folk, and World Music';

INSERT INTO MediaVolumeSystemClasses SET categorynumber = '100', category = 'Movies';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '101', category = 'Movies - Action';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '102', category = 'Movies - Adventure';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '103', category = 'Movies - Comedy';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '104', category = 'Movies - Crime & Gangster';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '105', category = 'Movies - Drama';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '106', category = 'Movies - Fantasy';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '107', category = 'Movies - Horror';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '108', category = 'Movies - Musical';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '109', category = 'Movies - Romance';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '110', category = 'Movies - Science Fiction (Sci-Fi)';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '111', category = 'Movies - Thriller';
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '112', category = 'Movies - Western';