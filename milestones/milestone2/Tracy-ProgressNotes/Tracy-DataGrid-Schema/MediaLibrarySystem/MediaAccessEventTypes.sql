create table MediaLibrarySystem.MediaAccessEventTypes
(
    mediaevent_code  char(3)                               not null
        primary key,
    mediaevent_desc  varchar(255)                          not null,
    record_timestamp timestamp default current_timestamp() null
);

