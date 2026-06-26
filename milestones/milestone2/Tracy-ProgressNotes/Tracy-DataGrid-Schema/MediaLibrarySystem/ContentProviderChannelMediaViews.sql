create table MediaLibrarySystem.ContentProviderChannelMediaViews
(
    channel_media_views_recid int unsigned                          not null
        primary key,
    channel_media_recid       int unsigned                          not null,
    channelmedia_views        int       default 0                   not null,
    record_timestamp          timestamp default current_timestamp() null,
    constraint uq_channel_media_recid_ContentProviderChannelMediaViews
        unique (channel_media_recid),
    constraint fk_channel_media_recid_ContentProviderChannelMediaViews
        foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia (channel_media_recid)
            on update cascade
);

