create table MediaLibrarySystem.PaymentDefinitionTypes
(
    paymentdeftype_code char(4)                               not null
        primary key,
    paymentdeftype_desc varchar(255)                          not null,
    record_timestamp    timestamp default current_timestamp() null
);

