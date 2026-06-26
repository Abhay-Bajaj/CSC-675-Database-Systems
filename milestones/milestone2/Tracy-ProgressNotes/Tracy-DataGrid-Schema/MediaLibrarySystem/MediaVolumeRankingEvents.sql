create table MediaLibrarySystem.MediaVolumeRankingEvents
(
    media_rank_event_recid int unsigned                          not null
        primary key,
    media_rank_recid       int unsigned                          not null,
    ranking_event          varchar(25)                           not null,
    record_timestamp       timestamp default current_timestamp() null,
    constraint fk_media_rank_recid_MediaVolumeRankingEvents
        foreign key (media_rank_recid) references MediaLibrarySystem.MediaVolumeRankings (media_rank_recid)
            on update cascade
);

