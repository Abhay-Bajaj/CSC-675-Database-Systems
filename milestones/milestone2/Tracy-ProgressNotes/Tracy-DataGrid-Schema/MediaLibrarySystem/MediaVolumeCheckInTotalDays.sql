create table MediaLibrarySystem.MediaVolumeCheckInTotalDays
(
    mediacheckin_datedays_recid int unsigned                             not null
        primary key,
    mchekin_date_recid          int unsigned                             not null,
    totaldayscheckedout         int unsigned default 0                   not null,
    record_timestamp            timestamp    default current_timestamp() null,
    constraint fk_mchekin_date_recid_MediaVolumeCheckInTotalDays
        foreign key (mchekin_date_recid) references MediaLibrarySystem.MediaVolumeCheckInDates (mchekin_date_recid)
            on update cascade
);

