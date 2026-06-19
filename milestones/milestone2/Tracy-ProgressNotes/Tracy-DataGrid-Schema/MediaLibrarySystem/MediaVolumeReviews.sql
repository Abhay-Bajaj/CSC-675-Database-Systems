create table MediaLibrarySystem.MediaVolumeReviews
(
    media_reviews_recid   int auto_increment
        primary key,
    useracc_mediavl_recid int          not null,
    review                varchar(300) not null,
    constraint fk_useracc_mediavl_recid_MediaVolumeReviews
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
);

