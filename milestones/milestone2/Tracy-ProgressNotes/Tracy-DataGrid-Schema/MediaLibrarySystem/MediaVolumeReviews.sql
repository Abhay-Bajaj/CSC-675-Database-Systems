create table MediaLibrarySystem.MediaVolumeReviews
(
    media_reviews_recid   int unsigned                          not null
        primary key,
    useracc_mediavl_recid int unsigned                          not null,
    media_review          varchar(300)                          not null,
    record_timestamp      timestamp default current_timestamp() null,
    constraint fk_useracc_mediavl_recid_MediaVolumeReviews
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
            on update cascade
);

