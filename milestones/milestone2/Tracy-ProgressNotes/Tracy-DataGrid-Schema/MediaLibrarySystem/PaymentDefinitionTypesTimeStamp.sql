create table MediaLibrarySystem.PaymentDefinitionTypesTimeStamp
(
    paymentdeftype_code_timestamp_recid int auto_increment
        primary key,
    paymentdeftype_code                 char(4)                               not null,
    record_timestamp                    timestamp default current_timestamp() null,
    constraint paymentdeftype_code
        unique (paymentdeftype_code)
);

