create table MediaLibrarySystem.AddressStateCities
(
    statecity_recid int auto_increment
        primary key,
    reguser_state   char(2)      null,
    reguser_city    varchar(255) null,
    constraint reguser_state_AddressStateCities
        unique (reguser_state)
);

