create table MediaLibrarySystem.MediaAccessEventsTimeStamp
(
    media_accessevents_timestamp_recid int auto_increment
        primary key,
    media_accessevents_recid           int                                   not null,
    record_timestamp                   timestamp default current_timestamp() null,
    constraint media_accessevents_recid
        unique (media_accessevents_recid)
);

