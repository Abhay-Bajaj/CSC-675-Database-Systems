create table MediaLibrarySystem.UserPasswords
(
    userpas_recid    int auto_increment
        primary key,
    basuser_recid    int      not null,
    userpas_password char(56) not null,
    constraint basuser_recid
        unique (basuser_recid)
);

