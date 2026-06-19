create table MediaLibrarySystem.MediaAccessEvents
(
    media_accessevents_recid int auto_increment
        primary key,
    useracc_mediavl_recid    int     not null,
    mediaevent_code          char(3) not null
);

