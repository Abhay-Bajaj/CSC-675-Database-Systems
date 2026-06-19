create table MediaLibrarySystem.MediaVolumeCheckInDate
(
    mchekin_date_recid int auto_increment
        primary key,
    mchkout_recid      int  not null,
    datecheckedin      date not null,
    constraint fk_mchkout_recid_MediaVolumeCheckInDate
        foreign key (mchkout_recid) references MediaLibrarySystem.MediaVolumeCheckOuts (mchkout_recid)
);

