create table MediaLibrarySystem.MediaVolumeCheckOutDates
(
    mchkout_date_recid int unsigned                          not null
        primary key,
    mchkout_recid      int unsigned                          not null,
    datecheckedout     date                                  not null,
    record_timestamp   timestamp default current_timestamp() null,
    constraint uq_mchkout_recid_MediaVolumeCheckOutDates
        unique (mchkout_recid),
    constraint fk_mchkout_recid_MediaVolumeCheckOutDates
        foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts (mchkout_recid)
            on update cascade
);

