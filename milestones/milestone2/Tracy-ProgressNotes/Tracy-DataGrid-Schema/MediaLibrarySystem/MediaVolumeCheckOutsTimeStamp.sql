create table MediaLibrarySystem.MediaVolumeCheckOutsTimeStamp
(
    mchkout_media_timestamp_recid int auto_increment
        primary key,
    mchkout_recid                 int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint uq_mchkout_recid_MediaVolumeCheckOutsTimeStamp
        unique (mchkout_recid),
    constraint fk_mchkout_recid_MediaVolumeCheckOutsTimeStamp
        foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts (mchkout_recid)
);

