create table MediaLibrarySystem.MediaVolumeCatalog
(
    mediavl_catalog_recid int auto_increment
        primary key,
    mediavl_recid         int     not null,
    media_sysdec_recid    int     not null,
    cutternumber          char(3) not null,
    constraint mediavl_recid
        unique (mediavl_recid)
);

