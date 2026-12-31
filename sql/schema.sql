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
FOREIGN KEY (UserID) REFERENCES users(UserID) ON DELETE SET NULL,
FOREIGN KEY (SessionID) REFERENCES sessions(SessionID) ON DELETE CASCADE);

CREATE TABLE robots (
    robotid INTEGER PRIMARY KEY AUTOINCREMENT,
    uuid VARCHAR(36) NOT NULL UNIQUE,
    name VARCHAR(255),
    Manufacturer VARCHAR(255),
    Country VARCHAR(100),
    Category VARCHAR(100),
    Release_year INTEGER,
    Description TEXT,
    Price_US REAL,
    image_url TEXT,
    official_url TEXT,
    created DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE robot_specs(
RobotID INTEGER PRIMARY KEY,
Height_CM REAL,
Weight_KG REAL,
DOF INTEGER,
Max_Speed_MS REAL,
Payload_KG REAL,
Battery_Life_hours REAL,
Max_Torque_nm REAL,
Reach_mm REAL,
Processor TEXT,
GPU TEXT,
Actuator_Type TEXT,
Camera TEXT,
Lidar TEXT,
IMU INTEGER,
Force_Sensor INTEGER,
Tactile_Sensor INTEGER,
Control_Method TEXT,
Learning_Method TEXT,
AI_Model TEXT,
Autonomous_Navigation INTEGER,
Language_Control INTEGER,
Ros_Support INTEGER,
Simulation_Platform TEXT,
FOREIGN KEY (RobotID) REFERENCES robots(RobotID) );

CREATE TABLE collection_items (
    ItemID INTEGER PRIMARY KEY AUTOINCREMENT,
    CollectionID INTEGER,
    RobotID INTEGER,
    Note TEXT,
    created DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (CollectionID) REFERENCES collections(CollectionID),
    FOREIGN KEY (RobotID) REFERENCES robots(RobotID)
);
