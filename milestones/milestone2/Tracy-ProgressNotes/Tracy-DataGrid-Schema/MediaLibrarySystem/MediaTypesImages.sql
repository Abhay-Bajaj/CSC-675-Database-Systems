create table MediaLibrarySystem.MediaTypesImages
(
    medtype_image_recid  int unsigned                          not null
        primary key,
    medtype_code         char(4)                               not null,
    media_image_filepath varchar(255)                          not null,
    record_timestamp     timestamp default current_timestamp() null,
    constraint uq_media_image_filepath_MediaTypesImages
        unique (media_image_filepath),
    constraint uq_medtype_code_MediaTypesImages
        unique (medtype_code)
);

