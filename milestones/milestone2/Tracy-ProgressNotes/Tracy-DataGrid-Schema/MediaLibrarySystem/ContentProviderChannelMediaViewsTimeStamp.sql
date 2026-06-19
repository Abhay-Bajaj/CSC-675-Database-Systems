create table MediaLibrarySystem.ContentProviderChannelMediaViewsTimeStamp
(
    channel_media_timestamp_recid int auto_increment
        primary key,
    channel_media_views_recid     int                                   not null,
    record_timestamp              timestamp default current_timestamp() null,
    constraint uq_channel_media_views_recid_MediaViewsTimeStamp
        unique (channel_media_views_recid),
    constraint fk_channel_media_views_recid_MediaViewsTimeStamp
        foreign key (channel_media_views_recid) references MediaLibrarySystem.ContentProviderChannelMediaViews (channel_media_views_recid)
);

