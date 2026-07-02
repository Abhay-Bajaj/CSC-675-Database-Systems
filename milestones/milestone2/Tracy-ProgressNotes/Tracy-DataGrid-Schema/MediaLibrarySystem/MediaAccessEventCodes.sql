create table MediaLibrarySystem.MediaAccessEventCodes
(
    mediaevent_code  char(3)                               not null
        primary key,
    mediaevent_desc  varchar(255)                          not null,
    record_timestamp timestamp default current_timestamp() null,
    constraint uq_mediaevent_code_MediaAccessEventCodes
        unique (mediaevent_desc)
);

