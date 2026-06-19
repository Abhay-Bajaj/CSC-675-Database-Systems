create table MediaLibrarySystem.UserAccountMessagesTimeStamp
(
    usracc_message_timestamp_recid int auto_increment
        primary key,
    usracc_message_recid           int                                   not null,
    record_timestamp               timestamp default current_timestamp() null,
    constraint usracc_message_recid
        unique (usracc_message_recid)
);

