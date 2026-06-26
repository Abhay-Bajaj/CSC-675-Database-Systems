create table MediaLibrarySystem.UserSessions
(
    usrsession_recid int unsigned                          not null
        primary key,
    useracc_recid    int unsigned                          not null,
    sessionkey       char(32)                              not null,
    isactive         tinyint(1)                            not null,
    record_timestamp timestamp default current_timestamp() null,
    constraint uq_sessionkey_UserSessions
        unique (sessionkey),
    constraint fk_useracc_recid_UserSessions
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
            on update cascade
);

