create table MediaLibrarySystem.ContentProviderChannelDescription
(
    channel_desc_recid int auto_increment
        primary key,
    channel_recid      int  not null,
    channel_desc       text not null,
    constraint channel_recid
        unique (channel_recid)
);

