create table MediaLibrarySystem.MediaVolumeCheckOutNotifications
(
    mediavol_checkout_notification_recid int auto_increment
        primary key,
    MediaVolumeCheckOutDates             int          not null,
    notification                         varchar(255) not null
);

