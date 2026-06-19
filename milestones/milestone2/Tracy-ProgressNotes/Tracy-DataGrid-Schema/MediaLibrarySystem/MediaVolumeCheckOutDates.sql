create table MediaLibrarySystem.MediaVolumeCheckOutDates
(
    mchkout_date_recid int auto_increment
        primary key,
    mchkout_recid      int  not null,
    datecheckedout     date not null,
    constraint fk_mchkout_recid_MediaVolumeCheckOutDates
        foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts (mchkout_recid)
);

