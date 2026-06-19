create table MediaLibrarySystem.AccountType
(
    acctype_code char(3)      not null
        primary key,
    typedesc     varchar(255) not null,
    constraint uq_typedesc_AccountType
        unique (typedesc)
);

