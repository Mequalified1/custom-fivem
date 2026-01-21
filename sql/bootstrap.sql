CREATE TABLE IF NOT EXISTS `users` (
  `identifier` VARCHAR(60) NOT NULL,
  `accounts` LONGTEXT,
  `job` VARCHAR(30) DEFAULT 'unemployed',
  `job_grade` INT DEFAULT 0,
  `inventory` LONGTEXT,
  `position` VARCHAR(255),
  PRIMARY KEY (`identifier`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `items` (
  `name` VARCHAR(50) NOT NULL,
  `label` VARCHAR(50) NOT NULL,
  `weight` INT NOT NULL DEFAULT 0,
  `rare` TINYINT(1) NOT NULL DEFAULT 0,
  `can_remove` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO `items` (`name`, `label`, `weight`, `rare`, `can_remove`) VALUES
('water', 'Water Bottle', 1, 0, 1),
('bread', 'Bread', 1, 0, 1);
