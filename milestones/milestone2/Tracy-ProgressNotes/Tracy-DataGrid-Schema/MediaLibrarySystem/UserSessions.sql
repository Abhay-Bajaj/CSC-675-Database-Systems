create table MediaLibrarySystem.UserSessions
(
    usrsession_recid int auto_increment
        primary key,
    useracc_recid    int        not null,
    sessionkey       char(32)   not null,
    isactive         tinyint(1) not null,
    constraint sessionkey
        unique (sessionkey),
    constraint useracc_recid
        unique (useracc_recid)
);

