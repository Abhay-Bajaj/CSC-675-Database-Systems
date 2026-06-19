create table MediaLibrarySystem.MediaVolumeCheckOuts
(
    mchkout_recid       int auto_increment
        primary key,
    useracc_recid       int not null,
    channel_media_recid int not null
);

