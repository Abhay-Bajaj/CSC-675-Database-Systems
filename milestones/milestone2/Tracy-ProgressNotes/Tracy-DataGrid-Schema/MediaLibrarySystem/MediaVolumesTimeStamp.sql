create table MediaLibrarySystem.MediaVolumesTimeStamp
(
    mediavl_timestamp_recid int auto_increment
        primary key,
    mediavl_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_mediavl_recid_MediaVolumesTimeStamp
        unique (mediavl_recid),
    constraint fk_mediavl_recid_MediaVolumesTimeStamp
        foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes (mediavl_recid)
);

