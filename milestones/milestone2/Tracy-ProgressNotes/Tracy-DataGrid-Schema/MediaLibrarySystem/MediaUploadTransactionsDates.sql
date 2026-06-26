create table MediaLibrarySystem.MediaUploadTransactionsDates
(
    media_uploadtrnx_date_recid int unsigned                          not null
        primary key,
    useracc_mediavl_recid       int unsigned                          not null,
    trnx_dateuploaded           date                                  not null,
    record_timestamp            timestamp default current_timestamp() null,
    constraint uq_useracc_mediavl_recid_MediaUploadTransactionsDate
        unique (useracc_mediavl_recid),
    constraint fk_useracc_mediavl_recid_MediaUploadTransactionsDate
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
            on update cascade
);

