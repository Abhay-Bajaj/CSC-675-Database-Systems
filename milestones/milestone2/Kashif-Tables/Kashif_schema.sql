CREATE TABLE RegisteredUser (
    registered_user_id  INT             NOT NULL AUTO_INCREMENT,
    username            VARCHAR(50)     NOT NULL,
    password_hash       VARCHAR(255)    NOT NULL,
    first_name          VARCHAR(50)     NOT NULL,
    last_name           VARCHAR(50)     NOT NULL,
    CONSTRAINT PK_RegisteredUser PRIMARY KEY (registered_user_id),
    CONSTRAINT UQ_RegisteredUser_username UNIQUE (username)
);

CREATE TABLE MediaType (
    media_type_id           INT             NOT NULL AUTO_INCREMENT,
    media_type_name         VARCHAR(100)    NOT NULL,
    media_type_description  TEXT,
    CONSTRAINT PK_MediaType PRIMARY KEY (media_type_id),
    CONSTRAINT UQ_MediaType_name UNIQUE (media_type_name)
);

CREATE TABLE MediaVolumeSystemDecimals (
    decimal_id          INT             NOT NULL AUTO_INCREMENT,
    class_id            INT             NOT NULL,
    decimal_value       DECIMAL(10, 3)  NOT NULL,
    topic               VARCHAR(255)    NOT NULL,
    subject_description TEXT,
    record_timestamp    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_MediaVolumeSystemDecimals PRIMARY KEY (decimal_id),
    CONSTRAINT UQ_MediaVolumeSystemDecimals_value UNIQUE (decimal_value)
);

CREATE TABLE MediaVolumes (
    media_volume_id     INT             NOT NULL AUTO_INCREMENT,
    user_account_id     INT             NOT NULL,
    media_type_id       INT             NOT NULL,
    decimal_id          INT             NOT NULL,
    media_title         TEXT            NOT NULL,
    media_description   TEXT,
    file_location       VARCHAR(500)    NOT NULL,
    upload_date         DATE            NOT NULL,
    record_timestamp    DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_MediaVolumes PRIMARY KEY (media_volume_id),
    CONSTRAINT FK_MediaVolumes_media_type
        FOREIGN KEY (media_type_id)
        REFERENCES MediaType (media_type_id),
    CONSTRAINT FK_MediaVolumes_decimal
        FOREIGN KEY (decimal_id)
        REFERENCES MediaVolumeSystemDecimals (decimal_id)
);

CREATE TABLE MediaVolumeCheckOutNotifications (
    notification_num        INT             NOT NULL AUTO_INCREMENT,
    checkout_id             INT             NOT NULL,
    notification_date       DATE            NOT NULL,
    notification_message    TEXT            NOT NULL,
    notification_status     VARCHAR(50)     NOT NULL,
    record_timestamp        DATETIME        NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_MediaVolumeCheckOutNotifications 
        PRIMARY KEY (notification_num, checkout_id)
);