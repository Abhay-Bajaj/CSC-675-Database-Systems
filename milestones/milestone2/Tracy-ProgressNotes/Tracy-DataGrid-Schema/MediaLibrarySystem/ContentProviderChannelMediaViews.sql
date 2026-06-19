create table MediaLibrarySystem.ContentProviderChannelMediaViews
(
    channel_media_views_recid int auto_increment
        primary key,
    channel_media_recid       int not null,
    channelmedia_views        int null,
    constraint uq_channel_media_recid_ContentProviderChannelMediaViews
        unique (channel_media_recid),
    constraint fk_channel_media_recid_ContentProviderChannelMediaViews
        foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia (channel_media_recid)
);

