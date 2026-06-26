create table MediaLibrarySystem.MediaVolumeCheckInDates
(
    mchekin_date_recid int unsigned                          not null
        primary key,
    mchkout_recid      int unsigned                          not null,
    datecheckedin      date                                  not null,
    record_timestamp   timestamp default current_timestamp() null,
    constraint fk_mchkout_recid_MediaVolumeCheckInDates
        foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts (mchkout_recid)
            on update cascade
);

