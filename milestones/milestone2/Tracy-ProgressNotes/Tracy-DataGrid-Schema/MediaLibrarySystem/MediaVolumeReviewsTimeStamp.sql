create table MediaLibrarySystem.MediaVolumeReviewsTimeStamp
(
    media_reviews_timestamp_recid int auto_increment
        primary key,
    media_reviews_recid           int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint media_reviews_recid
        unique (media_reviews_recid)
);

