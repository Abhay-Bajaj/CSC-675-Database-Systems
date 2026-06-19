create table MediaLibrarySystem.RegisteredUsersTimeStamp
(
    reguser_timestamp_recid int auto_increment
        primary key,
    reguser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint reguser_recid
        unique (reguser_recid)
);

