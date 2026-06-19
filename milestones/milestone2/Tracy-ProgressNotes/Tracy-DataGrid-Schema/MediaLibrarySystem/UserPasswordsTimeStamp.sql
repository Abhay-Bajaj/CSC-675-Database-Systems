create table MediaLibrarySystem.UserPasswordsTimeStamp
(
    userpas_timestamp_recid int auto_increment
        primary key,
    userpas_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_userpas_recid_UserPasswordsTimeStamp
        unique (userpas_recid),
    constraint fk_userpas_recid_UserPasswordsTimeStamp
        foreign key (userpas_recid) references MediaLibrarySystem.UserPasswords (userpas_recid)
);

