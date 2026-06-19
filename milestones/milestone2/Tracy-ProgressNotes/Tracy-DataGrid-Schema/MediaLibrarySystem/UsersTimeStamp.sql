create table MediaLibrarySystem.UsersTimeStamp
(
    basuser_timestamp_recid int auto_increment
        primary key,
    basuser_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_basuser_recid_UsersTimeStamp
        unique (basuser_recid),
    constraint fk_basuser_recid_UsersTimeStamp
        foreign key (basuser_recid) references MediaLibrarySystem.Users (basuser_recid)
);

