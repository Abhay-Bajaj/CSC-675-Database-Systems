create table MediaLibrarySystem.MediaVolumeUserAccounts
(
    useracc_mediavl_recid int auto_increment
        primary key,
    mediavl_recid         int not null,
    useracc_recid         int not null,
    constraint mediavl_recid
        unique (mediavl_recid)
);

