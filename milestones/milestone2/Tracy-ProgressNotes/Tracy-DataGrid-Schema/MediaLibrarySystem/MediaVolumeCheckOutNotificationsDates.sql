create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDates
(
    mediavol_checkoutdate_notification_recid int unsigned                          not null
        primary key,
    mediavol_checkout_notification_recid     int unsigned                          not null,
    notificationdate                         date                                  not null,
    record_timestamp                         timestamp default current_timestamp() null,
    constraint fk_mediavol_checkout_notification_recid_NotificationsDates
        foreign key (mediavol_checkout_notification_recid) references MediaLibrarySystem.MediaVolumeCheckOutNotifications (mediavol_checkout_notification_recid)
            on update cascade
);

