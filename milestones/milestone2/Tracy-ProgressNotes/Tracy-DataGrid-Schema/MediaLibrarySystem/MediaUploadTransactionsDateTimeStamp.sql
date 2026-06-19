create table MediaLibrarySystem.MediaUploadTransactionsDateTimeStamp
(
    media_uploadtrnx_date_timestamp_recid int auto_increment
        primary key,
    media_uploadtrnx_date_recid           int                                   not null,
    record_timestamp                      timestamp default current_timestamp() null,
    constraint media_uploadtrnx_date_recid
        unique (media_uploadtrnx_date_recid)
);

