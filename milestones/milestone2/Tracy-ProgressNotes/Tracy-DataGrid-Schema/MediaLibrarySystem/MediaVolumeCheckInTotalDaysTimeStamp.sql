create table MediaLibrarySystem.MediaVolumeCheckInTotalDaysTimeStamp
(
    mediacheckin_totaldays_timestamp_recid int auto_increment
        primary key,
    mediacheckin_datedays_recid            int                                   not null,
    record_timestamp                       timestamp default current_timestamp() null,
    constraint uq_mediacheckin_datedays_recid_CheckInTotalDaysTimeStamp
        unique (mediacheckin_datedays_recid),
    constraint fk_mediacheckin_datedays_recid_CheckInTotalDaysTimeStamp
        foreign key (mediacheckin_datedays_recid) references MediaLibrarySystem.MediaVolumeCheckInTotalDays (mediacheckin_datedays_recid)
);

