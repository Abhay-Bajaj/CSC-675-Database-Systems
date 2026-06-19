create table MediaLibrarySystem.UserAccountMessagesTimeStamp
(
    usracc_message_timestamp_recid int auto_increment
        primary key,
    usracc_message_recid           int                                   not null,
    record_timestamp               timestamp default current_timestamp() null,
    constraint uq_usracc_message_recid_UserAccountMessagesTimeStamp
        unique (usracc_message_recid),
    constraint fk_usracc_message_recid_UserAccountMessagesTimeStamp
        foreign key (usracc_message_recid) references MediaLibrarySystem.UserAccountMessages (usracc_message_recid)
);

