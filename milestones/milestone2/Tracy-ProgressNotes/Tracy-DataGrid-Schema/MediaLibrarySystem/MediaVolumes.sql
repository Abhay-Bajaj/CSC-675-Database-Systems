create table MediaLibrarySystem.MediaVolumes
(
    mediavl_recid    int unsigned                             not null
        primary key,
    medtype_code     char(4)                                  not null,
    volumename       varchar(50)                              not null,
    volumedesc       varchar(255)                             not null,
    volumefilepath   varchar(255)                             not null,
    volumesizemb     int unsigned default 0                   not null,
    volumeviews      int unsigned default 0                   not null,
    record_timestamp timestamp    default current_timestamp() null,
    constraint uq_volumefilepath_MediaVolumes
        unique (volumefilepath),
    constraint fk_medtype_code_MediaVolumes
        foreign key (medtype_code) references MediaLibrarySystem.MediaTypes (medtype_code)
            on update cascade
);

