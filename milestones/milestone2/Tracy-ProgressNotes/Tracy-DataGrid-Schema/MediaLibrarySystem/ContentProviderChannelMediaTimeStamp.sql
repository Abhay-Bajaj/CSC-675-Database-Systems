create table MediaLibrarySystem.ContentProviderChannelMediaTimeStamp
(
    channel_media_timestamp_recid int auto_increment
        primary key,
    channel_media_recid           int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint uq_channel_media_recid_ProviderChannelMediaTimeStamp
        unique (channel_media_recid),
    constraint fk_channel_media_recid_ProviderChannelMediaTimeStamp
        foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia (channel_media_recid)
);

