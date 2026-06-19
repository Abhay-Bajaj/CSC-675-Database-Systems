create table MediaLibrarySystem.AccountTypeTimeStamp
(
    acctype_timestamp_recid int auto_increment
        primary key,
    acctype_code            char(3)                               not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_acctype_code_AccountTypeTimeStamp
        unique (acctype_code),
    constraint fk_acctype_code_AccountTypeTimeStamp
        foreign key (acctype_code) references MediaLibrarySystem.AccountType (acctype_code)
);

