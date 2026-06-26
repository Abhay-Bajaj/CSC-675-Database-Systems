create table MediaLibrarySystem.ContentProviderChannelDescriptions
(
    channel_desc_recid int unsigned                          not null
        primary key,
    channel_recid      int unsigned                          not null,
    channel_desc       varchar(255)                          not null,
    record_timestamp   timestamp default current_timestamp() null,
    constraint uq_channel_recid_ContentProviderChannelDescriptions
        unique (channel_recid),
    constraint fk_channel_recid_ContentProviderChannelDescriptions
        foreign key (channel_recid) references MediaLibrarySystem.ContentProviderChannels (channel_recid)
            on update cascade
);

