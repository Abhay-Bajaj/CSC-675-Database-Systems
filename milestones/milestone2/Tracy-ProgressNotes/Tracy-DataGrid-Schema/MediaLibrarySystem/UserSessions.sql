create table MediaLibrarySystem.UserSessions
(
    usrsession_recid int auto_increment
        primary key,
    useracc_recid    int        not null,
    sessionkey       char(32)   not null,
    isactive         tinyint(1) not null,
    constraint sessionkey_UserSessions
        unique (sessionkey),
    constraint fk_useracc_recid_UserSessions
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
);

