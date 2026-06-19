create table MediaLibrarySystem.MediaVolumeReviewsTimeStamp
(
    media_reviews_timestamp_recid int auto_increment
        primary key,
    media_reviews_recid           int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint uq_media_reviews_recid_MediaVolumeReviewsTimeStamp
        unique (media_reviews_recid),
    constraint fk_media_reviews_recid_MediaVolumeReviewsTimeStamp
        foreign key (media_reviews_recid) references MediaLibrarySystem.MediaVolumeReviews (media_reviews_recid)
);

