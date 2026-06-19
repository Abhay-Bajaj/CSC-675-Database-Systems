create table MediaLibrarySystem.MediaVolumeRankings
(
    media_rank_recid      int auto_increment
        primary key,
    useracc_mediavl_recid int  not null,
    ranking               char not null,
    constraint fk_useracc_mediavl_recid_MediaVolumeRankings
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
);

