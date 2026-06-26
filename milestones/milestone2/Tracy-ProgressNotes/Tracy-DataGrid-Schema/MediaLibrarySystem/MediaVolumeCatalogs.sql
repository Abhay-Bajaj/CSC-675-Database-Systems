create table MediaLibrarySystem.MediaVolumeCatalogs
(
    mediavl_catalog_recid int unsigned                          not null
        primary key,
    mediavl_recid         int unsigned                          not null,
    media_sysdec_recid    int unsigned                          not null,
    cutternumber          char(3)                               not null,
    record_timestamp      timestamp default current_timestamp() null,
    constraint uq_mediavl_recid_MediaVolumeCatalog
        unique (mediavl_recid),
    constraint fk_media_sysdec_recid_MediaVolumeCatalog
        foreign key (media_sysdec_recid) references MediaLibrarySystem.MediaVolumeSystemDecimals (media_sysdec_recid)
            on update cascade,
    constraint fk_mediavl_recid_MediaVolumeCatalogs
        foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes (mediavl_recid)
            on update cascade
);

