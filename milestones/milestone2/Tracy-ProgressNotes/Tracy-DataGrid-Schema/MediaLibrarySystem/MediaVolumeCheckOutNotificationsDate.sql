create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDate
(
    mediavol_checkoutdate_notification_recid int auto_increment
        primary key,
    mediavol_checkout_notification_recid     int  not null,
    notificationdate                         date not null,
    constraint fk_mediavol_checkout_notification_recid_NotificationsDate
        foreign key (mediavol_checkout_notification_recid) references MediaLibrarySystem.MediaVolumeCheckOutNotifications (mediavol_checkout_notification_recid)
);

