create table MediaLibrarySystem.MediaAccessEventTypeTimeStamp
(
    mediaevent_code_timestamp_recid int auto_increment
        primary key,
    mediaevent_code                 char(3)                               not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint mediaevent_code
        unique (mediaevent_code)
);

