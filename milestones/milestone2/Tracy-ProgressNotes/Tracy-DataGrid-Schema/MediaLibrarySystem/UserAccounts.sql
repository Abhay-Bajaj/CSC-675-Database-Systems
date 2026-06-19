create table MediaLibrarySystem.UserAccounts
(
    useracc_recid int auto_increment
        primary key,
    reguser_recid int     not null,
    acctype_code  char(3) not null,
    constraint uq_reguser_recid_UserAccounts
        unique (reguser_recid),
    constraint fk_reguser_recid_UserAccounts
        foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers (reguser_recid)
);

