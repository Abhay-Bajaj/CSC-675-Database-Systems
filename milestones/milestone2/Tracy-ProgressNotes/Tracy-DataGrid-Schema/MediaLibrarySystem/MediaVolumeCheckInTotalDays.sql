create table MediaLibrarySystem.MediaVolumeCheckInTotalDays
(
    mediacheckin_datedays_recid int auto_increment
        primary key,
    mchekin_date_recid          int           not null,
    totaldayscheckedout         int default 0 not null
);

