create table MediaLibrarySystem.MediaAccessEventsTimeStamp
(
    media_accessevents_timestamp_recid int auto_increment
        primary key,
    media_accessevents_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,
    constraint uq_media_accessevents_recid_MediaAccessEventsTimeStamp
        unique (media_accessevents_recid),
    constraint fk_media_accessevents_recid_MediaAccessEventsTimeStamp
        foreign key (media_accessevents_recid) references MediaLibrarySystem.MediaAccessEvents (media_accessevents_recid)
);

