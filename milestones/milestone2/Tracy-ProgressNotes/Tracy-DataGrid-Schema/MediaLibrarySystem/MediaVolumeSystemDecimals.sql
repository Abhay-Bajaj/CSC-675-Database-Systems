create table MediaLibrarySystem.MediaVolumeSystemDecimals
(
    media_sysdec_recid int auto_increment
        primary key,
    media_vol_catcode  char(3) not null,
    mediasystemdecimal char(3) not null,
    constraint fk_media_vol_catcode_SystemDecimals
        foreign key (media_vol_catcode) references MediaLibrarySystem.MediaVolumeSystemClasses (media_vol_catcode)
);

