create table MediaLibrarySystem.ContentProviderChannelsTimeStamp
(
    channel_timestamp_recid int auto_increment
        primary key,
    channel_recid           int                                   not null,
    record_timestamp        timestamp default current_timestamp() null,
    constraint uq_channel_recid_ContentProviderChannelsTimeStamp
        unique (channel_recid),
    constraint fk_channel_recid_ContentProviderChannelsTimeStamp
        foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels (channel_recid)
);

