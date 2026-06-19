create table MediaLibrarySystem.MediaVolumeCheckOutNotificationsDate
(
    mediavol_checkoutdate_notification_recid int auto_increment
        primary key,
    mediavol_checkout_notification_recid     int  not null,
    notificationdate                         date not null
);

