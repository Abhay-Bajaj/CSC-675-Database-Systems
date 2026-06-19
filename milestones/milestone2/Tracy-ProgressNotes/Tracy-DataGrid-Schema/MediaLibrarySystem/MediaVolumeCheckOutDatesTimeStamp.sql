create table MediaLibrarySystem.MediaVolumeCheckOutDatesTimeStamp
(
    mchkout_date_timestamp_recid int auto_increment
        primary key,
    mchkout_date_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint uq_mchkout_date_recid_MediaVolumeCheckOutDatesTimeStamp
        unique (mchkout_date_recid),
    constraint fk_mchkout_date_recid_MediaVolumeCheckOutDatesTimeStamp
        foreign key (mchkout_date_recid) references MediaLibrarySystem.MediaVolumeCheckOutDates (mchkout_date_recid)
);

