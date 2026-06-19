create table MediaLibrarySystem.RegisteredUsersAddressesTimeStamp
(
    reguseraddr_timestamp_recid int auto_increment
        primary key,
    reguseraddr_recid           int                                   not null,
    record_timestamp            timestamp default current_timestamp() null,
    constraint reguseraddr_recid
        unique (reguseraddr_recid)
);

