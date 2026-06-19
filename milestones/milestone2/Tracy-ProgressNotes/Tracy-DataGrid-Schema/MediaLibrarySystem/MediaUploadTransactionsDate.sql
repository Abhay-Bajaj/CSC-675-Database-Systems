create table MediaLibrarySystem.MediaUploadTransactionsDate
(
    media_uploadtrnx_date_recid int auto_increment
        primary key,
    useracc_mediavl_recid       int  not null,
    trnx_dateuploaded           date null
);

