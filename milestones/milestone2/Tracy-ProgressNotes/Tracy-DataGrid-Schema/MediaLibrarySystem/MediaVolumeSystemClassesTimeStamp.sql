create table MediaLibrarySystem.MediaVolumeSystemClassesTimeStamp
(
    media_vol_catcode_timestamp_recid int auto_increment
        primary key,
    media_vol_catcode                 char(3)                               not null,
    record_timestamp                  timestamp default current_timestamp() null,
    constraint uq_media_vol_catcode_SystemClassesTimeStamp
        unique (media_vol_catcode),
    constraint fk_media_vol_catcode_SystemClassesTimeStamp
        foreign key (media_vol_catcode) references MediaLibrarySystem.MediaVolumeSystemClasses (media_vol_catcode)
);

