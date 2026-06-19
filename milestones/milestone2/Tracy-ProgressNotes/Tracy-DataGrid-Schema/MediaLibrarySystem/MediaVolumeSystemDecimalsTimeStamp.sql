create table MediaLibrarySystem.MediaVolumeSystemDecimalsTimeStamp
(
    media_sysdec_timestamp_recid int auto_increment
        primary key,
    media_sysdec_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint media_sysdec_recid
        unique (media_sysdec_recid)
);

