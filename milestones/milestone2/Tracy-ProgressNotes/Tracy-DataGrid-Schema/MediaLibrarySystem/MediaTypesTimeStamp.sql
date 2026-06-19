create table MediaLibrarySystem.MediaTypesTimeStamp
(
    medtype_timestamp_recid int auto_increment
        primary key,
    medtype_code            char(4)                               not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_medtype_code_MediaTypesTimeStamp
        unique (medtype_code),
    constraint fk_medtype_code_MediaTypesTimeStamp
        foreign key (medtype_code) references MediaLibrarySystem.MediaTypes (medtype_code)
);

