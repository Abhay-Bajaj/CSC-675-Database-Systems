create table MediaLibrarySystem.MediaVolumeCatalog
(
    mediavl_catalog_recid int auto_increment
        primary key,
    mediavl_recid         int     not null,
    media_sysdec_recid    int     not null,
    cutternumber          char(3) not null,
    constraint uq_mediavl_recid_MediaVolumeCatalog
        unique (mediavl_recid),
    constraint fk_mediavl_recid_MediaVolumeCatalog
        foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes (mediavl_recid)
);

