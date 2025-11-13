/*
SQLyog - Free MySQL GUI v5.0
Host - 5.0.45-community-nt : Database - bigdatacloud
*********************************************************************
Server version : 5.0.45-community-nt
*/


create database if not exists `bigdatacloud`;

USE `bigdatacloud`;

/*Table structure for table `cloudfiles` */

DROP TABLE IF EXISTS `cloudfiles`;

CREATE TABLE `cloudfiles` (
  `id` int(11) NOT NULL auto_increment,
  `filename` varchar(100) NOT NULL,
  `filetype` varchar(100) NOT NULL,
  `category` varchar(100) NOT NULL,
  `filezie` mediumtext,
  `originalname` varchar(100) NOT NULL,
  `filedata` longblob,
  `cdate` date default NULL,
  `price` float default NULL,
  PRIMARY KEY  (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1;

/*Table structure for table `downloads` */

DROP TABLE IF EXISTS `downloads`;

CREATE TABLE `downloads` (
  `username` varchar(500) NOT NULL,
  `filename` varchar(500) NOT NULL,
  `fileid` int(11) default NULL,
  `filesize` double default NULL,
  `networkspeed` double default NULL,
  `downloadtime` varchar(500) NOT NULL,
  `cdate` timestamp NOT NULL default CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

/*Table structure for table `registrations` */

DROP TABLE IF EXISTS `registrations`;

CREATE TABLE `registrations` (
  `id` int(11) NOT NULL auto_increment,
  `custname` varchar(100) NOT NULL,
  `loginid` varchar(100) NOT NULL,
  `pswd` varchar(100) NOT NULL,
  `mobile` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `locality` varchar(100) NOT NULL,
  `address` varchar(100) NOT NULL,
  `city` varchar(100) NOT NULL,
  `state` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL,
  PRIMARY KEY  (`id`),
  UNIQUE KEY `loginid` (`loginid`),
  UNIQUE KEY `mobile` (`mobile`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `loginid_2` (`loginid`,`email`)
) ENGINE=InnoDB AUTO_INCREMENT=1 DEFAULT CHARSET=latin1;
