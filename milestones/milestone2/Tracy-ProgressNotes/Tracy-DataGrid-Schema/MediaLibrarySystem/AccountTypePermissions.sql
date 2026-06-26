create table MediaLibrarySystem.AccountTypePermissions
(
    acctype_perm_code char(4)                               not null
        primary key,
    acctype_perm_desc varchar(255)                          not null,
    record_timestamp  timestamp default current_timestamp() null,
    constraint uq_typedesc_AccountTypePermissions
        unique (acctype_perm_desc)
);

