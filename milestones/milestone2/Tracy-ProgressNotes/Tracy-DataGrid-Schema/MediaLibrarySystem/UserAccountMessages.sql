create table MediaLibrarySystem.UserAccountMessages
(
    usracc_message_recid int auto_increment
        primary key,
    useracc_recid        int          not null,
    message              varchar(255) not null
);

