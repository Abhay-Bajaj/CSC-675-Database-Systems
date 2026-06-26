create table MediaLibrarySystem.UserAccountMessageEvents
(
    usracc_message_event_recid int unsigned                          not null
        primary key,
    usracc_message_recid       int unsigned                          not null,
    message_event              varchar(255)                          not null,
    record_timestamp           timestamp default current_timestamp() null,
    constraint fk_usracc_message_event_recid_UserAccountMessageEvents
        foreign key (usracc_message_recid) references MediaLibrarySystem.UserAccountMessages (usracc_message_recid)
            on update cascade
);

