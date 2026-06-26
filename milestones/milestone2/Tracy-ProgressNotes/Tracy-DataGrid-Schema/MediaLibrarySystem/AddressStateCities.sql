create table MediaLibrarySystem.AddressStateCities
(
    statecity_recid  int unsigned                          not null
        primary key,
    addr_state       char(2)                               not null,
    addr_city        varchar(255)                          not null,
    record_timestamp timestamp default current_timestamp() null,
    constraint reguser_state_AddressStateCities
        unique (addr_state)
);

