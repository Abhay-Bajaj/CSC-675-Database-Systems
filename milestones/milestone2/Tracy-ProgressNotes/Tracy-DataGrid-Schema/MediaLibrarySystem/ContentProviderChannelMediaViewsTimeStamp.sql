create table MediaLibrarySystem.ContentProviderChannelMediaViewsTimeStamp
(
    channel_media_timestamp_recid int auto_increment
        primary key,
    channel_media_views_recid     int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint channel_media_views_recid
        unique (channel_media_views_recid)
);

