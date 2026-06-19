create table MediaLibrarySystem.MediaVolumeCheckOutsTimeStamp
(
    mchkout_media_timestamp_recid int auto_increment
        primary key,
    mchkout_recid                 int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint mchkout_recid
        unique (mchkout_recid)
);

