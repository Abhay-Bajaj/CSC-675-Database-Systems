create table MediaLibrarySystem.Users
(
    basuser_recid        int auto_increment
        primary key,
    reguser_username     varchar(50)  not null,
    reguser_emailaddress varchar(255) not null,
    constraint uq_reguser_emailaddress_Users
        unique (reguser_emailaddress),
    constraint uq_reguser_username_Users
        unique (reguser_username)
);

