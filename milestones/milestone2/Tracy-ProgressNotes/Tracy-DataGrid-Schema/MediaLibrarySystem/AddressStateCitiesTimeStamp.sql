create table MediaLibrarySystem.AddressStateCitiesTimeStamp
(
    statecity_timestamp_recid int auto_increment
        primary key,
    statecity_recid           int                                   not null,
    record_timestamp          timestamp default current_timestamp() null,
    constraint uq_statecity_recid_AddressStateCitiesTimeStamp
        unique (statecity_recid),
    constraint fk_statecity_recid_AddressStateCitiesTimeStamp
        foreign key (statecity_recid) references MediaLibrarySystem.AddressStateCities (statecity_recid)
);

