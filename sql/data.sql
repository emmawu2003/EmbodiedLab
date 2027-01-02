PRAGMA foreign_keys = ON;
INSERT INTO Categories(Name, Slug, Description, image_url, ParentID)
VALUES ('Humanoid','humanoid', 'Human-like body structure','Humanoid',
'/image/G1.png',NULL),
('Quadruped','quadruped','Four-legged mobile platform','/image/Spot.png',NULL),
('Industrial Robot','industrial-robot', 'Robotic arm for industrial tasks',
'/image/Panda.png',NULL),
('Service Robot','service-robot', 'Robot for personal or commercial assistance',
'/image/service.jpg',NULL);


INSERT INTO robots (uuid,name,Manufacturer,Country,CategoryID,Release_year,
Description,Price_USD,image_url,official_url)
VALUES (
    '550e8400-e29b-41d4-a716-446655440001','G1','Unitree','China',1,2024,'Humanoid for locomotion research, base version',16000,'/image/G1.png',
    'https://www.unitree.com/g1'
);
(
    '550e8400-e29b-41d4-a716-446655440002','H1','Unitree','China',1,2023,'Full-size biped for dynamic walking research',NULL,
    '/image/G1.png','https://www.unitree.com/h1');
(
    '550e8400-e29b-41d4-a716-446655440003','R1','Unitree','China',1,2025,'Lightweight biped for motion training',NULL,
    '/image/r1.png','https://www.unitree.com/r1'
);
(
    '550e8400-e29b-41d4-a716-446655440004','Optimus','Tesla','USA',1,2022,'Prototype for repetitive manual tasks',NULL,
    '/image/optimus.png','https://www.tesla.com/AI'
);

(
    '550e8400-e29b-41d4-a716-446655440005','Atlas (Electric)','Boston Dynamics','USA',1,2024,'Electric humanoid for material handling',
    NULL,'/image/atlas.png','https://bostondynamics.com/atlas/'
);

(
    '550e8400-e29b-41d4-a716-446655440006','Figure 01','Figure AI','USA',1,2023,'First-generation humanoid for manipulation',
    NULL,'/image/figure1.png','https://www.figure.ai'
);

(
    '550e8400-e29b-41d4-a716-446655440007','Figure 02','Figure AI','USA',1,2024,'Humanoid tested in automotive production',NULL,
    '/image/figure2.png','https://www.figure.ai'

);

(
    '550e8400-e29b-41d4-a716-446655440008','Digit','Agility Robotics','USA',1,2019,'Biped for moving warehouse totes',NULL,
    '/image/Digit.png','https://www.agilityrobotics.com'
);

(
    '550e8400-e29b-41d4-a716-446655440009','Apollo','Apptronik','USA',1,2023,'Warehouse humanoid with swappable batteries',NULL,
    '/image/Apollo.png', 'https://apptronik.com'
);

(
    '550e8400-e29b-41d4-a716-446655440010','NEO','1X Technologies','Norway',1,NULL,'Home assistant for household chores',
    NULL,'/image/NEO.png','https://www.1x.tech'
);

(
    '550e8400-e29b-41d4-a716-446655440011','Walker S','UBTECH','China',1,2023,'Humanoid for factory work',
    NULL,'/image/WalkerS.png', 'https://www.ubtrobot.com'
);

(
    '550e8400-e29b-41d4-a716-446655440012','GR-1','Fourier Intelligence','China',1,2023,'Humanoid for movement research',
    NULL,'/image/GR-1.png','https://www.fftai.com'
);

(
    '550e8400-e29b-41d4-a716-446655440013','Ameca','Engineered Arts','UK',1,2021,'Expressive robot for social interaction',
    NULL,'images/Ameca.png','https://www.engineeredarts.co.uk'
);

(
    '550e8400-e29b-41d4-a716-446655440014','ASIMO','Honda','Japan',1,2000,'Original 2000 walking demonstrator',NULL,
    'images/asimo.png','https://global.honda'
);

(
    '550e8400-e29b-41d4-a716-446655440015','Phoenix','Sanctuary AI','Canada',1,2023,'Humanoid for dexterous manual work',
    NULL,'images/Phoneix.png','https://sanctuary.ai'
);

(
    '550e8400-e29b-41d4-a716-446655440016','Spot','Boston Dynamics','USA',2,2019,'Mobile inspection platform without arm',
    NULL,'images/Spot.png','https://bostondynamics.com/products/spot/'
);

(
    '550e8400-e29b-41d4-a716-446655440017','Go2','Unitree','China',2,2023,'Compact quadruped for research and education',
    NULL,'images/Go2.png','https://www.unitree.com/go2'
);

(
    '550e8400-e29b-41d4-a716-446655440018','B2','Unitree','China',2,2023,'Industrial quadruped for rough terrain',
    NULL,'images/B2.png','https://www.unitree.com/b2'
);

(
    '550e8400-e29b-41d4-a716-446655440019','ANYmal','ANYbotics','Switzerland',2,NULL,'Quadruped for autonomous plant inspection',
    NULL,'images/ANYmal.png','https://www.anybotics.com'
);

(
    '550e8400-e29b-41d4-a716-446655440020','Vision 60','Ghost Robotics','USA',2,NULL,'Legged platform for field operations',
    NULL,'images/Ghost.png','https://www.ghostrobotics.io'
);

(
    '550e8400-e29b-41d4-a716-446655440021','CyberDog 2','Xiaomi','China',2,2023,'Consumer robot dog for interaction',
    NULL,'image/CyberDog2.png','https://www.mi.com'
);

(
    '550e8400-e29b-41d4-a716-446655440022','UR5e','Universal Robots','Denmark',3,2018,'Collaborative arm for light assembly',
    NULL,'image/Ur5e.png','https://www.universal-robots.com'
);

(
    '550e8400-e29b-41d4-a716-446655440023','UR10e','Universal Robots','Denmark',3,2018,'Original 10 kg payload configuration',
    NULL,'image/UR10e.png','https://www.universal-robots.com'
);

(
    '550e8400-e29b-41d4-a716-446655440024','Panda','Franka Emika','Germany',3,2017,'Torque-controlled research arm',
    NULL,'image/Panda.png','https://franka.de'
);

(
    '550e8400-e29b-41d4-a716-446655440025','IRB 1200','ABB','Switzerland',3,2014,'Compact arm for machine tending',
    NULL,'image/IRB1200.png','https://www.abb.com'
);

(
    '550e8400-e29b-41d4-a716-446655440026','LBR iiwa','KUKA','Germany',3,2013,'Force-sensitive collaborative arm',
    NULL,'image/LBR.png','https://www.kuka.com'
);

(
    '550e8400-e29b-41d4-a716-446655440027','Pepper','SoftBank Robotics','Japan',4,2014,'Social robot with a wheeled base',
    NULL,'image/Pepper.png','https://www.softbankrobotics.com'
);

(
    '550e8400-e29b-41d4-a716-446655440028','BellaBot','Pudu Robotics','China',4,NULL,
    'Multi-tray restaurant delivery robot',NULL,'image/Bella.png','https://www.pudurobotics.com'

);

(
    '550e8400-e29b-41d4-a716-446655440029','KettyBot','Pudu Robotics','China',4,NULL,
    'Delivery robot with advertising display',NULL,'image/Ketty.png','https://www.pudurobotics.com'
);

(
    '550e8400-e29b-41d4-a716-446655440030','temi','temi','Israel',4,NULL,
    'Mobile telepresence assistant','image/temi.png','https://www.robotemi.com'

),
