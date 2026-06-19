create table MediaLibrarySystem.UserAccountSubscriptions
(
    useracc_subr_recid int auto_increment
        primary key,
    useracc_recid      int not null,
    channel_recid      int not null
);

