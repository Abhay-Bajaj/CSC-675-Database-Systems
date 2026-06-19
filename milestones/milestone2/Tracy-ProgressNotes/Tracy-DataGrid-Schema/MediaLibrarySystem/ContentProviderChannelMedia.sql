create table MediaLibrarySystem.ContentProviderChannelMedia
(
    channel_media_recid int auto_increment
        primary key,
    channel_recid       int not null,
    mediavl_recid       int not null
);

