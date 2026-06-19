create table MediaLibrarySystem.MediaVolumeRankings
(
    media_rank_recid      int auto_increment
        primary key,
    useracc_mediavl_recid int                                   not null,
    ranking               char                                  not null,
    record_timestamp      timestamp default current_timestamp() null
);

