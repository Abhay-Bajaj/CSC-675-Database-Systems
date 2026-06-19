create table MediaLibrarySystem.ContentProviderChannelMedia
(
    channel_media_recid int auto_increment
        primary key,
    channel_recid       int not null,
    mediavl_recid       int not null,
    constraint fk_channel_recid_ContentProviderChannelMedia
        foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels (channel_recid),
    constraint fk_mediavl_recid_ContentProviderChannelMedia
        foreign key (mediavl_recid) references MediaLibrarySystem.MediaVolumes (mediavl_recid)
);

