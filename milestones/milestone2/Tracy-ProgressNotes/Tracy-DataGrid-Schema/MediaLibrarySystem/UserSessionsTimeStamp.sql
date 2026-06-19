create table MediaLibrarySystem.UserSessionsTimeStamp
(
    usrsession_timestamp_recid int auto_increment
        primary key,
    usrsession_recid           int                                   not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint uq_usrsession_recid_UserSessionsTimeStamp
        unique (usrsession_recid),
    constraint fk_usrsession_recid_UserSessionsTimeStamp
        foreign key (usrsession_recid) references MediaLibrarySystem.UserSessions (usrsession_recid)
);

