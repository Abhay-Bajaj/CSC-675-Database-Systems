create table MediaLibrarySystem.MediaVolumeUserAccounts
(
    useracc_mediavl_recid int unsigned                          not null
        primary key,
    mediavl_recid         int unsigned                          not null,
    useracc_recid         int unsigned                          not null,
    record_timestamp      timestamp default current_timestamp() null,
    constraint uq_mediavl_recid_MediaVolumeUserAccounts
        unique (mediavl_recid),
    constraint fk_mediavl_recid_MediaVolumeUserAccounts
        foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes (mediavl_recid)
            on update cascade
);

