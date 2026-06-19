create table MediaLibrarySystem.UserPasswords
(
    userpas_recid    int auto_increment
        primary key,
    basuser_recid    int      not null,
    userpas_password char(56) not null,
    constraint uq_basuser_recid_UserPasswords
        unique (basuser_recid),
    constraint fk_basuser_recid_UserPasswords
        foreign key (basuser_recid) references MediaLibrarySystem.Users (basuser_recid)
);

