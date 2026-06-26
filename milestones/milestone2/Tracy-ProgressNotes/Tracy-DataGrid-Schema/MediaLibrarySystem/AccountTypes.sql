create table MediaLibrarySystem.AccountTypes
(
    acctype_code      char(3)                               not null
        primary key,
    acctype_perm_code char(4)                               not null,
    typedesc          varchar(255)                          not null,
    record_timestamp  timestamp default current_timestamp() null,
    constraint uq_typedesc_AccountType
        unique (typedesc),
    constraint fk_acctype_perm_code_AccountTypes
        foreign key (acctype_perm_code) references MediaLibrarySystem.AccountTypePermissions (acctype_perm_code)
            on update cascade
);

