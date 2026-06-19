create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDateTimeStamp
(
    mediavol_checkoutdate_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkoutdate_notification_recid           int                                   not null,
    record_timestamp                                   timestamp default current_timestamp() null,
    constraint mediavol_checkoutdate_notification_recid
        unique (mediavol_checkoutdate_notification_recid)
);

