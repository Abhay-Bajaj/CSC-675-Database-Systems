create table MediaLibrarySystem.MediaVolumeCatalogTimeStamp
(
    mediavl_catalog_timestamp_recid int auto_increment
        primary key,
    mediavl_catalog_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint mediavl_catalog_recid
        unique (mediavl_catalog_recid)
);

