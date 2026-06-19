create table MediaLibrarySystem.RegisteredUsers
(
    reguser_recid     int auto_increment
        primary key,
    basuser_recid     int                               not null,
    reguser_firstname varchar(255) default 'FIRST NAME' not null,
    reguser_lastname  varchar(255) default 'LAST NAME'  not null,
    constraint basuser_recid
        unique (basuser_recid)
);

