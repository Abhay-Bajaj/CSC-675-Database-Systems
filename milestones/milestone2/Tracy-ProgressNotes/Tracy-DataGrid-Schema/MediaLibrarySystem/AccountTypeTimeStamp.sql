create table MediaLibrarySystem.AccountTypeTimeStamp
(
    acctype_timestamp_recid int auto_increment
        primary key,
    acctype_code            char(3)                               not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint acctype_code
        unique (acctype_code)
);

