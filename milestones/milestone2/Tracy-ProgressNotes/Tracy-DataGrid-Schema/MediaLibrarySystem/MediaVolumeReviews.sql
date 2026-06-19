create table MediaLibrarySystem.MediaVolumeReviews
(
    media_reviews_recid   int auto_increment
        primary key,
    useracc_mediavl_recid int                                   not null,
    review                varchar(300)                          not null,
    record_timestamp      timestamp default current_timestamp() null
);

