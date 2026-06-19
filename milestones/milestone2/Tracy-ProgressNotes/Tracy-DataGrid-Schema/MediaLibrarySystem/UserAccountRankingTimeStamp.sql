create table MediaLibrarySystem.UserAccountRankingTimeStamp
(
    media_rank_timestamp_recid int auto_increment
        primary key,
    media_rank_recid           int                                   not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint uq_media_rank_recid_UserAccountRankingTimeStamp
        unique (media_rank_recid),
    constraint fk_media_rank_recid_UserAccountRankingTimeStamp
        foreign key (media_rank_recid) references MediaLibrarySystem.MediaVolumeRankings (media_rank_recid)
);

