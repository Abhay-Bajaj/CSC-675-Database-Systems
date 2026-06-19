create table MediaLibrarySystem.PaymentDefinitionTypesTimeStamp
(
    paymentdeftype_code_timestamp_recid int auto_increment
        primary key,
    paymentdeftype_code                 char(4)                               not null,
    record_timestamp                    timestamp default current_timestamp() null,
    constraint uq_paymentdeftype_code_PaymentDefinitionTypesTimeStamp
        unique (paymentdeftype_code),
    constraint fk_paymentdeftype_code_PaymentDefinitionTypesTimeStamp
        foreign key (paymentdeftype_code) references MediaLibrarySystem.PaymentDefinitionTypes (paymentdeftype_code)
);

