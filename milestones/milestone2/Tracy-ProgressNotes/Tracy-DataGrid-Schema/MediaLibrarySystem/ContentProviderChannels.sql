create table MediaLibrarySystem.ContentProviderChannels
(
    channel_recid       int unsigned                          not null
        primary key,
    owner_useracc_recid int unsigned                          not null,
    channel_name        varchar(255)                          not null,
    record_timestamp    timestamp default current_timestamp() null,
    constraint channel_name_ContentProviderChannels
        unique (channel_name)
);

