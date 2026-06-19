create table MediaLibrarySystem.UserAccounts
(
    useracc_recid int auto_increment
        primary key,
    reguser_recid int     not null,
    acctype_code  char(3) not null,
    constraint reguser_recid
        unique (reguser_recid)
);

