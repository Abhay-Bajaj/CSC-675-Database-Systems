create table MediaLibrarySystem.UserSessionsTimeStamp
(
    usrsession_timestamp_recid int auto_increment
        primary key,
    usrsession_recid           int                                   not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint usrsession_recid
        unique (usrsession_recid)
);

