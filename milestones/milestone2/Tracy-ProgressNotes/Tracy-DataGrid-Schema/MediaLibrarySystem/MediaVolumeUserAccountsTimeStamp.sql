create table MediaLibrarySystem.MediaVolumeUserAccountsTimeStamp
(
    mediavl_useracc_timestamp_recid int auto_increment
        primary key,
    useracc_mediavl_recid           int                                   not null,
    record_timestamp                timestamp default current_timestamp() null,
    constraint uq_useracc_mediavl_recid_AccountsTimeStamp
        unique (useracc_mediavl_recid),
    constraint fk_useracc_mediavl_recid_AccountsTimeStamp
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
);

