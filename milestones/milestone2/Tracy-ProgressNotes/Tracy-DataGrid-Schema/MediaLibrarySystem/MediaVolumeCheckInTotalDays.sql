create table MediaLibrarySystem.MediaVolumeCheckInTotalDays
(
    mediacheckin_datedays_recid int auto_increment
        primary key,
    mchekin_date_recid          int           not null,
    totaldayscheckedout         int default 0 not null,
    constraint fk_mchekin_date_recid_MediaVolumeCheckInTotalDays
        foreign key (mchekin_date_recid) references MediaLibrarySystem.MediaVolumeCheckInDate (mchekin_date_recid)
);

