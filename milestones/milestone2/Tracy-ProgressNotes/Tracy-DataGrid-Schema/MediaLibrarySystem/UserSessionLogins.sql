create table MediaLibrarySystem.UserSessionLogins
(
    usrsession_login_recid int unsigned                          not null
        primary key,
    usrsession_recid       int unsigned                          not null,
    login_timestamp        timestamp default current_timestamp() null,
    constraint uq_usrsession_recid_UserSessionLogins
        unique (usrsession_recid),
    constraint fk_usrsession_recid_UserSessionLogins
        foreign key (usrsession_recid) references MediaLibrarySystem.UserSessions (usrsession_recid)
            on update cascade
);

