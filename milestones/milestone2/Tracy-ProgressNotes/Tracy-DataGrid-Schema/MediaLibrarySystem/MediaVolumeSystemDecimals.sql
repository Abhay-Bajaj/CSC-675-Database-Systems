create table MediaLibrarySystem.MediaVolumeSystemDecimals
(
    media_sysdec_recid int unsigned                          not null
        primary key,
    media_vol_catcode  char(3)                               not null,
    mediasystemdecimal char(3)                               not null,
    decimaldesc        varchar(255)                          not null,
    record_timestamp   timestamp default current_timestamp() null,
    constraint fk_media_vol_catcode_SystemDecimals
        foreign key (media_vol_catcode) references MediaLibrarySystem.MediaVolumeSystemClasses (media_vol_catcode)
            on update cascade
);

