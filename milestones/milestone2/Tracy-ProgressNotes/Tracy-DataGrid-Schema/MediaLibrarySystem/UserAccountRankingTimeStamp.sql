create table MediaLibrarySystem.UserAccountRankingTimeStamp
(
    media_rank_timestamp_recid int auto_increment
        primary key,
    media_rank_recid           int                                   not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint media_rank_recid
        unique (media_rank_recid)
);

