create table MediaLibrarySystem.MediaVolumeCheckInTotalDaysTimeStamp
(
    mediacheckin_totaldays_timestamp_recid int auto_increment
        primary key,
    mediacheckin_datedays_recid            int                                   not null,
    record_timestamp                       timestamp default current_timestamp() null,
    constraint mediacheckin_datedays_recid
        unique (mediacheckin_datedays_recid)
);

