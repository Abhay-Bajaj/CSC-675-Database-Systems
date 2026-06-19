create table MediaLibrarySystem.MediaVolumeCheckOutDateStamp
(
    mchkout_date_timestamp_recid int auto_increment
        primary key,
    mchkout_date_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint mchkout_date_recid
        unique (mchkout_date_recid)
);

