create table MediaLibrarySystem.RegisteredUserAddresses
(
    reguseraddr_recid        int auto_increment
        primary key,
    reguser_recid            int          not null,
    statecity_recid          int          not null,
    reguser_street_address_1 varchar(255) null,
    reguser_street_address_2 varchar(255) null,
    reguser_zipcode          char(5)      null,
    constraint uq_reguser_recid_RegisteredUserAddresses
        unique (reguser_recid),
    constraint fk_reguser_recid_RegisteredUserAddresses
        foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers (reguser_recid),
    constraint fk_statecity_recid_RegisteredUserAddresses
        foreign key (statecity_recid) references MediaLibrarySystem.AddressStateCities (statecity_recid)
);

