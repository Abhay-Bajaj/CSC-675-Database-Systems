create table MediaLibrarySystem.UserAccounts
(
    useracc_recid    int unsigned                          not null
        primary key,
    reguser_recid    int unsigned                          not null,
    acctype_code     char(3)                               not null,
    record_timestamp timestamp default current_timestamp() null,
    constraint uq_reguser_recid_UserAccounts
        unique (reguser_recid),
    constraint fk_acctype_code_UserAccounts
        foreign key (acctype_code) references MediaLibrarySystem.AccountTypes (acctype_code)
            on update cascade,
    constraint fk_reguser_recid_UserAccounts
        foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers (reguser_recid)
            on update cascade
);

