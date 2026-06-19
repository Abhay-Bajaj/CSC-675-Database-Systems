create table MediaLibrarySystem.RegisteredUserAddresses
(
    reguseraddr_recid        int auto_increment
        primary key,
    reguser_recid            int          not null,
    statecity_recid          int          not null,
    reguser_street_address_1 varchar(255) null,
    reguser_street_address_2 varchar(255) null,
    reguser_zipcode          char(5)      null,
    constraint reguser_recid
        unique (reguser_recid)
);

