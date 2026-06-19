create table MediaLibrarySystem.MediaTypesTimeStamp
(
    medtype_timestamp_recid int auto_increment
        primary key,
    medtype_code            char(4)                               not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint medtype_code
        unique (medtype_code)
);

