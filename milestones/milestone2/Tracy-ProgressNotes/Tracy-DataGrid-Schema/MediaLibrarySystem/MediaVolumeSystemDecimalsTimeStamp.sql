create table MediaLibrarySystem.MediaVolumeSystemDecimalsTimeStamp
(
    media_sysdec_timestamp_recid int auto_increment
        primary key,
    media_sysdec_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint uq_media_sysdec_recid_SystemDecimalsTimeStamp
        unique (media_sysdec_recid),
    constraint fk_media_sysdec_recid_SystemDecimalsTimeStamp
        foreign key (media_sysdec_recid) references MediaLibrarySystem.MediaVolumeSystemDecimals (media_sysdec_recid)
);

