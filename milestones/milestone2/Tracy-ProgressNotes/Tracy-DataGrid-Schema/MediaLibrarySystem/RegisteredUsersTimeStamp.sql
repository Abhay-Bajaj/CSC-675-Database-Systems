create table MediaLibrarySystem.RegisteredUsersTimeStamp
(
    reguser_timestamp_recid int auto_increment
        primary key,
    reguser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_reguser_recid_RegisteredUsersTimeStamp
        unique (reguser_recid),
    constraint fk_reguser_recid_RegisteredUsersTimeStamp
        foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers (reguser_recid)
);

