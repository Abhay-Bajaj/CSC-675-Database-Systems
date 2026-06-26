create table MediaLibrarySystem.UserPasswords
(
    userpas_recid    int unsigned                          not null
        primary key,
    basuser_recid    int unsigned                          not null,
    userpas_password char(56)                              not null,
    record_timestamp timestamp default current_timestamp() null,
    constraint uq_basuser_recid_UserPasswords
        unique (basuser_recid),
    constraint fk_basuser_recid_UserPasswords
        foreign key (basuser_recid) references MediaLibrarySystem.Users (basuser_recid)
            on update cascade
);

