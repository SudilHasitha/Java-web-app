drop database `test`;
CREATE DATABASE  IF NOT EXISTS `test`;
USE `test`;

DROP TABLE IF EXISTS `eventTest`;

CREATE TABLE `eventTest` (
  `id` int(11) AUTO_INCREMENT,
  `Event_Name` varchar(45) DEFAULT NULL,
  `Event_Budget` double default null,
  `Seating_Capacity` int DEFAULT NULL,
  `Hall_Rating` int,
  `Location` varchar(45) default null,
  PRIMARY KEY (`id`)
);


alter table `eventTest` add description varchar(20);

INSERT INTO `eventTest` VALUES (1,'Wedding',50000.00,200,4,'Colombo');
INSERT INTO `eventTest` VALUES(2,'Birthday',120000.00,300,5,'Moratuwa');
INSERT INTO `eventTest` VALUES(3,'Annual Meeting',1908992.00,150,4,'Dehiwala');
INSERT INTO `eventTest` VALUES(4,'Conference',2342331.00,350,2,'Galle');
INSERT INTO `eventTest` VALUES(5,'Seminar',3000012.99,400,4,'Malabe');

CREATE TABLE `users` (
  `User_Name` varchar(45) ,
  `Password` varchar(45) ,
  `Email` varchar(45) ,
  PRIMARY KEY (`Password`)
);

INSERT INTO `users` VALUES ('Sudil','123','123@321');
drop table users

select * from users
