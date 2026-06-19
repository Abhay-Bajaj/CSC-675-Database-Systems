create table MediaLibrarySystem.ContentProviderChannelMediaViews
(
    channel_media_views_recid int auto_increment
        primary key,
    channel_media_recid       int not null,
    channelmedia_views        int null,
    constraint channel_media_recid
        unique (channel_media_recid)
);

