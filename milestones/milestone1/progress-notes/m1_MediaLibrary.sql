-- Create a new database: MediaLibrarySystem
-- CREATE DATABASE MediaLibrarySystem;

USE MediaLibrarySystem;

-- 1. Create the Registered Users Table
CREATE TABLE IF NOT EXISTS RegisteredUsers (
    reguser_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    username            VARCHAR(50) NOT NULL UNIQUE,
    password            CHAR(56) NOT NULL,
    emailaddress        VARCHAR(255) NOT NULL UNIQUE,
    firstname           VARCHAR(255) NOT NULL DEFAULT 'FIRST NAME',
    lastname            VARCHAR(255) NOT NULL DEFAULT 'LAST NAME',
    street_address_1    VARCHAR(255) DEFAULT NULL,
    street_address_2    VARCHAR(255) DEFAULT NULL,
    city                VARCHAR(255) DEFAULT NULL,
    state               CHAR(2) DEFAULT NULL,
    zipcode             CHAR(5) DEFAULT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 2. Create the UserAccounts Table (one-to-many)
CREATE TABLE IF NOT EXISTS UserAccounts (
    useracc_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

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
    acctype_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- type codes are unique
    typecode            CHAR(3) NOT NULL UNIQUE,
    -- type descriptions are unique
    typedesc            VARCHAR(255) NOT NULL UNIQUE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 4. Create the AccountSubscriptions Table (many-to-many)
CREATE TABLE IF NOT EXISTS AccountSubscriptions (
                                                    accsubr_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple)
                                                    useracc_recid       BIGINT NOT NULL,
    -- ContentProviderChannels (multiple)
                                                    channel_recid       BIGINT NOT NULL,
                                                    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 5. Create the UserAccountPayments Table
CREATE TABLE IF NOT EXISTS UserAccountPayments (
                                                   accpaym_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (one) -- unique key
                                                   useracc_recid       BIGINT NOT NULL UNIQUE,

                                                   creditcardtype      VARCHAR(255) NOT NULL,
    creditcardnumber    CHAR(16) NOT NULL,
    creditcardexpmonth  CHAR(2),
    creditcardexpyear   CHAR(2),
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 6. Create the AccountPaymentTransactions Table (many-to-many)
CREATE TABLE IF NOT EXISTS AccountPaymentTransactions (
                                                          apaytrn_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccountPayment (multiple)
                                                          accpaym_recid       BIGINT NOT NULL,

                                                          paymentdate         DATE,
                                                          record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 7. Create the UserSessions Table (one-to-many)
CREATE TABLE IF NOT EXISTS UserSessions (
                                            usrsesn_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple)
                                            useracc_recid       BIGINT NOT NULL,

                                            sessionkey          CHAR(32) NOT NULL UNIQUE,
    isactive            BOOL NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 8. Create the MediaVolumes Table
CREATE TABLE IF NOT EXISTS MediaVolumes (
                                            mediavl_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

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
    volumefilepath      TEXT NOT NULL UNIQUE,
    volumesizemb        INT NOT NULL DEFAULT 0,
    volumeviews         INT NOT NULL DEFAULT 0,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 9. Create the MediaTypes Table
CREATE TABLE IF NOT EXISTS MediaTypes (
                                          medtype_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- digital book, digital movie, digital television show,
    -- digital personal video, digital music video,
    -- digital music audio
                                          mediatype           VARCHAR(255) NOT NULL UNIQUE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 10. Create the ContentProviderChannels Table
CREATE TABLE IF NOT EXISTS ContentProviderChannels (
                                                       channel_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (channel owner)
                                                       useracc_recid       BIGINT NOT NULL,
                                                       channelname         VARCHAR(255) NOT NULL UNIQUE,
    channeldesc         TEXT NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 11. Create the ContentProviderChannelMedia Table
CREATE TABLE IF NOT EXISTS ContentProviderChannelMedia (
                                                           chmedia_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- ContentProviderChannels (multiple)
                                                           channel_recid       BIGINT NOT NULL,
    -- MediaVolumes (multiple)
                                                           mediavl_recid       BIGINT NOT NULL,

                                                           channelviews        INT NOT NULL DEFAULT NULL,
                                                           record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 12. Create the MediaVolumeCheckOut Table
CREATE TABLE IF NOT EXISTS MediaVolumeCheckOut (
                                                   mchkout_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- UserAccounts (multiple) (user)
                                                   useracc_recid       BIGINT NOT NULL,
    -- ContentProviderChannelMedia (multiple)
                                                   chmedia_recid       BIGINT NOT NULL,

                                                   datecheckedout      DATE NOT NULL,,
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
CREATE TABLE IF NOT EXISTS MediaCompanies (
                                              company_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- ein taxno is a unique key
                                              ein_taxno           VARCHAR(50) NOT NULL UNIQUE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 22	Create the CompanyLocations Table
CREATE TABLE IF NOT EXISTS CompanyLocations (
                                                comploc_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaCompanies (multiple) (company)
                                                company_recid       BIGINT NOT NULL,
                                                location_addr1      VARCHAR(255) DEFAULT NULL,
    location_addr2      VARCHAR(255) DEFAULT NULL,
    location_city       VARCHAR(255) DEFAULT NULL,
    location_state      CHAR(2) DEFAULT NULL,
    location_zipcode    CHAR(5) DEFAULT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 23	Create the CompanyEmployees Table
CREATE TABLE IF NOT EXISTS CompanyEmployees
(
    comempl_recid    BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaCompanies (multiple) (company)
    company_recid    BIGINT NOT NULL,

    employee_ssn     CHAR(9) NOT NULL,
    record_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE = InnoDB;

-- 24   Create the CompanyDepartments Table
CREATE TABLE IF NOT EXISTS CompanyDepartments (
                                                  comdept_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaCompanies (multiple) (company)
                                                  company_recid       BIGINT NOT NULL,

                                                  deptname            VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 25	Create the LocationDepartments Tables
CREATE TABLE IF NOT EXISTS LocationDepartments (
                                                   locdept_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- CompanyLocations (multiple) (location)
                                                   comploc_recid       BIGINT NOT NULL,
    -- CompanyDepartments (multiple) (company)
                                                   comdept_recid       BIGINT NOT NULL,

                                                   deptname            VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 26	Create the LocationEmployees Tables
CREATE TABLE IF NOT EXISTS LocationEmployees (
                                                 locdept_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- CompanyLocations (multiple) (location)
                                                 comploc_recid       BIGINT NOT NULL,
    -- CompanyEmployees (multiple) (company)
                                                 comempl_recid       BIGINT NOT NULL,

                                                 record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 27	Create the DistibutionCenters Tables
CREATE TABLE IF NOT EXISTS DistibutionCenters (
                                                  distctr_recid         BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaCompanies (multiple) (company)
                                                  company_recid         BIGINT NOT NULL,

                                                  distcenter_addr1      VARCHAR(255) DEFAULT NULL,
    distcenter_addr2      VARCHAR(255) DEFAULT NULL,
    distcenter_city       VARCHAR(255) DEFAULT NULL,
    distcenter_state      CHAR(2) DEFAULT NULL,
    distcenter_zipcode    CHAR(5) DEFAULT NULL,
    record_timestamp      TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 28	Create the DistributionAssets Tables
CREATE TABLE IF NOT EXISTS DistributionAssets (
                                                  distast_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- DistibutionCenters (multiple) (location)
                                                  distctr_recid       BIGINT NOT NULL,
    -- DistibutionAssetType (multiple) (company)
                                                  assettp_recid       BIGINT NOT NULL,

                                                  manufacturer        VARCHAR(255) NOT NULL,
    serielnumber        VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 29   DistibutionAssetType
CREATE TABLE IF NOT EXISTS DistibutionAssetType (
                                                    assettp_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

                                                    assetdesc           VARCHAR(255) NOT NULL UNIQUE,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 30	Create the DistributionCenterNetworks Tables
CREATE TABLE IF NOT EXISTS DistributionCenterNetworks (
                                                          dstnetw_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- DistibutionCenters (multiple) (location)
                                                          distctr_recid       BIGINT NOT NULL,

                                                          telecomvendor       VARCHAR(255) NOT NULL,
    ipblock             VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 31	Create the DistributionCenterEmployeeCheckin Tables
CREATE TABLE IF NOT EXISTS DistributionCenterEmployeeCheckin (
                                                                 demchin_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- DistibutionCenters (multiple) (location)
                                                                 distctr_recid       BIGINT NOT NULL,

                                                                 checkindate         DATETIME NOT NULL,
                                                                 record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 32	Create the DistributionCenterEmployeeCheckOut Tables
CREATE TABLE IF NOT EXISTS DistributionCenterEmployeeCheckin (
                                                                 demchot_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- DistributionCenterEmployeeCheckin (multiple)
                                                                 distast_recid       BIGINT NOT NULL,

                                                                 checkoutdate        DATETIME NOT NULL,
                                                                 record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 33	Create the DistributionAssetConfigs Tables
CREATE TABLE IF NOT EXISTS DistributionAssetConfigs (
                                                        asstcfg_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- DistributionAssets (multiple)
                                                        demchin_recid       BIGINT NOT NULL,

                                                        config              TEXT NOT NULL,
                                                        record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 34   Create the EmployeePayroll Tables
CREATE TABLE IF NOT EXISTS EmployeePayroll (
                                               emppayr_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- CompanyEmployee (multiple)
                                               comempl_recid       BIGINT NOT NULL,

                                               employeepay         TEXT NOT NULL,
                                               record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 35	Create the EmployeePayrollTransactions Tables
CREATE TABLE IF NOT EXISTS EmployeePayrollTransactions (
                                                           pytrans_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- EmployeePayroll (multiple)
                                                           emppayr_recid       BIGINT NOT NULL,

                                                           paydate             DATETIME NOT NULL,
                                                           payamount           DECIMAL NOT NULL,
                                                           record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 36	Create the EmployeeExpenses Tables
CREATE TABLE IF NOT EXISTS EmployeeExpenses (
                                                emexpen_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- CompanyEmployee (multiple)
                                                comempl_recid       BIGINT NOT NULL,

                                                expensedate         DATETIME NOT NULL,
                                                expenseamount       DECIMAL NOT NULL,
                                                record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 37	Create the EmployeeExpensesTransactions Tables
CREATE TABLE IF NOT EXISTS EmployeeExpensesTransactions (
                                                            eptrans_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- EmployeeExpenses (multiple)
                                                            emexpen_recid       BIGINT NOT NULL,

                                                            transactdate        DATETIME NOT NULL,
                                                            transactamount      DECIMAL NOT NULL,
                                                            record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 38	Create the MediaVendors Tables
CREATE TABLE IF NOT EXISTS MediaVendors (
                                            medvend_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

                                            vendorname          VARCHAR(255) NOT NULL,
    vendordesc          VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 39	Create the MediaVendorTransactions Tables
CREATE TABLE IF NOT EXISTS MediaVendorTransactions (
                                                       medvend_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- MediaVendors (multiple)
                                                       medvend_recid       BIGINT NOT NULL,

                                                       transactdesc        VARCHAR(255) NOT NULL,
    transactamount      VARCHAR(255) NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;

-- 40	Create the DistributionCenterNotifications Tables
CREATE TABLE IF NOT EXISTS DistributionCenterNotifications (
                                                               distntf_recid       BIGINT AUTO_INCREMENT PRIMARY KEY,

    -- DistibutionCenters (multiple) (location)
                                                               distctr_recid       BIGINT NOT NULL,

                                                               notification        VARCHAR(255) NOT NULL,
    notificationdate    DATETIME NOT NULL,
    record_timestamp    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
    ) ENGINE=InnoDB;


-- 2.21	MediaCompanies
-- 2.22	CompanyLocations
-- 2.23	CompanyEmployees
-- 2.24 CompanyDepartments
-- 2.25	LocationDepartments
-- 2.26	LocationEmployees
-- 2.27	DistibutionCenters
-- 2.28	DistributionAssets
-- 2.29 DistibutionAssetType
-- 2.30	DistributionCenterNetworks
-- 2.31	DistributionCenterEmployeeCheckin
-- 2.32	DistributionCenterEmployeeCheckOut
-- 2.33	DistributionAssetConfigs
-- 2.34 EmployeePayroll
-- 2.35	EmployeePayrollTransactions
-- 2.36	EmployeeExpenses
-- 2.37	EmployeeExpenseTransactions
-- 2.38	MediaVendors
-- 2.39	MediaVendorTransactions
-- 2.40	DistributionCenterNotifications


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