create table MediaLibrarySystem.MediaVolumeCheckOutNotifications
(
    mediavol_checkout_notification_recid int unsigned                          not null
        primary key,
    mchkout_recid                        int unsigned                          not null,
    notification                         varchar(255)                          not null,
    record_timestamp                     timestamp default current_timestamp() null,
    constraint fk_mchkout_recid_MediaVolumeCheckOutNotifications
        foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts (mchkout_recid)
            on update cascade
);

