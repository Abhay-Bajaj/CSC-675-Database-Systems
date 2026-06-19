create table MediaLibrarySystem.RegisteredUsersAddressesTimeStamp
(
    reguseraddr_timestamp_recid int auto_increment
        primary key,
    reguseraddr_recid           int                                   not null,
    record_timestamp            timestamp default current_timestamp() null,
    constraint uq_reguseraddr_recid_RegisteredUsersAddressesTimeStamp
        unique (reguseraddr_recid),
    constraint fk_reguseraddr_recid_RegisteredUsersAddressesTimeStamp
        foreign key (reguseraddr_recid) references MediaLibrarySystem.RegisteredUserAddresses (reguseraddr_recid)
);

