create table MediaLibrarySystem.MediaTypes
(
    medtype_code         char(4)                               not null
        primary key,
    mediatype            varchar(255)                          not null,
    medtype_player_recid int unsigned                          not null,
    medtype_image_recid  int unsigned                          not null,
    record_timestamp     timestamp default current_timestamp() null,
    constraint uq_mediatype_MediaTypes
        unique (mediatype),
    constraint fk_medtype_image_recid_MediaTypes
        foreign key (medtype_image_recid) references MediaLibrarySystem.MediaTypesImages (medtype_image_recid)
            on update cascade,
    constraint fk_medtype_player_recid_MediaTypes
        foreign key (medtype_player_recid) references MediaLibrarySystem.MediaTypesPlayers (medtype_player_recid)
            on update cascade
);

