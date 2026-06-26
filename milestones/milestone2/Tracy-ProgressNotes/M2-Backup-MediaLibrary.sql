/**
 * Media Library System
 * --> CSC675 Database Development
 * --> Tracy S Brown, Normalized Database Prototype Design
 */

-- Delete database: MediaLibrarySystem;
DROP DATABASE IF EXISTS MediaLibrarySystem;

-- Create a new database: MediaLibrarySystem
CREATE DATABASE IF NOT EXISTS MediaLibrarySystem;

USE MediaLibrarySystem;


-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.AccountTypePermissions
(
    acctype_perm_code   char(4)                                     not null
        primary key,

    acctype_perm_desc   varchar(255)                                not null,
    record_timestamp    timestamp       default current_timestamp() null,

    constraint uq_typedesc_AccountTypePermissions unique (acctype_perm_desc)
);

/*
create table MediaLibrarySystem.AccountTypePermissionsTimeStamp
(
    acctype_perm_timestamp_recid int auto_increment
        primary key,
    acctype_perm_code            char(3)                               not null,
    record_timestamp             timestamp default current_timestamp() null,

    constraint fk_acctype_perm_timestamp_recid_PermissionsTimeStamp foreign key (acctype_perm_code) references MediaLibrarySystem.AccountTypePermissions(acctype_perm_code),
    constraint uq_acctype_perm_code_PermissionsTimeStamp unique (acctype_perm_code)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.AccountTypes
(
    acctype_code        char(3)                                     not null
        primary key,

    acctype_perm_code   char(4)                                     not null,
    typedesc            varchar(255)                                not null,
    record_timestamp    timestamp       default current_timestamp() null,

    constraint uq_typedesc_AccountType unique (typedesc),

    constraint fk_acctype_perm_code_AccountTypes foreign key (acctype_perm_code) references MediaLibrarySystem.AccountTypePermissions(acctype_perm_code)
        on delete no action on update no action
);

/*
create table MediaLibrarySystem.AccountTypeTimeStamp
(
    acctype_timestamp_recid int auto_increment
        primary key,
    acctype_code            char(3)                               not null,
    record_timestamp    timestamp       default current_timestamp() null,

    constraint fk_acctype_code_AccountTypeTimeStamp foreign key (acctype_code) references MediaLibrarySystem.AccountType(acctype_code),
    constraint uq_acctype_code_AccountTypeTimeStamp unique (acctype_code)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.Users
(
    basuser_recid           int unsigned                                not null
        primary key,

    reguser_username        varchar(50)                                 not null,
    reguser_emailaddress    varchar(255)                                not null,
    record_timestamp        timestamp       default current_timestamp() null,

    constraint uq_reguser_username_Users unique (reguser_username),
    constraint uq_reguser_emailaddress_Users unique (reguser_emailaddress)
);

/*
create table MediaLibrarySystem.UsersTimeStamp
(
    basuser_timestamp_recid int auto_increment
        primary key,
    basuser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_basuser_recid_UsersTimeStamp foreign key (basuser_recid) references MediaLibrarySystem.Users(basuser_recid),
    constraint uq_basuser_recid_UsersTimeStamp unique (basuser_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserPasswords
(
    userpas_recid       int unsigned                                not null
        primary key,

    basuser_recid       int unsigned                                not null,
    userpas_password    char(40)                                    not null,
    record_timestamp    timestamp       default current_timestamp() null,

    constraint fk_basuser_recid_UserPasswords foreign key (basuser_recid) references MediaLibrarySystem.Users(basuser_recid)
        on delete no action on update no action,
    constraint uq_basuser_recid_UserPasswords unique (basuser_recid)
);

/*
create table MediaLibrarySystem.UserPasswordsTimeStamp
(
    userpas_timestamp_recid int auto_increment
        primary key,
    userpas_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_userpas_recid_UserPasswordsTimeStamp foreign key (userpas_recid) references MediaLibrarySystem.UserPasswords(userpas_recid),
    constraint uq_userpas_recid_UserPasswordsTimeStamp unique (userpas_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.RegisteredUsers
(
    reguser_recid       int unsigned                      not null
        primary key,

    basuser_recid       int unsigned                      not null,
    reguser_firstname   varchar(255) default 'FIRST NAME' not null,
    reguser_lastname    varchar(255) default 'LAST NAME'  not null,
    record_timestamp    timestamp default current_timestamp() null,

    constraint fk_basuser_recid_RegisteredUsers foreign key (basuser_recid) references MediaLibrarySystem.Users(basuser_recid)
        on update no action on delete no action,
    constraint uq_basuser_recid_RegisteredUsers unique (basuser_recid)
);

/*
create table MediaLibrarySystem.RegisteredUsersTimeStamp
(
    reguser_timestamp_recid int auto_increment
        primary key,
    reguser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_reguser_recid_RegisteredUsersTimeStamp foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers(reguser_recid),
    constraint uq_reguser_recid_RegisteredUsersTimeStamp unique (reguser_recid)
);
*/

-- 3NF
-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.AddressStateCities
(
    statecity_recid     int unsigned                            not null
        primary key,

    addr_state          char(2)                                 not null,
    addr_city           varchar(255)                            not null,
    record_timestamp    timestamp   default current_timestamp() null
);

/*
create table MediaLibrarySystem.AddressStateCitiesTimeStamp
(
    statecity_timestamp_recid int auto_increment
        primary key,
    statecity_recid           int                                   not null,
    record_timestamp          timestamp default current_timestamp() null,

    constraint fk_statecity_recid_AddressStateCitiesTimeStamp foreign key (statecity_recid) references MediaLibrarySystem.AddressStateCities(statecity_recid),
    constraint uq_statecity_recid_AddressStateCitiesTimeStamp unique (statecity_recid)
);
*/

-- 1NF (street address might not be atomic)
-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.RegisteredUserAddresses
(
    reguseraddr_recid        int unsigned                               not null
        primary key,

    reguser_recid            int unsigned                               not null,
    statecity_recid          int unsigned                               not null,
    reguser_street_address_1 varchar(255)                               not null,
    reguser_street_address_2 varchar(255)                               null,
    reguser_zipcode          char(5)                                    not null,
    record_timestamp            timestamp   default current_timestamp() null,

    constraint fk_statecity_recid_RegisteredUserAddresses foreign key (statecity_recid) references MediaLibrarySystem.AddressStateCities(statecity_recid)
        on update no action on delete no action,

    constraint fk_reguser_recid_RegisteredUserAddresses foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers(reguser_recid)
        on update no action on delete no action,

    constraint uq_reguser_recid_RegisteredUserAddresses unique (reguser_recid)
);

/*
create table MediaLibrarySystem.RegisteredUsersAddressesTimeStamp
(
    reguseraddr_timestamp_recid int auto_increment
        primary key,
    reguseraddr_recid           int                                   not null,
    record_timestamp            timestamp default current_timestamp() null,

    constraint fk_reguseraddr_recid_RegisteredUsersAddressesTimeStamp foreign key (reguseraddr_recid) references MediaLibrarySystem.RegisteredUserAddresses(reguseraddr_recid),
    constraint uq_reguseraddr_recid_RegisteredUsersAddressesTimeStamp unique (reguseraddr_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccounts
(
    useracc_recid       int unsigned                            not null
        primary key,

    reguser_recid       int unsigned                            not null,
    acctype_code        char(3)                                 not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint fk_reguser_recid_UserAccounts foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers(reguser_recid)
        on update no action on delete no action,

    constraint fk_acctype_code_UserAccounts foreign key (acctype_code) references MediaLibrarySystem.AccountTypes(acctype_code)
        on update no action on delete no action,

    constraint uq_reguser_recid_UserAccounts unique (reguser_recid)
);

/*
create table MediaLibrarySystem.UserAccountsTimeStamp
(
    useracc_timestamp_recid int auto_increment
        primary key,
    useracc_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_useracc_recid_UserAccountsTimeStamp foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts(useracc_recid),
    constraint uq_useracc_recid_UserAccountsTimeStamp unique (useracc_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserSessions
(
    usrsession_recid    int unsigned                            not null
         primary key,

    useracc_recid       int unsigned                            not null,
    sessionkey          char(32)                                not null,
    isactive            tinyint(1)                              not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint fk_useracc_recid_UserSessions foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts(useracc_recid)
        on update no action on delete no action,

    constraint uq_sessionkey_UserSessions unique (sessionkey)
);

/*
create table MediaLibrarySystem.UserSessionsTimeStamp
(
    usrsession_timestamp_recid int auto_increment
        primary key,
    usrsession_recid           int                                   not null,
    record_timestamp           timestamp default current_timestamp() null,

    constraint fk_usrsession_recid_UserSessionsTimeStamp foreign key (usrsession_recid) references MediaLibrarySystem.UserSessions(usrsession_recid),
    constraint uq_usrsession_recid_UserSessionsTimeStamp unique (usrsession_recid)
);
 */

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserSessionLogins
(
    usrsession_login_recid  int unsigned                            not null
        primary key,

    usrsession_recid        int unsigned                            not null,
    login_timestamp         timestamp   default current_timestamp() null,

    constraint fk_usrsession_recid_UserSessionLogins foreign key (usrsession_recid) references MediaLibrarySystem.UserSessions(usrsession_recid)
        on update no action on delete no action,

    constraint uq_usrsession_recid_UserSessionLogins unique (usrsession_recid)
);

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserSessionLogouts
(
    usrsession_logouts_recid int unsigned                           not null
        primary key,

    usrsession_recid         int unsigned                           not null,
    logout_timestamp         timestamp  default current_timestamp() null,

    constraint fk_usrsession_recid_UserSessionLogouts foreign key (usrsession_recid) references MediaLibrarySystem.UserSessions(usrsession_recid)
        on update no action on delete no action,

    constraint uq_usrsession_recid_UserSessionLogouts unique (usrsession_recid)
);

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.PaymentDefinitionTypes
(
    paymentdeftype_code char(4)                                 not null
        primary key,

    paymentdeftype_desc varchar(255)                            not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint paymentdeftype_desc_PaymentDefinitionTypes unique (paymentdeftype_desc)
);

/*
create table MediaLibrarySystem.PaymentDefinitionTypesTimeStamp
(
    paymentdeftype_code_timestamp_recid int auto_increment
        primary key,
    paymentdeftype_code                 char(4)                               not null,
    record_timestamp                    timestamp default current_timestamp() null,

    constraint fk_paymentdeftype_code_PaymentDefinitionTypesTimeStamp foreign key (paymentdeftype_code) references MediaLibrarySystem.PaymentDefinitionTypes(paymentdeftype_code),
    constraint uq_paymentdeftype_code_PaymentDefinitionTypesTimeStamp unique (paymentdeftype_code)
);
*/

-- 2NF
-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountPaymentDefinitions
(
    useracc_paymentdef_recid    int unsigned                            not null
        primary key,

    useracc_recid               int unsigned                            not null,
    paymentdeftype_code         char(4)                                 not null,
    creditcardnumber            char(16)                                not null,
    creditcardexpmonth          char(2)                                 not null,
    creditcardexpyear           char(4)                                 not null,
    creditcardcode              char(3)                                 not null,
    record_timestamp            timestamp   default current_timestamp() null,

    constraint fk_useracc_recid_UserAccountPaymentDefinitions foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts(useracc_recid)
        on update no action on delete no action,

    constraint creditcardnumber_UserAccountPaymentDefinitions unique (creditcardnumber),

    constraint fk_paymentdeftype_code_UserAccountPaymentDefinitions foreign key (paymentdeftype_code) references MediaLibrarySystem.PaymentDefinitionTypes(paymentdeftype_code)
        on update no action on delete no action,

    constraint uq_useracc_recid_UserAccountPaymentDefinitions unique (useracc_recid)
);

/*
create table MediaLibrarySystem.UserAccountPaymentDefinitionsTimeStamp
(
    useracc_paymentdef_timestamp_recid int auto_increment
        primary key,
    useracc_paymentdef_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,

    constraint fk_useracc_paymentdef_recid_DefinitionsTimeStamp foreign key (useracc_paymentdef_recid) references MediaLibrarySystem.UserAccountPaymentDefinitions(useracc_paymentdef_recid),
    constraint uq_useracc_paymentdef_recid_DefinitionsTimeStamp unique (useracc_paymentdef_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.ContentProviderChannels
(
    channel_recid       int unsigned                            not null
        primary key,

    owner_useracc_recid int unsigned                            not null, -- owner of the channel not the subscriber
    channel_name        varchar(255)                            not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint channel_name_ContentProviderChannels unique (channel_name)
);

/*
create table MediaLibrarySystem.ContentProviderChannelsTimeStamp
(
    channel_timestamp_recid int auto_increment
        primary key,
    channel_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_channel_recid_ContentProviderChannelsTimeStamp foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels(channel_recid),
    constraint uq_channel_recid_ContentProviderChannelsTimeStamp unique (channel_recid)
);
 */

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountSubscriptions
(
    useracc_subr_recid  int unsigned                            not null
        primary key,

    useracc_recid       int unsigned                            not null,
    channel_recid       int unsigned                            not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint fk_useracc_recid_UserAccountSubscriptions foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts(useracc_recid)
        on update no action on delete no action,

    constraint fk_channel_recid_UserAccountSubscriptions foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels(channel_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.UserAccountSubscriptionsTimeStamp
(
    useracc_subr_timestamp_recid int auto_increment
        primary key,
    useracc_subr_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,

    constraint fk_useracc_subr_recid_UserAccountSubscriptionsTimeStamp foreign key (useracc_subr_recid) references MediaLibrarySystem.UserAccountSubscriptions(useracc_subr_recid),
    constraint uq_useracc_subr_recid_UserAccountSubscriptionsTimeStamp unique (useracc_subr_recid)
);
 */

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountEnableSubscriptions
(
    useracc_subr_enable_recid   int unsigned                            not null
        primary key,

    useracc_subr_recid          int unsigned                            not null,
    is_enabled                  tinyint(1)                              not null,
    record_timestamp            timestamp   default current_timestamp() null,

    constraint fk_useracc_subr_recid_UserAccountEnableSubscriptions foreign key (useracc_subr_recid) references MediaLibrarySystem.UserAccountSubscriptions(useracc_subr_recid)
        on update no action on delete no action,

    constraint uq_useracc_subr_recid_UserAccountEnableSubscriptions unique (useracc_subr_recid)
);

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountPaymentDefinitionSubscriptions
(
    useracc_paymentdef_subr_recid   int unsigned                            not null
        primary key,

    useracc_subr_recid              int unsigned                            not null,
    useracc_paymentdef_recid        int unsigned                            not null,
    record_timestamp                timestamp   default current_timestamp() null,

    constraint fk_useracc_subr_recid_PaymentDefinitionSubscriptions foreign key (useracc_subr_recid) references MediaLibrarySystem.UserAccountSubscriptions(useracc_subr_recid)
        on update no action on delete no action,

    constraint fk_useracc_paymentdef_recid_PaymentDefinitionSubscriptions foreign key (useracc_paymentdef_recid) references MediaLibrarySystem.UserAccountPaymentDefinitions(useracc_paymentdef_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.UserAccountPaymentDefinitionSubscriptionsTimeStamp
(
    useracc_paymentdef_subr_timestamp_recid int auto_increment
        primary key,
    useracc_paymentdef_subr_recid           int                                   not null,
    record_timestamp                        timestamp default current_timestamp() null,

    constraint fk_useracc_paymentdef_subr_recid_DefinitionSubscrTimeStamp foreign key (useracc_paymentdef_subr_recid) references MediaLibrarySystem.UserAccountPaymentDefinitionSubscriptions(useracc_paymentdef_subr_recid),
    constraint uq_useracc_paymentdef_subr_recid_DefinitionSubscrTimeStamp unique (useracc_paymentdef_subr_recid)
);
 */

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountPaymentTransactions
(
    usracc_paytrans_recid           int unsigned                            not null
        primary key,

    useracc_paymentdef_subr_recid   int unsigned                            not null,
    paymentamount                   decimal                                 not null,
    record_timestamp                timestamp   default current_timestamp() null,

    constraint fk_useracc_paymentdef_subr_recid_AccountPaymentTransactions foreign key (useracc_paymentdef_subr_recid) references MediaLibrarySystem.UserAccountPaymentDefinitionSubscriptions(useracc_paymentdef_subr_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.UserAccountPaymentTransactionsTimeStamp
(
    usracc_paytrans_timestamp_recid int auto_increment
        primary key,
    usracc_paytrans_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,

    constraint fk_usracc_paytrans_recid_PaymentTransactionsTimeStamp foreign key (usracc_paytrans_recid) references MediaLibrarySystem.UserAccountPaymentTransactions(usracc_paytrans_recid),
    constraint uq_usracc_paytrans_recid_PaymentTransactionsTimeStamp unique (usracc_paytrans_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountPaymentTransactionsDates
(
    usracc_paytrans_date_recid  int unsigned                            not null
        primary key,

    usracc_paytrans_recid       int unsigned                            not null,
    paymentdate                 date                                    not null,
    record_timestamp            timestamp   default current_timestamp() null,

    constraint fk_usracc_paytrans_recid_UserAccountPaymentTransactionsDates foreign key (usracc_paytrans_recid) references MediaLibrarySystem.UserAccountPaymentTransactions(usracc_paytrans_recid)
        on update no action on delete no action
);

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountPaymentTransactionConfirmations
(
    usracc_paytrans_confirm_recid   int unsigned                            not null
        primary key,

    usracc_paytrans_recid           int unsigned                            not null,
    is_confirmed                    tinyint(1)                              not null,
    record_timestamp                timestamp   default current_timestamp() null,

    constraint fk_usracc_paytrans_timestamp_recid_TransactionConfirmations foreign key (usracc_paytrans_recid) references MediaLibrarySystem.UserAccountPaymentTransactions(usracc_paytrans_recid)
        on update no action on delete no action,

    constraint uq_usracc_paytrans_recid_TransactionConfirmations unique (usracc_paytrans_recid)
);

/*
create table MediaLibrarySystem.MediaTypesTimeStamp
(
    medtype_timestamp_recid int auto_increment
        primary key,
    medtype_code            char(4)                               not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_medtype_code_MediaTypesTimeStamp foreign key (medtype_code) references MediaLibrarySystem.MediaTypes(medtype_code),
    constraint uq_medtype_code_MediaTypesTimeStamp unique (medtype_code)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaTypesPlayers
(
    medtype_player_recid    int unsigned                            not null
    primary key,

    medtype_code            char(4)                                 not null,
    media_player            varchar(255)                            not null,
    record_timestamp        timestamp   default current_timestamp() null,

    constraint uq_medtype_code_MediaTypesPlayers unique (medtype_code)
);

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaTypesImages
(
    medtype_image_recid     int unsigned                            not null
        primary key,

    medtype_code            char(4)                                 not null,
    media_image_filepath    varchar(255)                            not null,
    record_timestamp        timestamp   default current_timestamp() null,

    constraint uq_medtype_code_MediaTypesImages unique (medtype_code),
    constraint uq_media_image_filepath_MediaTypesImages unique (media_image_filepath)
);

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaTypes
(
    medtype_code            char(4)                                 not null
        primary key,
    mediatype               varchar(255)                            not null,
    medtype_player_recid    int unsigned                            not null,
    medtype_image_recid     int unsigned                            not null,
    record_timestamp    timestamp   default current_timestamp()     null,

    constraint uq_mediatype_MediaTypes unique (mediatype),

    constraint fk_medtype_player_recid_MediaTypes foreign key (medtype_player_recid) references MediaLibrarySystem.MediaTypesPlayers(medtype_player_recid)
        on update no action on delete no action,

    constraint fk_medtype_image_recid_MediaTypes foreign key (medtype_image_recid) references MediaLibrarySystem.MediaTypesImages(medtype_image_recid)
        on update no action on delete no action
);

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumes
(
    mediavl_recid       int unsigned                            not null
        primary key,

    medtype_code        char(4)                                 not null,
    volumename          varchar(50)                             not null,
    volumedesc          varchar(255)                            not null,
    volumefilepath      varchar(255)                            not null,
    volumesizemb        int unsigned default 0                  not null,
    volumeviews         int unsigned default 0                  not null,
    record_timestamp    timestamp    default current_timestamp() null,

    constraint fk_medtype_code_MediaVolumes foreign key (medtype_code) references MediaLibrarySystem.MediaTypes(medtype_code)
        on update no action on delete no action,

    constraint uq_volumefilepath_MediaVolumes unique (volumefilepath)
);

/*
create table MediaLibrarySystem.MediaVolumesTimeStamp
(
    mediavl_timestamp_recid int auto_increment
        primary key,
    mediavl_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_mediavl_recid_MediaVolumesTimeStamp foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes(mediavl_recid),
    constraint uq_mediavl_recid_MediaVolumesTimeStamp unique (mediavl_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeSystemClasses
(
    media_vol_catcode           char(3)                                 not null
        primary key,

    media_vol_catcode_parent    char(3)      default null,
    category                    varchar(255)                            not null,
    record_timestamp            timestamp    default current_timestamp() null,

    constraint uq_category_MediaVolumeSystemClasses unique (category)
);

/*
create table MediaLibrarySystem.MediaVolumeSystemClassesTimeStamp
(
    media_vol_catcode_timestamp_recid int auto_increment
        primary key,
    media_vol_catcode                 char(3) not null,
    record_timestamp                  timestamp default current_timestamp() null,

    constraint fk_media_vol_catcode_SystemClassesTimeStamp foreign key (media_vol_catcode) references MediaLibrarySystem.MediaVolumeSystemClasses(media_vol_catcode),
    constraint uq_media_vol_catcode_SystemClassesTimeStamp unique (media_vol_catcode)
);
 */

-- 2NF
-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeSystemDecimals
(
    media_sysdec_recid  int unsigned                             not null
        primary key,

    media_vol_catcode   char(3)                                  not null,
    mediasystemdecimal  char(3)                                  not null,
    decimaldesc         varchar(255)                             not null,
    record_timestamp    timestamp    default current_timestamp() null,

    constraint fk_media_vol_catcode_SystemDecimals foreign key (media_vol_catcode) references MediaLibrarySystem.MediaVolumeSystemClasses(media_vol_catcode)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeSystemDecimalsTimeStamp
(
    media_sysdec_timestamp_recid int auto_increment
        primary key,
    media_sysdec_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,

    constraint fk_media_sysdec_recid_SystemDecimalsTimeStamp foreign key (media_sysdec_recid) references MediaLibrarySystem.MediaVolumeSystemDecimals(media_sysdec_recid),
    constraint uq_media_sysdec_recid_SystemDecimalsTimeStamp unique (media_sysdec_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeUserAccounts
(
    useracc_mediavl_recid   int unsigned                             not null
        primary key,
    mediavl_recid           int unsigned                             not null,
    useracc_recid           int unsigned                             not null,
    record_timestamp        timestamp    default current_timestamp() null,

    constraint fk_mediavl_recid_MediaVolumeUserAccounts foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes(mediavl_recid)
        on update no action on delete no action,

    constraint uq_mediavl_recid_MediaVolumeUserAccounts unique (mediavl_recid)
);

/*
create table MediaLibrarySystem.MediaVolumeUserAccountsTimeStamp
(
    mediavl_useracc_timestamp_recid int auto_increment
        primary key,
    useracc_mediavl_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,

    constraint fk_useracc_mediavl_recid_AccountsTimeStamp foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts(useracc_mediavl_recid),
    constraint uq_useracc_mediavl_recid_AccountsTimeStamp unique (useracc_mediavl_recid)
);
 */

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeRankings
(
    media_rank_recid        int unsigned                            not null
        primary key,
    useracc_mediavl_recid   int unsigned                            not null,
    ranking                 char                                    not null,
    record_timestamp        timestamp    default current_timestamp() null,

    constraint fk_useracc_mediavl_recid_MediaVolumeRankings foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts(useracc_mediavl_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeRankingsTimeStamp
(
    media_rank_timestamp_recid      int auto_increment
        primary key,
    media_rank_recid                int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,

    constraint fk_media_rank_recid_MediaVolumeRankingsTimeStamp foreign key (media_rank_recid) references MediaLibrarySystem.MediaVolumeRankings(media_rank_recid),
    constraint uq_media_rank_recid_MediaVolumeRankingsTimeStamp unique (media_rank_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeRankingEvents
(
    media_rank_event_recid  int unsigned                             not null
        primary key,

    media_rank_recid        int unsigned                             not null,
    ranking_event           varchar(25)                              not null,
    record_timestamp        timestamp    default current_timestamp() null,

    constraint fk_media_rank_recid_MediaVolumeRankingEvents foreign key (media_rank_recid) references MediaLibrarySystem.MediaVolumeRankings(media_rank_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeRankingEventsTimeStamp
(
    media_rank_event_timestamp_recid      int auto_increment
        primary key,
    media_rank_event_recid                int                                   not null,
    record_timestamp                      timestamp default current_timestamp() null,

    constraint fk_media_rank_event_recid_VolumeRankingEventsTimeStamp foreign key (media_rank_event_recid) references MediaLibrarySystem.MediaVolumeRankingEvents(media_rank_event_recid),
    constraint uq_media_rank_event_recid_VolumeRankingEventsTimeStamp unique (media_rank_event_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.ContentProviderChannelMedia
(
    channel_media_recid     int unsigned                                not null
        primary key,
    channel_recid           int unsigned                                not null,
    mediavl_recid           int unsigned                                not null,
    record_timestamp        timestamp    default current_timestamp()    null,

    constraint fk_channel_recid_ContentProviderChannelMedia foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels(channel_recid)
        on update no action on delete no action,

    constraint fk_mediavl_recid_ContentProviderChannelMedia foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes(mediavl_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.ContentProviderChannelMediaTimeStamp
(
    channel_media_timestamp_recid int auto_increment
        primary key,
    channel_media_recid           int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,

    constraint fk_channel_media_recid_ProviderChannelMediaTimeStamp foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia(channel_media_recid),
    constraint uq_channel_media_recid_ProviderChannelMediaTimeStamp unique (channel_media_recid)
);
 */

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeCheckOuts
(
    mchkout_recid       int unsigned                                not null
        primary key,

    useracc_recid       int unsigned                                not null,
    channel_media_recid int unsigned                                not null,
    record_timestamp    timestamp    default current_timestamp()    null,

    constraint fk_useracc_recid_MediaVolumeCheckOuts foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts(useracc_recid)
        on update no action on delete no action,

    constraint fk_channel_media_recid_MediaVolumeCheckOuts foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia(channel_media_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeCheckOutsTimeStamp
(
    mchkout_media_timestamp_recid int auto_increment
        primary key,
    mchkout_recid                 int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,

    constraint fk_mchkout_recid_MediaVolumeCheckOutsTimeStamp foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts(mchkout_recid),
    constraint uq_mchkout_recid_MediaVolumeCheckOutsTimeStamp unique (mchkout_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeCheckOutNotifications
(
    mediavol_checkout_notification_recid    int unsigned                                not null
        primary key,

    mchkout_recid                           int  unsigned                               not null,
    notification                            varchar(255)                                not null,
    record_timestamp                        timestamp    default current_timestamp()    null,

    constraint fk_mchkout_recid_MediaVolumeCheckOutNotifications foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts(mchkout_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsTimeStamp
(
    mediavol_checkout_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkout_notification_recid           int                                   not null,
    record_timestamp                               timestamp default current_timestamp() null,

    constraint fk_mediavol_checkout_notification_recid_NotificationsTimeStamp foreign key (mediavol_checkout_notification_recid) references MediaLibrarySystem.MediaVolumeCheckOutNotifications(mediavol_checkout_notification_recid),
    constraint uq_mediavol_checkout_notification_recid_NotificationsTimeStamp unique (mediavol_checkout_notification_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDates
(
    mediavol_checkoutdate_notification_recid int unsigned                               not null
        primary key,

    mediavol_checkout_notification_recid     int unsigned                               not null,
    notificationdate                         date                                       not null,
    record_timestamp                         timestamp    default current_timestamp()   null,

    constraint fk_mediavol_checkout_notification_recid_NotificationsDates foreign key (mediavol_checkout_notification_recid) references MediaLibrarySystem.MediaVolumeCheckOutNotifications(mediavol_checkout_notification_recid)
        on update no action on delete no action

);

/*
create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDateTimeStamp
(
    mediavol_checkoutdate_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkoutdate_notification_recid           int                                   not null,
    record_timestamp                                   timestamp default current_timestamp() null,

    constraint fk_mediavol_checkoutdate_notification_recid_NotificDateTimeStamp foreign key (mediavol_checkoutdate_notification_recid) references MediaLibrarySystem.MediaVolumeCheckOutNotificationsDate(mediavol_checkoutdate_notification_recid),
    constraint uq_mediavol_checkoutdate_notification_recid_NotificDateTimeStamp unique (mediavol_checkoutdate_notification_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.ContentProviderChannelMediaViews
(
    channel_media_views_recid   int unsigned                                not null
        primary key,

    channel_media_recid         int unsigned                                not null,
    channelmedia_views          int default 0                               not null,
    record_timestamp            timestamp    default current_timestamp()    null,

    constraint fk_channel_media_recid_ContentProviderChannelMediaViews foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia(channel_media_recid)
        on update no action on delete no action,

    constraint uq_channel_media_recid_ContentProviderChannelMediaViews unique (channel_media_recid)
);

/*
create table MediaLibrarySystem.ContentProviderChannelMediaViewsTimeStamp
(
    channel_media_timestamp_recid int auto_increment
        primary key,
    channel_media_views_recid     int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,

    constraint fk_channel_media_views_recid_MediaViewsTimeStamp foreign key (channel_media_views_recid) references MediaLibrarySystem.ContentProviderChannelMediaViews(channel_media_views_recid),
    constraint uq_channel_media_views_recid_MediaViewsTimeStamp unique (channel_media_views_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.ContentProviderChannelDescriptions
(
    channel_desc_recid  int unsigned                            not null
        primary key,

    channel_recid       int unsigned                            not null,
    channel_desc        varchar(255)                            not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint fk_channel_recid_ContentProviderChannelDescriptions foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels(channel_recid)
        on update no action on delete no action,

    constraint uq_channel_recid_ContentProviderChannelDescriptions unique (channel_recid)
);

/*
create table MediaLibrarySystem.ContentProviderChannelDescriptionTimeStamp
(
    channel_desc_timestamp_recid int auto_increment
        primary key,
    channel_desc_recid           int  not null,
    record_timestamp             timestamp default current_timestamp() null,

    constraint fk_channel_desc_recid_ChannelDescriptionTimeStamp foreign key (channel_desc_recid) references MediaLibrarySystem.ContentProviderChannelDescription(channel_desc_recid),
    constraint uq_channel_desc_recid_ChannelDescriptionTimeStamp unique (channel_desc_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeCheckOutDates
(
    mchkout_date_recid  int unsigned                            not null
        primary key,

    mchkout_recid       int unsigned                            not null,
    datecheckedout      date                                    not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint fk_mchkout_recid_MediaVolumeCheckOutDates foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts(mchkout_recid)
        on update no action on delete no action,

    constraint uq_mchkout_recid_MediaVolumeCheckOutDates unique (mchkout_recid)
);

/*
create table MediaLibrarySystem.MediaVolumeCheckOutDatesTimeStamp
(
    mchkout_date_timestamp_recid int auto_increment
        primary key,
    mchkout_date_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,

    constraint fk_mchkout_date_recid_MediaVolumeCheckOutDatesTimeStamp foreign key (mchkout_date_recid) references MediaLibrarySystem.MediaVolumeCheckOutDates(mchkout_date_recid),
    constraint uq_mchkout_date_recid_MediaVolumeCheckOutDatesTimeStamp unique (mchkout_date_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeCheckInDates
(
    mchekin_date_recid  int unsigned                            not null
        primary key,

    mchkout_recid       int unsigned                            not null,
    datecheckedin       date                                    not null,
    record_timestamp    timestamp   default current_timestamp() null,

    constraint fk_mchkout_recid_MediaVolumeCheckInDates foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts(mchkout_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeCheckInTimeStamp
(
    mchekin_timestamp_recid int auto_increment
        primary key,
    mchekin_date_recid      int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,

    constraint fk_mchekin_date_recid_MediaVolumeCheckInTimeStamp foreign key (mchekin_date_recid) references MediaLibrarySystem.MediaVolumeCheckInDate(mchekin_date_recid),
    constraint uq_mchekin_date_recid_MediaVolumeCheckInTimeStamp unique (mchekin_date_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeCheckInTotalDays
(
    mediacheckin_datedays_recid int unsigned                                not null
        primary key,

    mchekin_date_recid          int unsigned                                not null,
    totaldayscheckedout         int unsigned    default 0                   not null,
    record_timestamp            timestamp       default current_timestamp() null,

    constraint fk_mchekin_date_recid_MediaVolumeCheckInTotalDays foreign key (mchekin_date_recid) references MediaLibrarySystem.MediaVolumeCheckInDates(mchekin_date_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeCheckInTotalDaysTimeStamp
(
    mediacheckin_totaldays_timestamp_recid int auto_increment
        primary key,
    mediacheckin_datedays_recid            int                                   not null,
    record_timestamp                       timestamp default current_timestamp() null,

    constraint fk_mediacheckin_datedays_recid_CheckInTotalDaysTimeStamp foreign key (mediacheckin_datedays_recid) references MediaLibrarySystem.MediaVolumeCheckInTotalDays(mediacheckin_datedays_recid),
    constraint uq_mediacheckin_datedays_recid_CheckInTotalDaysTimeStamp unique (mediacheckin_datedays_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeCatalogs
(
    mediavl_catalog_recid int unsigned                          not null
        primary key,

    mediavl_recid         int unsigned                          not null,
    media_sysdec_recid    int unsigned                          not null,
    cutternumber          char(3)                               not null,
    record_timestamp      timestamp default current_timestamp() null,

    constraint fk_mediavl_recid_MediaVolumeCatalogs foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes(mediavl_recid)
        on update no action on delete no action,

    constraint uq_mediavl_recid_MediaVolumeCatalog unique (mediavl_recid),

    constraint fk_media_sysdec_recid_MediaVolumeCatalog foreign key (media_sysdec_recid) references MediaLibrarySystem.MediaVolumeSystemDecimals(media_sysdec_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeCatalogTimeStamp
(
    mediavl_catalog_timestamp_recid int auto_increment
        primary key,
    mediavl_catalog_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,

    constraint fk_mediavl_catalog_recid_MediaVolumeCatalogTimeStamp foreign key (mediavl_catalog_recid) references MediaLibrarySystem.MediaVolumeCatalog(mediavl_catalog_recid),
    constraint uq_mediavl_catalog_recid_MediaVolumeCatalogTimeStamp unique (mediavl_catalog_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaUploadTransactionsDates
(
    media_uploadtrnx_date_recid int unsigned                            not null
        primary key,

    useracc_mediavl_recid       int unsigned                            not null,
    trnx_dateuploaded           date                                    not null,
    record_timestamp            timestamp   default current_timestamp() null,

    constraint fk_useracc_mediavl_recid_MediaUploadTransactionsDate foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts(useracc_mediavl_recid)
        on update no action on delete no action,

    constraint uq_useracc_mediavl_recid_MediaUploadTransactionsDate unique (useracc_mediavl_recid)
);

/*
create table MediaLibrarySystem.MediaUploadTransactionsDatesTimeStamp
(
    media_uploadtrnx_date_timestamp_recid int auto_increment
        primary key,
    media_uploadtrnx_date_recid           int                                   not null,
    record_timestamp                      timestamp default current_timestamp() null,

    constraint fk_media_uploadtrnx_date_recid_TransactionsDateTimeStamp foreign key (media_uploadtrnx_date_recid) references MediaLibrarySystem.MediaUploadTransactionsDates(media_uploadtrnx_date_recid),
    constraint media_uploadtrnx_date_recid_TransactionsDateTimeStamp unique (media_uploadtrnx_date_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaUploadTransactionsEvents
(
    media_uploadtrnx_event_recid    int unsigned                            not null
        primary key,

    useracc_mediavl_recid           int unsigned                            not null,
    media_tranx_event               varchar(25)                             not null,
    record_timestamp                timestamp   default current_timestamp() null,

    constraint fk_useracc_mediavl_recid_MediaUploadTransactionsEvents foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts(useracc_mediavl_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaUploadTransactionsEventsTimeStamp
(
    media_uploadtrnx_date_timestamp_recid int auto_increment
        primary key,
    media_uploadtrnx_date_recid           int not null,
    record_timestamp                      timestamp default current_timestamp() null,

    constraint fk_media_uploadtrnx_date_recid_TransactionsEventsTimeStamp foreign key (media_uploadtrnx_date_recid) references MediaLibrarySystem.MediaUploadTransactionsEvents(media_uploadtrnx_event_recid),
    constraint uq_media_uploadtrnx_date_recid_TransactionsEventsTimeStamp unique (media_uploadtrnx_date_timestamp_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaVolumeReviews
(
    media_reviews_recid     int unsigned                            not null
        primary key,

    useracc_mediavl_recid   int unsigned                            not null,
    media_review            varchar(300)                            not null,
    record_timestamp        timestamp   default current_timestamp() null,

    constraint fk_useracc_mediavl_recid_MediaVolumeReviews foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts(useracc_mediavl_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaVolumeReviewsTimeStamp
(
    media_reviews_timestamp_recid int auto_increment
        primary key,
    media_reviews_recid           int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,

    constraint fk_media_reviews_recid_MediaVolumeReviewsTimeStamp foreign key (media_reviews_recid) references MediaLibrarySystem.MediaVolumeReviews(media_reviews_recid),
    constraint uq_media_reviews_recid_MediaVolumeReviewsTimeStamp unique (media_reviews_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountMessages
(
    usracc_message_recid int unsigned not null
        primary key,

    useracc_recid        int unsigned                            not null,
    user_message         varchar(255)                            not null,
    is_read              tinyint(1)                              not null,
    record_timestamp     timestamp  default current_timestamp()  null,

    constraint fk_useracc_recid_UserAccountMessages foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts(useracc_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.UserAccountMessagesTimeStamp
(
    usracc_message_timestamp_recid int auto_increment
        primary key,
    usracc_message_recid           int                                   not null,
    record_timestamp               timestamp default current_timestamp() null,

    constraint fk_usracc_message_recid_UserAccountMessagesTimeStamp foreign key (usracc_message_recid) references MediaLibrarySystem.UserAccountMessages(usracc_message_recid),
    constraint uq_usracc_message_recid_UserAccountMessagesTimeStamp unique (usracc_message_recid)
);
*/

-- [X] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.UserAccountMessageEvents
(
    usracc_message_event_recid  int unsigned                            not null
        primary key,

    usracc_message_recid        int unsigned                            not null,
    message_event               varchar(255)                            not null,
    record_timestamp            timestamp  default current_timestamp()  null,

    constraint fk_usracc_message_event_recid_UserAccountMessageEvents foreign key (usracc_message_recid) references MediaLibrarySystem.UserAccountMessages(usracc_message_recid)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.UserAccountMessageEventsTimeStamp
(
    usracc_message_event_timestamp_recid int auto_increment
        primary key,
    usracc_message_event_recid           int                                   not null,
    record_timestamp                     timestamp default current_timestamp() null,

    constraint fk_usracc_message_event_recid_MessageEventsTimeStamp foreign key (usracc_message_event_recid) references MediaLibrarySystem.UserAccountMessageEvents(usracc_message_event_recid),
    constraint uq_usracc_message_event_recid_MessageEventsTimeStamp unique (usracc_message_event_recid)
);
*/

/*
create table MediaLibrarySystem.MediaAccessEventTypes
(
    mediaacc_eventtypecode  char(3)                                 not null
        primary key,

    mediaevent_desc         varchar(255)                            not null,
    record_timestamp        timestamp  default current_timestamp()  null
);
*/

/*
create table MediaLibrarySystem.MediaAccessEventTypeTimeStamp
(
    mediaevent_code_timestamp_recid int auto_increment
        primary key,
    mediaevent_code                 char(3)                               not null,
    record_timestamp                timestamp default current_timestamp() null,

    constraint fk_mediaevent_code_MediaAccessEventTypeTimeStamp foreign key (mediaevent_code) references MediaLibrarySystem.MediaAccessEventTypes(mediaevent_code),
    constraint uq_mediaevent_code_MediaAccessEventTypeTimeStamp unique (mediaevent_code)
);
*/

-- [ ] inserts, m2_MediaLibrary_Inserts.sql
create table MediaLibrarySystem.MediaAccessEventCodes
(
    mediaevent_code     char(3)                                 not null
        primary key,

    mediaevent_desc     varchar(255)                            not null,
    record_timestamp    timestamp  default current_timestamp()  null,

    constraint uq_mediaevent_code_MediaAccessEventCodes unique (mediaevent_desc)
);

/*
create table MediaLibrarySystem.MediaAccessEventCodesTimeStamp
(
    mediaevent_code_timestamp_recid int auto_increment
        primary key,
    mediaevent_code                 char(3)                                   not null,
    record_timestamp                timestamp default current_timestamp() null,

    constraint fk_mediaevent_code_MediaAccessEventCodesTimeStamp foreign key (mediaevent_code) references MediaLibrarySystem.MediaAccessEventCodes(mediaevent_code),
    constraint uq_mediaevent_code_MediaAccessEventCodesTimeStamp unique (mediaevent_code)
);
*/

create table MediaLibrarySystem.MediaAccessEvents
(
    media_accessevents_recid    int unsigned                            not null
        primary key,

    useracc_mediavl_recid       int unsigned                            not null,
    mediaevent_code             char(3)                                 not null,
    record_timestamp            timestamp  default current_timestamp()  null,

    constraint fk_useracc_mediavl_recid_MediaAccessEvents foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts(useracc_mediavl_recid)
        on update no action on delete no action,

    constraint fk_mediaevent_code_recid_MediaAccessEvents foreign key (mediaevent_code) references MediaLibrarySystem.MediaAccessEventCodes(mediaevent_code)
        on update no action on delete no action
);

/*
create table MediaLibrarySystem.MediaAccessEventsTimeStamp
(
    media_accessevents_timestamp_recid int auto_increment
        primary key,
    media_accessevents_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,

    constraint fk_media_accessevents_recid_MediaAccessEventsTimeStamp foreign key (media_accessevents_recid) references MediaLibrarySystem.MediaAccessEvents(media_accessevents_recid),
    constraint uq_media_accessevents_recid_MediaAccessEventsTimeStamp unique (media_accessevents_recid)
);
*/
