create table MediaLibrarySystem.MediaVolumeUserAccountsTimeStamp
(
    mediavl_useracc_timestamp_recid int auto_increment
        primary key,
    useracc_mediavl_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint useracc_mediavl_recid
        unique (useracc_mediavl_recid)
);

