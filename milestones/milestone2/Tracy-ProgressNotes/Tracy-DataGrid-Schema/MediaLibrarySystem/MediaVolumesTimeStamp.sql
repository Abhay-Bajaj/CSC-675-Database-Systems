create table MediaLibrarySystem.MediaVolumesTimeStamp
(
    mediavl_timestamp_recid int auto_increment
        primary key,
    mediavl_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint mediavl_recid
        unique (mediavl_recid)
);

