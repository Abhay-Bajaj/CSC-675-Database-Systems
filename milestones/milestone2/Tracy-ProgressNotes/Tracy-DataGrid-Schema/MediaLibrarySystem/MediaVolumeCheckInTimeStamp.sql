create table MediaLibrarySystem.MediaVolumeCheckInTimeStamp
(
    mchekin_timestamp_recid int auto_increment
        primary key,
    mchekin_date_recid      int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_mchekin_date_recid_MediaVolumeCheckInTimeStamp
        unique (mchekin_date_recid),
    constraint fk_mchekin_date_recid_MediaVolumeCheckInTimeStamp
        foreign key (mchekin_date_recid) references MediaLibrarySystem.MediaVolumeCheckInDate (mchekin_date_recid)
);

