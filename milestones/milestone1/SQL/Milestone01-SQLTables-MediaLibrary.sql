-- Version History
-- 2026-06-07, Tracy Brown (Initial 20 table-entity media library)
--             The 'recid' is the record id and is used in the function
--             design specification. Changes to this SQL need to be
--             compatible/reflected in the function design specification.
--



-- Media Library Database
-- Create a new database: medialibrary_db
CREATE DATABASE medialibrary_db;

-- USE media library database
USE medialibrary_db;

-- 1. Create the Registered Users Table
CREATE TABLE IF NOT EXISTS RegisteredUsers (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    username            VARCHAR(50) NOT NULL,
    password            CHAR(256) NOT NULL,
    emailaddress        VARCHAR(255) NOT NULL DEFAULT 'EMAIL@EXAMPLE.COM',
    firstname           VARCHAR(255) NOT NULL DEFAULT 'FIRST NAME',
    lastname            VARCHAR(255) NOT NULL DEFAULT 'LAST NAME',
    street_address_1    VARCHAR(255) DEFAULT NULL,
    street_address_2    VARCHAR(255) DEFAULT NULL,
    city                VARCHAR(255) DEFAULT NULL,
    state               CHAR(2) DEFAULT NULL,
    zipcode             char(5) DEFAULT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 2. Create the UserAccounts Table (one-to-many)
CREATE TABLE IF NOT EXISTS UserAccounts (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- RegisteredUsers (one)
    reguser_recid       BIGINT NOT NULL UNIQUE,
    -- AccountSubscriptions (one)
    accsubr_recid       BIGINT NOT NULL UNIQUE,
    -- AccountType (multiple)
    acctype_recid       BIGINT NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 3. Create the AccountType Table
CREATE TABLE IF NOT EXISTS AccountType (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    typedesc            VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 4. Create the AccountSubscriptions Table (many-to-many)
CREATE TABLE IF NOT EXISTS AccountSubscriptions (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple)
    useracc_recid       BIGINT NOT NULL,
    -- ContentProviderChannels (multiple)
    conprov_recid       BIGINT NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 5. Create the UserAccountPayment Table
CREATE TABLE IF NOT EXISTS UserAccountPayment (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple)
    useracc_recid       BIGINT NOT NULL UNIQUE,
    creditcardtype      VARCHAR(255) NOT NULL,
    creditcardnumber    CHAR(16) NOT NULL,
    creditcardexpmonth  CHAR(2),
    creditcardexpyear   CHAR(2),
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 6. Create the AccountPaymentTransactions Table (many-to-many)
CREATE TABLE IF NOT EXISTS AccountPaymentTransactions (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccountPayment (multiple)
    accpaym_recid       BIGINT NOT NULL,
    paymentdate         DATE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 7. Create the UserSessions Table (one-to-many)
CREATE TABLE IF NOT EXISTS UserSessions (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple)
    useracc_recid       BIGINT NOT NULL,
    sessionkey          CHAR(32) NOT NULL UNIQUE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 8. Create the MediaVolumes Table
CREATE TABLE IF NOT EXISTS MediaVolumes (
    recid   BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple)
    useracc_recid       BIGINT NOT NULL,
    -- MediaType (multiple)
    medtype_recid       BIGINT NOT NULL,
    -- MediaVolumeSystemDecimals (multiple)
    msysdec_recid       BIGINT NOT NULL,

    -- set of three letters and numbers, first three letters
    -- of the user account registered user last name
    cutternumber        CHAR(3) NOT NULL,
    volumename          VARCHAR(50) NOT NULL,
    volumedesc          TEXT NOT NULL,
    volumefilepath      TEXT NOT NULL,
    volumesizemb        INT NOT NULL DEFAULT 0,
    volumeviews         INT NOT NULL DEFAULT 0,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 9. Create the MediaTypes Table
CREATE TABLE IF NOT EXISTS MediaTypes (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- digital book, digital movie, digital television show,
    -- digital personal video, digital music video,
    -- digital music audio
    mediatype           VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 10. Create the ContentProviderChannels Table
CREATE TABLE IF NOT EXISTS ContentProviderChannels (
    recid   BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (channel owner)
    useracc_recid       BIGINT NOT NULL,
    channelname         VARCHAR(255) NOT NULL,
    channeldesc         TEXT NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 11. Create the ContentProviderChannelMedia Table
CREATE TABLE IF NOT EXISTS ContentProviderChannelMedia (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- ContentProviderChannels (multiple)
    channel_recid       BIGINT NOT NULL,
    -- MediaVolumes (multiple)
    mediavl_recid       BIGINT NOT NULL,

    channelviews        INT NOT NULL DEFAULT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 12. Create the MediaVolumeCheckOut Table
CREATE TABLE IF NOT EXISTS MediaVolumeCheckOut (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
    useracc_recid       BIGINT NOT NULL,
    -- ContentProviderChannelMedia (multiple)
    chmedia_recid       BIGINT NOT NULL,

    datecheckedout      DATE NOT NULL,
    dayscheckedout      INT NOT NULL DEFAULT 0,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 13. Create the MediaVolumeCheckIn Table
CREATE TABLE IF NOT EXISTS MediaVolumeCheckIn (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeCheckOut (multiple)
    mchkout_recid       BIGINT NOT NULL,

    datecheckedin       DATE NOT NULL,
    totaldayscheckedout INT NOT NULL DEFAULT 0,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 14. Create the MediaUploadTransactions Table
CREATE TABLE IF NOT EXISTS MediaUploadTransactions (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (who uploaded teh media)
    useracc_recid       BIGINT NOT NULL,
    -- MediaVolumes (multiple)
    mediavl_recid       BIGINT NOT NULL,

    dateuploaded        DATE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 15. Create the MediaVolumeSystemClasses Table
CREATE TABLE IF NOT EXISTS MediaVolumeSystemClasses (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    categorynumber      CHAR(3) NOT NULL,
    category            VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB;

-- 16. Create the MediaVolumeSystemDecimals Table
CREATE TABLE IF NOT EXISTS MediaVolumeSystemDecimals (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeSystemClasses
    mediacl_recid       BIGINT NOT NULL,
    mediasystemdecimal  CHAR(3) NOT NULL DEFAULT '000',

    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 17. Create the MediaVolumeReviews Table
CREATE TABLE IF NOT EXISTS MediaVolumeReviews (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
    useracc_recid       BIGINT NOT NULL,
    -- MediaVolumes (multiple)
    mediavl_recid       BIGINT NOT NULL,

    review              TEXT NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 18. Create the MediaVolumeCheckOutNotifications Table
CREATE TABLE IF NOT EXISTS MediaVolumeCheckOutNotifications (
    recid               BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVolumeCheckOut (multiple)
    mchkout_recid       BIGINT NOT NULL,

    notification        VARCHAR(255) NOT NULL,
    notificationdate    DATE NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 19.  Create the UserAccountMessages Table
CREATE TABLE IF NOT EXISTS UserAccountMessages (
    recid            BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
    useracc_recid    BIGINT NOT NULL,

    message          VARCHAR(255) NOT NULL,
    record_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 20.  Create the MediaVolumeRankings Table
CREATE TABLE IF NOT EXISTS MediaVolumeRankings (
    recid            BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
    useracc_recid    BIGINT NOT NULL,
    -- MediaVolumes (multiple)
    mediavl_recid       BIGINT NOT NULL,

    ranking          CHAR(1) NOT NULL,
    record_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
INSERT INTO MediaVolumeSystemClasses SET categorynumber = '111', category = 'Movies - Western';