create table MediaLibrarySystem.MediaTypesPlayers
(
    medtype_player_recid int unsigned                          not null
        primary key,
    medtype_code         char(4)                               not null,
    media_player         varchar(255)                          not null,
    record_timestamp     timestamp default current_timestamp() null,
    constraint uq_medtype_code_MediaTypesPlayers
        unique (medtype_code)
);

