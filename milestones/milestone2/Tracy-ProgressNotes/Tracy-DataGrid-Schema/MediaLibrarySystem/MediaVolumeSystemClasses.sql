create table MediaLibrarySystem.MediaVolumeSystemClasses
(
    media_vol_catcode        char(3)                               not null
        primary key,
    media_vol_catcode_parent char(3)                               null,
    category                 varchar(255)                          not null,
    record_timestamp         timestamp default current_timestamp() null,
    constraint uq_category_MediaVolumeSystemClasses
        unique (category)
);

