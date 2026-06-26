create table MediaLibrarySystem.UserAccountEnableSubscriptions
(
    useracc_subr_enable_recid int unsigned                          not null
        primary key,
    useracc_subr_recid        int unsigned                          not null,
    is_enabled                tinyint(1)                            not null,
    record_timestamp          timestamp default current_timestamp() null,
    constraint uq_useracc_subr_recid_UserAccountEnableSubscriptions
        unique (useracc_subr_recid),
    constraint fk_useracc_subr_recid_UserAccountEnableSubscriptions
        foreign key (useracc_subr_recid) references MediaLibrarySystem.UserAccountSubscriptions (useracc_subr_recid)
            on update cascade
);

