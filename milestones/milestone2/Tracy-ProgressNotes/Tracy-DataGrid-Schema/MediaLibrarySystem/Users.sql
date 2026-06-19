create table MediaLibrarySystem.Users
(
    basuser_recid        int auto_increment
        primary key,
    reguser_username     varchar(50)  not null,
    reguser_emailaddress varchar(255) not null,
    constraint reguser_emailaddress
        unique (reguser_emailaddress),
    constraint reguser_username
        unique (reguser_username)
);

