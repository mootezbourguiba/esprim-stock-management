-- This script defines the entire database schema.
-- It is executed by Spring Boot before data.sql.

CREATE TABLE IF NOT EXISTS `category` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `description` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `client` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `address` varchar(255) DEFAULT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `supplier` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `contact_person` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `_user` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `email` varchar(255) DEFAULT NULL,
  `name` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `UK_k11y3pdtsrjgy8w9b6q4bjwrx` (`email`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `product` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `alert_threshold` int NOT NULL,
  `barcode` varchar(255) DEFAULT NULL,
  `current_stock` int NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `photo_url` varchar(255) DEFAULT NULL,
  `reference` varchar(255) DEFAULT NULL,
  `category_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FK1mtsbur82frn64de7balymq9s` (`category_id`),
  CONSTRAINT `FK1mtsbur82frn64de7balymq9s` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `movement` (
  `id` bigint NOT NULL AUTO_INCREMENT,
  `movement_date` datetime(6) DEFAULT NULL,
  `notes` varchar(255) DEFAULT NULL,
  `quantity` int NOT NULL,
  `type` varchar(255) DEFAULT NULL,
  `client_id` bigint DEFAULT NULL,
  `product_id` bigint NOT NULL,
  `supplier_id` bigint DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `FKd2q37f0b2i470ges9324e8olw` (`client_id`),
  KEY `FKrc2a17ws909f5qwv9viwbfdnj` (`product_id`),
  KEY `FKr0e50h45u6mku1v1e5reb33e5` (`supplier_id`),
  CONSTRAINT `FKd2q37f0b2i470ges9324e8olw` FOREIGN KEY (`client_id`) REFERENCES `client` (`id`),
  CONSTRAINT `FKr0e50h45u6mku1v1e5reb33e5` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`),
  CONSTRAINT `FKrc2a17ws909f5qwv9viwbfdnj` FOREIGN KEY (`product_id`) REFERENCES `product` (`id`)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS `supplier_categories` (
  `supplier_id` bigint NOT NULL,
  `category_id` bigint NOT NULL,
  PRIMARY KEY (`supplier_id`,`category_id`),
  KEY `FK1jrh72322t19teq11qxqwgo3w` (`category_id`),
  CONSTRAINT `FK1jrh72322t19teq11qxqwgo3w` FOREIGN KEY (`category_id`) REFERENCES `category` (`id`),
  CONSTRAINT `FKsbgp5a3mjce5ey35qdf8r3i6m` FOREIGN KEY (`supplier_id`) REFERENCES `supplier` (`id`)
) ENGINE=InnoDB;