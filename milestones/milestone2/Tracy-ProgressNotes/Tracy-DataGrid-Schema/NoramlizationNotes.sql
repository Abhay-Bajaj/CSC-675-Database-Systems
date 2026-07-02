
-- tables need to be plural
-- no negative primary keys, unsigned

-- PK (primary key), NN (not null), UN (unsigned)
-- UQ (unique key)
-- ZF (zero field), 000000000 == 000000001 (when id = 1)
-- AI (auto increment)
-- GA (generated attribute) --- Customer table, fist_name, last_customer, fullname = concat(first_name, ' ' , last_name)
--    --> fullname = firstname + ' ' + lastname (same as programming language)
--    --> SQL: CONCAT(name, ' ', lastname)
CREATE TABLE IF NOT EXISTS Drones (
    droneID     INT UNSIGNED    PRIMARY KEY NOT NULL, -- [or] UNIQUE
    name        VARCHAR(45)     NOT NULL

);


-- INT(8), 12345678[cuts 9]
CREATE TABLE IF NOT EXISTS Packets (
    PacketID    INT UNSIGNED    PRIMARY KEY NOT NULL,
    description VARCHAR(45)     NOT NULL
);


-- delivery status is multivalued (created, shipped, canceled, delivered, from_location_id, to_location_id)
-- --> double circle for delivery status
-- CONSTRAINT
-- FOREIGN KEY, FK_DRONEID (not unique across database)
-- --> [TYPE OF KEY] _ [NAME OF TABLE] _ [NAME OF ATTRIBUTE] (rule to not duplicate constraint)
-- --> FK_DRONEDELIVERY_DRONEID
-- foreign key RESTRICT, NO ACTION, CASCADE
CREATE TABLE IF NOT EXISTS DroneDeliveries (
    DoneDeliveryID    INT UNSIGNED  PRIMARY KEY NOT NULL,
    FromLocationID    INT   NOT NULL,       -- now we are passing 1NF
    ToLocationID      INT   NOT NULL,       -- now we are passing 1NF
    DroneID           INT UNSIGNED  NOT NULL,
    -- PacketID          INT UNSIGNED  NOT NULL,
    -- Status -- ENUM("created", "canceled", ...)
    deliveryStatusID  INT UNSIGNED  NOT NULL,

    CONSTRAINT FK_DRONEDELIVERY_DRONEID FOREIGN KEY (DroneID) REFERENCES Drones(DroneID)
        On Update CASCADE,
        On Delete RESTRICT,

    CONSTRAINT FK_DRONEDELIVER_DRONEID   FOREIGN KEY (PacketID) REFERENCES Packets(PacketID)
        On Update CASCADE,
        On Delete RESTRICT,

    CONSTRAINT FK_DRONEDELIVER_FromLocationID   FOREIGN KEY (FromLocationID) REFERENCES Locations(LocationID)
        On Update CASCADE,
        On Delete RESTRICT,

    CONSTRAINT FK_DRONEDELIVER_ToLocationID   FOREIGN KEY (ToLocationID) REFERENCES Locations(LocationID)
        On Update CASCADE,
        On Delete RESTRICT,

    CONSTRAINT FK_DRONEDELIVER_DeliveryStatusID  FOREIGN KEY (DeliveryStatusID) REFERENCES DeliveryStatuses(DeliveryStatusID)
        On Update CASCADE,
        On Delete RESTRICT
);

-- (done_delivery_id, PacketID, DroneID (all are primary keys, this is a candidate key)
-- from -- has to be dependent on: this is 2NF -- done_delivery_id, PAcketID, DroneID
-- 2NF: PacketID, DroneID cannot be primary keys -- now we are passing 2NF

-- < belongs >


CREATE TABLE IF NOT EXISTS PacketDelivery (
    DeliveryID      INT UNSIGNED PRIMARY KEY NOT NULL,
    PacketID        INT UNSIGNED NOT NULL,
    CustomerID      INT UNSIGNED NOT NULL,

    CONSTRAINT FK_PacketDelivery_DeliveryID  FOREIGN KEY (PacketID) REFERENCES Packets(PacketID)
    On Update CASCADE,
    On Delete RESTRICT,

    CONSTRAINT FK_PacketDelivery_CustomerID  FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
    On Update CASCADE,
    On Delete CASCADE
);





-- < create >
CREATE TABLE IF NOT EXISTS Customer (
    CustomerID  INT UNSIGNED NOT NULL PRIMARY KEY,
    name        VARCHAR(45) NOT NULL,
    address     INT NOT NULL,
    email       VARCHAR(45) NOT NULL,

    CONSTRAINT FK_Customer_address  FOREIGN KEY (address) REFERENCES Locations(LocationID)
    On Update CASCADE,
    On Delete NO ACTION
);




CREATE TABLE IF NT EXISTS Locations (
    LocationID      INT UNSIGNED NOT NULL PRIMARY KEY,
    StreetNumber    INT,
    StreetName      VARCHAR(45),
    City            VARCHAR(45),
    State           CHAR(2),
    ZipCode         INT
);





CREATE TABLE IF NOT EXISTS DeliveryStatuses (
    DeliveryStatusID     TINYINT UNSIGNED NOT NULL,
    Description          VARCHAR(45) NOT NULL

);



