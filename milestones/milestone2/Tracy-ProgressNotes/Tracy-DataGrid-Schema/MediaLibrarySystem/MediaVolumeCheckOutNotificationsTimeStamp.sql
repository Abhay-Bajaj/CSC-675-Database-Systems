create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsTimeStamp
(
    mediavol_checkout_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkout_notification_recid           int                                   not null,
    record_timestamp                               timestamp default current_timestamp() null,
    constraint mediavol_checkout_notification_recid
        unique (mediavol_checkout_notification_recid)
);

