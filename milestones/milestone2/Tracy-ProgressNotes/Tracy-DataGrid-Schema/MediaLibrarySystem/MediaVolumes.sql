create table MediaLibrarySystem.MediaVolumes
(
    mediavl_recid  int auto_increment
        primary key,
    medtype_code   char(4)       not null,
    volumename     varchar(50)   not null,
    volumedesc     varchar(255)  not null,
    volumefilepath varchar(255)  not null,
    volumesizemb   int default 0 not null,
    volumeviews    int default 0 not null,
    constraint volumefilepath
        unique (volumefilepath)
);

