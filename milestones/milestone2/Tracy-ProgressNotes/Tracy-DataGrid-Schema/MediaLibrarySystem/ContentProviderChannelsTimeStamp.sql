create table MediaLibrarySystem.ContentProviderChannelsTimeStamp
(
    channel_timestamp_recid int auto_increment
        primary key,
    channel_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint channel_recid
        unique (channel_recid)
);

