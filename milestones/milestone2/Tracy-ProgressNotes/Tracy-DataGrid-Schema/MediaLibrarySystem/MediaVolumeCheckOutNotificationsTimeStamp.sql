create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsTimeStamp
(
    mediavol_checkout_notification_timestamp_recid int auto_increment
        primary key,
    mediavol_checkout_notification_recid           int                                   not null,
    record_timestamp                               timestamp default current_timestamp() null,
    constraint uq_mediavol_checkout_notification_recid_NotificationsTimeStamp
        unique (mediavol_checkout_notification_recid),
    constraint fk_mediavol_checkout_notification_recid_NotificationsTimeStamp
        foreign key (mediavol_checkout_notification_recid) references MediaLibrarySystem.MediaVolumeCheckOutNotifications (mediavol_checkout_notification_recid)
);

