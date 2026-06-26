create table MediaLibrarySystem.RegisteredUserAddresses
(
    reguseraddr_recid        int unsigned                          not null
        primary key,
    reguser_recid            int unsigned                          not null,
    statecity_recid          int unsigned                          not null,
    reguser_street_address_1 varchar(255)                          not null,
    reguser_street_address_2 varchar(255)                          null,
    reguser_zipcode          char(5)                               not null,
    record_timestamp         timestamp default current_timestamp() null,
    constraint uq_reguser_recid_RegisteredUserAddresses
        unique (reguser_recid),
    constraint fk_reguser_recid_RegisteredUserAddresses
        foreign key (reguser_recid) references MediaLibrarySystem.RegisteredUsers (reguser_recid)
            on update cascade,
    constraint fk_statecity_recid_RegisteredUserAddresses
        foreign key (statecity_recid) references MediaLibrarySystem.AddressStateCities (statecity_recid)
            on update cascade
);

