create table MediaLibrarySystem.MediaUploadTransactionsEvents
(
    media_uploadtrnx_event_recid int unsigned                          not null
        primary key,
    useracc_mediavl_recid        int unsigned                          not null,
    media_tranx_event            varchar(25)                           not null,
    record_timestamp             timestamp default current_timestamp() null,
    constraint fk_useracc_mediavl_recid_MediaUploadTransactionsEvents
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
            on update cascade
);

