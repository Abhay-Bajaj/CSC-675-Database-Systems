create table MediaLibrarySystem.ContentProviderChannelMedia
(
    channel_media_recid int unsigned                          not null
        primary key,
    channel_recid       int unsigned                          not null,
    mediavl_recid       int unsigned                          not null,
    record_timestamp    timestamp default current_timestamp() null,
    constraint fk_channel_recid_ContentProviderChannelMedia
        foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels (channel_recid)
            on update cascade,
    constraint fk_mediavl_recid_ContentProviderChannelMedia
        foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes (mediavl_recid)
            on update cascade
);

