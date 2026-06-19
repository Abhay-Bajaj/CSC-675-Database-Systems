create table MediaLibrarySystem.MediaVolumeCheckInTimeStamp
(
    mchekin_timestamp_recid int auto_increment
        primary key,
    mchekin_date_recid      int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint mchekin_date_recid
        unique (mchekin_date_recid)
);

