create table MediaLibrarySystem.MediaVolumeCatalogTimeStamp
(
    mediavl_catalog_timestamp_recid int auto_increment
        primary key,
    mediavl_catalog_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint uq_mediavl_catalog_recid_MediaVolumeCatalogTimeStamp
        unique (mediavl_catalog_recid),
    constraint fk_mediavl_catalog_recid_MediaVolumeCatalogTimeStamp
        foreign key (mediavl_catalog_recid) references MediaLibrarySystem.MediaVolumeCatalog (mediavl_catalog_recid)
);

