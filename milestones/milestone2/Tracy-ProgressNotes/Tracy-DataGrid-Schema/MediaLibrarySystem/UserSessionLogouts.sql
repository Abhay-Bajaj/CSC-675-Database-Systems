create table MediaLibrarySystem.UserSessionLogouts
(
    usrsession_logouts_recid int unsigned                          not null
        primary key,
    usrsession_recid         int unsigned                          not null,
    logout_timestamp         timestamp default current_timestamp() null,
    constraint uq_usrsession_recid_UserSessionLogouts
        unique (usrsession_recid),
    constraint fk_usrsession_recid_UserSessionLogouts
        foreign key (usrsession_recid) references MediaLibrarySystem.UserSessions (usrsession_recid)
            on update cascade
);

