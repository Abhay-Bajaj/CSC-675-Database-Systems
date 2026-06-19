create table MediaLibrarySystem.ContentProviderChannels
(
    channel_recid int auto_increment
        primary key,
    channel_name  varchar(255) not null,
    useracc_recid int          not null,
    constraint channel_name_ContentProviderChannels
        unique (channel_name)
);

