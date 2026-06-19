create table MediaLibrarySystem.MediaVolumeSystemClassesTimeStamp
(
    media_vol_catcode_timestamp_recid int auto_increment
        primary key,
    media_vol_catcode                 char(3) not null,
    constraint media_vol_catcode
        unique (media_vol_catcode)
);

