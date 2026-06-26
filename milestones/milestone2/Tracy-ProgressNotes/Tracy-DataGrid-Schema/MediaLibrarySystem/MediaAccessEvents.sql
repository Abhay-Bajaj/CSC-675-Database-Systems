create table MediaLibrarySystem.MediaAccessEvents
(
    media_accessevents_recid int unsigned                          not null
        primary key,
    useracc_mediavl_recid    int unsigned                          not null,
    mediaevent_code          char(3)                               not null,
    record_timestamp         timestamp default current_timestamp() null,
    constraint fk_mediaevent_code_recid_MediaAccessEvents
        foreign key (mediaevent_code) references MediaLibrarySystem.MediaAccessEventTypes (mediaevent_code)
            on update cascade,
    constraint fk_mediaevent_code_MediaAccessEvents
        foreign key (mediaevent_code) references MediaLibrarySystem.MediaAccessEventCodes (mediaevent_code)
            on update cascade,
    constraint fk_useracc_mediavl_recid_MediaAccessEvents
        foreign key (useracc_mediavl_recid) references MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid)
            on update cascade
);

