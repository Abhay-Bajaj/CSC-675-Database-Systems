create table MediaLibrarySystem.MediaVolumeCheckOuts
(
    mchkout_recid       int auto_increment
        primary key,
    useracc_recid       int not null,
    channel_media_recid int not null,
    constraint fk_channel_media_recid_MediaVolumeCheckOuts
        foreign key (channel_media_recid) references MediaLibrarySystem.ContentProviderChannelMedia (channel_media_recid),
    constraint fk_useracc_recid_MediaVolumeCheckOuts
        foreign key (useracc_recid) references MediaLibrarySystem.UserAccounts (useracc_recid)
);

