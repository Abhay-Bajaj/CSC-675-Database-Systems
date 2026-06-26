create table MediaLibrarySystem.RegisteredUsers
(
    reguser_recid     int unsigned                             not null
        primary key,
    basuser_recid     int unsigned                             not null,
    reguser_firstname varchar(255) default 'FIRST NAME'        not null,
    reguser_lastname  varchar(255) default 'LAST NAME'         not null,
    record_timestamp  timestamp    default current_timestamp() null,
    constraint uq_basuser_recid_RegisteredUsers
        unique (basuser_recid),
    constraint fk_basuser_recid_RegisteredUsers
        foreign key (basuser_recid) references MediaLibrarySystem.Users (basuser_recid)
            on update cascade
);

