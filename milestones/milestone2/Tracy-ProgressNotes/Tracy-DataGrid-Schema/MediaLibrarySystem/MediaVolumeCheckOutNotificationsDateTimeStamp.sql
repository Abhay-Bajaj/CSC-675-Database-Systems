create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDateTimeStamp
(
    mediavol_checkoutdate_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkoutdate_notification_recid           int                                   not null,
    record_timestamp                                   timestamp default current_timestamp() null,
    constraint uq_mediavol_checkoutdate_notification_recid_NotificDateTimeStamp
        unique (mediavol_checkoutdate_notification_recid),
    constraint fk_mediavol_checkoutdate_notification_recid_NotificDateTimeStamp
        foreign key (mediavol_checkoutdate_notification_recid) references MediaLibrarySystem.MediaVolumeCheckOutNotificationsDate (mediavol_checkoutdate_notification_recid)
);

