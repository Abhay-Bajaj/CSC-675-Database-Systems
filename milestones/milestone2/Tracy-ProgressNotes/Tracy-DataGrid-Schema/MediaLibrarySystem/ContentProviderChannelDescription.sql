create table MediaLibrarySystem.ContentProviderChannelDescription
(
    channel_desc_recid int auto_increment
        primary key,
    channel_recid      int  not null,
    channel_desc       text not null,
    constraint uq_channel_recid_ContentProviderChannelDescription
        unique (channel_recid),
    constraint fk_channel_recid_ContentProviderChannelDescription
        foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels (channel_recid)
);

