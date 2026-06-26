create table MediaLibrarySystem.MediaVolumeRankings
(
    media_rank_recid      int unsigned                          not null
        primary key,
    useracc_mediavl_recid int unsigned                          not null,
    ranking               char                                  not null,
    record_timestamp      timestamp default current_timestamp() null,
    constraint fk_useracc_mediavl_recid_MediaVolumeRankings
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
            on update cascade
);

