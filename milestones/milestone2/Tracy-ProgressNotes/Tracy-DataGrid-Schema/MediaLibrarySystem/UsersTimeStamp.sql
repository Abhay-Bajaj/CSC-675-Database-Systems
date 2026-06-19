create table MediaLibrarySystem.UsersTimeStamp
(
    basuser_timestamp_recid int auto_increment
        primary key,
    basuser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint basuser_recid
        unique (basuser_recid)
);

