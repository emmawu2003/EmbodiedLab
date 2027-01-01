PRAGMA foreign_keys = ON;
CREATE TABLE users(
    userid INTEGER PRIMARY KEY AUTOINCREMENT,
    fullname VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE
);


CREATE TABLE sessions(
    SessionID VARCHAR(36) PRIMARY KEY NOT NULL,
    UserID INTEGER,
    Created DATETIME DEFAULT CURRENT_TIMESTAMP,
    Expires DATETIME NOT NULL,
    FOREIGN KEY (UserID) REFERENCES users(UserID) ON DELETE CASCADE
);

CREATE TABLE collections(
CollectionID INTEGER PRIMARY KEY AUTOINCREMENT,
uuid VARCHAR(36) NOT NULL UNIQUE,
SessionID VARCHAR(36),
UserID INTEGER,
Title VARCHAR(25),
Description TEXT,
Created DATETIME DEFAULT CURRENT_TIMESTAMP,
CHECK ((SessionID IS NULL) != (UserID IS NULL)),
FOREIGN KEY (UserID) REFERENCES users(UserID) ON DELETE SET NULL,
FOREIGN KEY (SessionID) REFERENCES sessions(SessionID) ON DELETE CASCADE
);

CREATE TABLE robots (
    robotid INTEGER PRIMARY KEY AUTOINCREMENT,
    uuid VARCHAR(36) NOT NULL UNIQUE,
    name VARCHAR(255),
    Manufacturer VARCHAR(255),
    Country VARCHAR(100),
    CategoryID INTEGER NOT NULL,
    Release_year INTEGER,
    Description TEXT,
    Price_USD REAL,
    image_url TEXT,
    official_url TEXT,
    created DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    Updated DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);

CREATE TABLE Categories (
    CategoryID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(100) NOT NULL UNIQUE,
    Slug VARCHAR(100) NOT NULL UNIQUE,
    Description TEXT,
    image_url TEXT,
    ParentID INTEGER,
    FOREIGN KEY (parentid) REFERENCES categories(categoryid) ON DELETE SET NULL
);

CREATE TABLE Environments (
    EnvironmentId INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(100) NOT NULL UNIQUE,
    Slug VARCHAR(100) NOT NULL UNIQUE,
    Description TEXT
);

CREATE TABLE robot_env (
    RobotID INTEGER,
    EnvironmentId INTEGER,
    PRIMARY KEY (RobotID, EnvironmentId),
    FOREIGN KEY (RobotID) REFERENCES robots(robotid) ON DELETE CASCADE,
    FOREIGN KEY (EnvironmentId) REFERENCES environments(EnvironmentId) ON DELETE CASCADE
);

CREATE TABLE tags (
    TagID INTEGER PRIMARY KEY AUTOINCREMENT,
    Name VARCHAR(100) NOT NULL,
    TagType VARCHAR(50) NOT NULL,
    Slug VARCHAR(100) NOT NULL UNIQUE,
    Description TEXT
);

CREATE TABLE RobotTags (
    RobotID INTEGER,
    TagID INTEGER,
    source_url TEXT,
    Notes TEXT,
    Created DATETIME DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (RobotID, TagID),
    FOREIGN KEY (RobotID) REFERENCES robots(RobotID) ON DELETE CASCADE,
    FOREIGN KEY (TagID) REFERENCES tags(TagID) ON DELETE CASCADE

);
-- 
CREATE TABLE Physical_Specs (
    RobotID INTEGER PRIMARY KEY,
    Height_CM REAL,
    Weight_KG REAL,
    DOF INTEGER,
    Max_Speed_MS REAL,
    Payload_KG REAL,
    Battery_Life_hours REAL,
    FOREIGN KEY (RobotID) REFERENCES robots(RobotID) ON DELETE CASCADE
);


CREATE TABLE Hardware (
    RobotID INTEGER PRIMARY KEY,
    GPU TEXT,
    CPU TEXT,
    Actuator_Type TEXT,
    Power TEXT,
    FOREIGN KEY (RobotID) REFERENCES robots(RobotID) ON DELETE CASCADE
);

CREATE TABLE Sensors (
    RobotID INTEGER PRIMARY KEY,
    Camera TEXT,
    LiDar TEXT,
    IMU INTEGER CHECK (IMU IN (0, 1)),
    Force_Sensor INTEGER CHECK (Force_Sensor IN (0, 1)),
    Tactile_Sensor INTEGER CHECK (Tactile_Sensor IN (0, 1)),
    FOREIGN KEY (RobotID) REFERENCES robots(RobotID) ON DELETE CASCADE
);

CREATE TABLE Intelligence (
    RobotID INTEGER PRIMARY KEY,
    AI_Model TEXT,
    Control_Method TEXT,
    Learning_Method TEXT,
    Autonomous_Navigation INTEGER CHECK (Autonomous_Navigation IN (0, 1)),
    ROS_Support INTEGER  CHECK (ROS_Support IN (0, 1)),
    FOREIGN KEY (RobotID) REFERENCES robots(RobotID) ON DELETE CASCADE
);


CREATE TABLE collection_items (
    ItemID INTEGER PRIMARY KEY AUTOINCREMENT,
    CollectionID INTEGER,
    RobotID INTEGER,
    Note TEXT,
    Created DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (CollectionID, RobotID),
    FOREIGN KEY (CollectionID) REFERENCES collections(CollectionID),
    FOREIGN KEY (RobotID) REFERENCES robots(RobotID)
);
