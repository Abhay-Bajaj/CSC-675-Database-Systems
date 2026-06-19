create table MediaLibrarySystem.UserPasswordsTimeStamp
(
    userpas_timestamp_recid int auto_increment
        primary key,
    userpas_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint userpas_recid
        unique (userpas_recid)
);

