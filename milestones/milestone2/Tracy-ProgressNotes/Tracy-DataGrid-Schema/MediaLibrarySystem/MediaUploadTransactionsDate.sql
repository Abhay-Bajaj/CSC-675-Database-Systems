create table MediaLibrarySystem.MediaUploadTransactionsDate
(
    media_uploadtrnx_date_recid int auto_increment
        primary key,
    useracc_mediavl_recid       int  not null,
    trnx_dateuploaded           date null,
    constraint fk_useracc_mediavl_recid_MediaUploadTransactionsDate
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
);

