-- Delete database: MediaLibrarySystem;
DROP DATABASE IF EXISTS MediaLibrarySystem;

-- Create a new database: MediaLibrarySystem
CREATE DATABASE MediaLibrarySystem;



create table MediaLibrarySystem.Users
(
    basuser_recid        int auto_increment
        primary key,
    reguser_username     varchar(50)  not null,
    reguser_emailaddress varchar(255) not null,
    constraint reguser_emailaddress
        unique (reguser_emailaddress),
    constraint reguser_username
        unique (reguser_username)
);

create table MediaLibrarySystem.UsersTimeStamp
(
    basuser_timestamp_recid int auto_increment
        primary key,
    basuser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint basuser_recid
        unique (basuser_recid)
);

create table MediaLibrarySystem.UserPasswords
(
    userpas_recid    int auto_increment
        primary key,
    basuser_recid    int      not null,
    userpas_password char(56) not null,
    constraint basuser_recid
        unique (basuser_recid)
);

create table MediaLibrarySystem.UserPasswordsTimeStamp
(
    userpas_timestamp_recid int auto_increment
        primary key,
    userpas_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint userpas_recid
        unique (userpas_recid)
);

create table MediaLibrarySystem.RegisteredUsers
(
    reguser_recid     int auto_increment
        primary key,
    basuser_recid     int                               not null,
    reguser_firstname varchar(255) default 'FIRST NAME' not null,
    reguser_lastname  varchar(255) default 'LAST NAME'  not null,
    constraint basuser_recid
        unique (basuser_recid)
);

create table MediaLibrarySystem.RegisteredUsersTimeStamp
(
    reguser_timestamp_recid int auto_increment
        primary key,
    reguser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint reguser_recid
        unique (reguser_recid)
);

create table MediaLibrarySystem.RegisteredUserAddresses
(
    reguseraddr_recid        int auto_increment
        primary key,
    reguser_recid            int          not null,
    statecity_recid          int          not null,
    reguser_street_address_1 varchar(255) null,
    reguser_street_address_2 varchar(255) null,
    reguser_zipcode          char(5)      null,
    constraint reguser_recid
        unique (reguser_recid)
);

create table MediaLibrarySystem.RegisteredUsersAddressesTimeStamp
(
    reguseraddr_timestamp_recid int auto_increment
        primary key,
    reguseraddr_recid           int                                   not null,
    record_timestamp            timestamp default current_timestamp() null,
    constraint reguseraddr_recid
        unique (reguseraddr_recid)
);

create table MediaLibrarySystem.AddressStateCities
(
    statecity_recid int auto_increment
        primary key,
    reguser_state   char(2)      null,
    reguser_city    varchar(255) null
);

create table MediaLibrarySystem.AddressStateCitiesTimeStamp
(
    statecity_timestamp_recid int auto_increment
        primary key,
    statecity_recid           int                                   not null,
    record_timestamp          timestamp default current_timestamp() null,
    constraint statecity_recid
        unique (statecity_recid)
);

create table MediaLibrarySystem.UserAccounts
(
    useracc_recid int auto_increment
        primary key,
    reguser_recid int     not null,
    acctype_code  char(3) not null,
    constraint reguser_recid
        unique (reguser_recid)
);

create table MediaLibrarySystem.UserAccountsTimeStamp
(
    useracc_timestamp_recid int auto_increment
        primary key,
    useracc_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint useracc_recid
        unique (useracc_recid)
);

create table MediaLibrarySystem.UserAccountSubscriptions
(
    useracc_subr_recid int auto_increment
        primary key,
    useracc_recid      int not null,
    channel_recid      int not null
);

create table MediaLibrarySystem.UserAccountSubscriptionsTimeStamp
(
    useracc_subr_timestamp_recid int auto_increment
        primary key,
    useracc_subr_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint useracc_subr_recid
        unique (useracc_subr_recid)
);

create table MediaLibrarySystem.UserSessions
(
    usrsession_recid int auto_increment
        primary key,
    useracc_recid    int        not null,
    sessionkey       char(32)   not null,
    isactive         tinyint(1) not null,
    constraint sessionkey
        unique (sessionkey),
    constraint useracc_recid
        unique (useracc_recid)
);

create table MediaLibrarySystem.UserSessionsTimeStamp
(
    usrsession_timestamp_recid int auto_increment
        primary key,
    usrsession_recid           int                                   not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint usrsession_recid
        unique (usrsession_recid)
);

create table MediaLibrarySystem.UserAccountPaymentDefinitions
(
    useracc_paymentdef_recid int auto_increment
        primary key,
    useracc_recid            int                                   not null,
    paymentdeftype_code      char(4)                               not null,
    creditcardnumber         char(16)                              not null,
    creditcardexpmonth       char(2)                               null,
    creditcardexpyear        char(2)                               null,
    record_timestamp         timestamp default current_timestamp() null,
    constraint creditcardnumber
        unique (creditcardnumber),
    constraint useracc_recid
        unique (useracc_recid)
);

create table MediaLibrarySystem.UserAccountPaymentDefinitionsTimeStamp
(
    useracc_paymentdef_timestamp_recid int auto_increment
        primary key,
    useracc_paymentdef_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,
    constraint useracc_paymentdef_recid
        unique (useracc_paymentdef_recid)
);

create table MediaLibrarySystem.UserAccountPaymentTransactions
(
    usracc_paytrans_recid    int auto_increment
        primary key,
    useracc_paymentdef_recid int     not null,
    paymentdate              date    null,
    paymentamount            decimal null
);

create table MediaLibrarySystem.UserAccountPaymentTransactionsTimeStamp
(
    usracc_paytrans_timestamp_recid int auto_increment
        primary key,
    usracc_paytrans_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint usracc_paytrans_recid
        unique (usracc_paytrans_recid)
);

create table MediaLibrarySystem.PaymentDefinitionTypes
(
    paymentdeftype_code char(4)                               not null
        primary key,
    paymentdeftype_desc varchar(255)                          not null,
    record_timestamp    timestamp default current_timestamp() null
);

create table MediaLibrarySystem.PaymentDefinitionTypesTimeStamp
(
    paymentdeftype_code_timestamp_recid int auto_increment
        primary key,
    paymentdeftype_code                 char(4)                               not null,
    record_timestamp                    timestamp default current_timestamp() null,
    constraint paymentdeftype_code
        unique (paymentdeftype_code)
);

create table MediaLibrarySystem.MediaVolumeUserAccounts
(
    useracc_mediavl_recid int auto_increment
        primary key,
    mediavl_recid         int not null,
    useracc_recid         int not null,
    constraint mediavl_recid
        unique (mediavl_recid)
);

create table MediaLibrarySystem.MediaVolumeUserAccountsTimeStamp
(
    mediavl_useracc_timestamp_recid int auto_increment
        primary key,
    useracc_mediavl_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint useracc_mediavl_recid
        unique (useracc_mediavl_recid)
);

create table MediaLibrarySystem.MediaVolumes
(
    mediavl_recid  int auto_increment
        primary key,
    medtype_code   char(4)       not null,
    volumename     varchar(50)   not null,
    volumedesc     varchar(255)  not null,
    volumefilepath varchar(255)  not null,
    volumesizemb   int default 0 not null,
    volumeviews    int default 0 not null,
    constraint volumefilepath
        unique (volumefilepath)
);

create table MediaLibrarySystem.MediaVolumesTimeStamp
(
    mediavl_timestamp_recid int auto_increment
        primary key,
    mediavl_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint mediavl_recid
        unique (mediavl_recid)
);

create table MediaLibrarySystem.MediaVolumeSystemClasses
(
    media_vol_catcode char(3)      not null
        primary key,
    category          varchar(255) not null,
    constraint category
        unique (category)
);

create table MediaLibrarySystem.MediaVolumeSystemClassesTimeStamp
(
    media_vol_catcode_timestamp_recid int auto_increment
        primary key,
    media_vol_catcode                 char(3) not null,
    constraint media_vol_catcode
        unique (media_vol_catcode)
);

create table MediaLibrarySystem.MediaVolumeSystemDecimals
(
    media_sysdec_recid int auto_increment
        primary key,
    media_vol_catcode  char(3) not null,
    mediasystemdecimal char(3) not null
);

create table MediaLibrarySystem.MediaVolumeSystemDecimalsTimeStamp
(
    media_sysdec_timestamp_recid int auto_increment
        primary key,
    media_sysdec_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint media_sysdec_recid
        unique (media_sysdec_recid)
);

create table MediaLibrarySystem.MediaVolumeRankings
(
    media_rank_recid      int auto_increment
        primary key,
    useracc_mediavl_recid int                                   not null,
    ranking               char                                  not null,
    record_timestamp      timestamp default current_timestamp() null
);

create table MediaLibrarySystem.MediaVolumeCheckOuts
(
    mchkout_recid       int auto_increment
        primary key,
    useracc_recid       int not null,
    channel_media_recid int not null
);

create table MediaLibrarySystem.MediaVolumeCheckOutsTimeStamp
(
    mchkout_media_timestamp_recid int auto_increment
        primary key,
    mchkout_recid                 int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint mchkout_recid
        unique (mchkout_recid)
);

create table MediaLibrarySystem.MediaVolumeCheckOutNotifications
(
    mediavol_checkout_notification_recid int auto_increment
        primary key,
    MediaVolumeCheckOutDates             int          not null,
    notification                         varchar(255) not null
);

create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsTimeStamp
(
    mediavol_checkout_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkout_notification_recid           int                                   not null,
    record_timestamp                               timestamp default current_timestamp() null,
    constraint mediavol_checkout_notification_recid
        unique (mediavol_checkout_notification_recid)
);

create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDate
(
    mediavol_checkoutdate_notification_recid int auto_increment
        primary key,
    mediavol_checkout_notification_recid     int  not null,
    notificationdate                         date not null
);

create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDateTimeStamp
(
    mediavol_checkoutdate_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkoutdate_notification_recid           int                                   not null,
    record_timestamp                                   timestamp default current_timestamp() null,
    constraint mediavol_checkoutdate_notification_recid
        unique (mediavol_checkoutdate_notification_recid)
);

create table MediaLibrarySystem.MediaVolumeCheckOutDates
(
    mchkout_date_recid int auto_increment
        primary key,
    mchkout_recid      int  not null,
    datecheckedout     date not null
);

create table MediaLibrarySystem.MediaVolumeCheckOutDateStamp
(
    mchkout_date_timestamp_recid int auto_increment
        primary key,
    mchkout_date_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint mchkout_date_recid
        unique (mchkout_date_recid)
);

create table MediaLibrarySystem.MediaVolumeCheckInTotalDays
(
    mediacheckin_datedays_recid int auto_increment
        primary key,
    mchekin_date_recid          int           not null,
    totaldayscheckedout         int default 0 not null
);

create table MediaLibrarySystem.MediaVolumeCheckInTotalDaysTimeStamp
(
    mediacheckin_totaldays_timestamp_recid int auto_increment
        primary key,
    mediacheckin_datedays_recid            int                                   not null,
    record_timestamp                       timestamp default current_timestamp() null,
    constraint mediacheckin_datedays_recid
        unique (mediacheckin_datedays_recid)
);

create table MediaLibrarySystem.MediaVolumeCheckInDate
(
    mchekin_date_recid int auto_increment
        primary key,
    mchkout_recid      int  not null,
    datecheckedin      date not null
);

create table MediaLibrarySystem.MediaVolumeCheckInTimeStamp
(
    mchekin_timestamp_recid int auto_increment
        primary key,
    mchekin_date_recid      int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint mchekin_date_recid
        unique (mchekin_date_recid)
);

create table MediaLibrarySystem.MediaVolumeCatalog
(
    mediavl_catalog_recid int auto_increment
        primary key,
    mediavl_recid         int     not null,
    media_sysdec_recid    int     not null,
    cutternumber          char(3) not null,
    constraint mediavl_recid
        unique (mediavl_recid)
);

create table MediaLibrarySystem.MediaVolumeCatalogTimeStamp
(
    mediavl_catalog_timestamp_recid int auto_increment
        primary key,
    mediavl_catalog_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint mediavl_catalog_recid
        unique (mediavl_catalog_recid)
);

create table MediaLibrarySystem.MediaUploadTransactionsDate
(
    media_uploadtrnx_date_recid int auto_increment
        primary key,
    useracc_mediavl_recid       int  not null,
    trnx_dateuploaded           date null
);

create table MediaLibrarySystem.MediaUploadTransactionsDateTimeStamp
(
    media_uploadtrnx_date_timestamp_recid int auto_increment
        primary key,
    media_uploadtrnx_date_recid           int                                   not null,
    record_timestamp                      timestamp default current_timestamp() null,
    constraint media_uploadtrnx_date_recid
        unique (media_uploadtrnx_date_recid)
);

create table MediaLibrarySystem.MediaTypes
(
    medtype_code char(4)      not null
        primary key,
    mediatype    varchar(255) not null,
    constraint mediatype
        unique (mediatype)
);

create table MediaLibrarySystem.MediaTypesTimeStamp
(
    medtype_timestamp_recid int auto_increment
        primary key,
    medtype_code            char(4)                               not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint medtype_code
        unique (medtype_code)
);

create table MediaLibrarySystem.ContentProviderChannels
(
    channel_recid int auto_increment
        primary key,
    channel_name  varchar(255) not null,
    useracc_recid int          not null,
    constraint channel_name
        unique (channel_name)
);

create table MediaLibrarySystem.ContentProviderChannelsTimeStamp
(
    channel_timestamp_recid int auto_increment
        primary key,
    channel_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint channel_recid
        unique (channel_recid)
);

create table MediaLibrarySystem.ContentProviderChannelMedia
(
    channel_media_recid int auto_increment
        primary key,
    channel_recid       int not null,
    mediavl_recid       int not null
);

create table MediaLibrarySystem.ContentProviderChannelMediaTimeStamp
(
    channel_media_timestamp_recid int auto_increment
        primary key,
    channel_media_recid           int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint channel_media_recid
        unique (channel_media_recid)
);

create table MediaLibrarySystem.ContentProviderChannelMediaViews
(
    channel_media_views_recid int auto_increment
        primary key,
    channel_media_recid       int not null,
    channelmedia_views        int null,
    constraint channel_media_recid
        unique (channel_media_recid)
);

create table MediaLibrarySystem.ContentProviderChannelMediaViewsTimeStamp
(
    channel_media_timestamp_recid int auto_increment
        primary key,
    channel_media_views_recid     int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint channel_media_views_recid
        unique (channel_media_views_recid)
);

create table MediaLibrarySystem.ContentProviderChannelDescription
(
    channel_desc_recid int auto_increment
        primary key,
    channel_recid      int  not null,
    channel_desc       text not null,
    constraint channel_recid
        unique (channel_recid)
);

create table MediaLibrarySystem.ContentProviderChannelDescriptionTimeStamp
(
    channel_desc_timestamp_recid int auto_increment
        primary key,
    channel_desc_recid           int  not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint channel_desc_recid
        unique (channel_desc_recid)
);

create table MediaLibrarySystem.AccountType
(
    acctype_code char(3)      not null
        primary key,
    typedesc     varchar(255) not null
);

create table MediaLibrarySystem.AccountTypeTimeStamp
(
    acctype_timestamp_recid int auto_increment
        primary key,
    acctype_code            char(3)                               not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint acctype_code
        unique (acctype_code)
);

create table MediaLibrarySystem.MediaVolumeReviews
(
    media_reviews_recid   int auto_increment
        primary key,
    useracc_mediavl_recid int                                   not null,
    review                varchar(300)                          not null,
    record_timestamp      timestamp default current_timestamp() null
);

create table MediaLibrarySystem.MediaVolumeReviewsTimeStamp
(
    media_reviews_timestamp_recid int auto_increment
        primary key,
    media_reviews_recid           int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint media_reviews_recid
        unique (media_reviews_recid)
);

create table MediaLibrarySystem.UserAccountMessages
(
    usracc_message_recid int auto_increment
        primary key,
    useracc_recid        int          not null,
    message              varchar(255) not null
);

create table MediaLibrarySystem.UserAccountMessagesTimeStamp
(
    usracc_message_timestamp_recid int auto_increment
        primary key,
    usracc_message_recid           int                                   not null,
    record_timestamp               timestamp default current_timestamp() null,
    constraint usracc_message_recid
        unique (usracc_message_recid)
);

create table MediaLibrarySystem.MediaAccessEvents
(
    media_accessevents_recid int auto_increment
        primary key,
    useracc_mediavl_recid    int     not null,
    mediaevent_code          char(3) not null
);

create table MediaLibrarySystem.MediaAccessEventsTimeStamp
(
    media_accessevents_timestamp_recid int auto_increment
        primary key,
    media_accessevents_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,
    constraint media_accessevents_recid
        unique (media_accessevents_recid)
);

create table MediaLibrarySystem.MediaAccessEventTypes
(
    mediaevent_code char(3)      not null
        primary key,
    mediaevent_desc varchar(255) not null
);

create table MediaLibrarySystem.MediaAccessEventTypeTimeStamp
(
    mediaevent_code_timestamp_recid int auto_increment
        primary key,
    mediaevent_code                 char(3)                               not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint mediaevent_code
        unique (mediaevent_code)
);

create table MediaLibrarySystem.UserAccountRankingTimeStamp
(
    media_rank_timestamp_recid int auto_increment
        primary key,
    media_rank_recid           int                                   not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint media_rank_recid
        unique (media_rank_recid)
);