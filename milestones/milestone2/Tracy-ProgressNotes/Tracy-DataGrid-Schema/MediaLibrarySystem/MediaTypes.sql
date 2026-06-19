create table MediaLibrarySystem.MediaTypes
(
    medtype_code char(4)      not null
        primary key,
    mediatype    varchar(255) not null,
    constraint mediatype_MediaTypes
        unique (mediatype)
);

