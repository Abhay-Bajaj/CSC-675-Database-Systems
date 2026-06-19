create table MediaLibrarySystem.MediaVolumeSystemClasses
(
    media_vol_catcode char(3)      not null
        primary key,
    category          varchar(255) not null,
    constraint uq_category_MediaVolumeSystemClasses
        unique (category)
);

