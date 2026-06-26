create table MediaLibrarySystem.UserAccountMessages
(
    usracc_message_recid int unsigned                          not null
        primary key,
    useracc_recid        int unsigned                          not null,
    user_message         varchar(255)                          not null,
    is_read              tinyint(1)                            not null,
    record_timestamp     timestamp default current_timestamp() null,
    constraint fk_useracc_recid_UserAccountMessages
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
            on update cascade
);

