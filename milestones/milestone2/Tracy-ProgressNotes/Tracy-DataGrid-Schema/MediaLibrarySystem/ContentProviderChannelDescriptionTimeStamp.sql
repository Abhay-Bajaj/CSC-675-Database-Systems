create table MediaLibrarySystem.ContentProviderChannelDescriptionTimeStamp
(
    channel_desc_timestamp_recid int auto_increment
        primary key,
    channel_desc_recid           int                                   not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint uq_channel_desc_recid_ChannelDescriptionTimeStamp
        unique (channel_desc_recid),
    constraint fk_channel_desc_recid_ChannelDescriptionTimeStamp
        foreign key (channel_desc_recid) references MediaLibrarySystem.ContentProviderChannelDescription (channel_desc_recid)
);

