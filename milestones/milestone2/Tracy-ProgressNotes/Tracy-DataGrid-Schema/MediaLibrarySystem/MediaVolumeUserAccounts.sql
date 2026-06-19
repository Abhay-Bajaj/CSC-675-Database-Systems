create table MediaLibrarySystem.MediaVolumeUserAccounts
(
    useracc_mediavl_recid int auto_increment
        primary key,
    mediavl_recid         int not null,
    useracc_recid         int not null,
    constraint uq_mediavl_recid_MediaVolumeUserAccounts
        unique (mediavl_recid),
    constraint fk_mediavl_recid_MediaVolumeUserAccounts
        foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes (mediavl_recid)
);

