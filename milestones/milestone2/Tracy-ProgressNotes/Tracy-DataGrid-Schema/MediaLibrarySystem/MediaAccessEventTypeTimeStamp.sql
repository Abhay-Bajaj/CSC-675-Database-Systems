create table MediaLibrarySystem.MediaAccessEventTypeTimeStamp
(
    mediaevent_code_timestamp_recid int auto_increment
        primary key,
    mediaevent_code                 char(3)                               not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint uq_mediaevent_code_MediaAccessEventTypeTimeStamp
        unique (mediaevent_code),
    constraint fk_mediaevent_code_MediaAccessEventTypeTimeStamp
        foreign key (mediaevent_code) references MediaLibrarySystem.MediaAccessEventTypes (mediaevent_code)
);

