create table MediaLibrarySystem.AddressStateCitiesTimeStamp
(
    statecity_timestamp_recid int auto_increment
        primary key,
    statecity_recid           int                                   not null,
    record_timestamp          timestamp default current_timestamp() null,
    constraint statecity_recid
        unique (statecity_recid)
);

