-- User-role mapping for Kanto Craft Apparel

CREATE TABLE IF NOT EXISTS `roles` (
  `role_id` int(11) NOT NULL AUTO_INCREMENT,
  `role_name` varchar(60) NOT NULL,
  PRIMARY KEY (`role_id`),
  UNIQUE KEY `uq_roles_role_name` (`role_name`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `roles` (`role_name`) VALUES
  ('Production Supervisor'),
  ('Lead Sewer'),
  ('Store Manager'),
  ('Kiosk Sales Associate'),
  ('Footwear Cobbler'),
  ('Store Associate'),
  ('Inventory Coordinator'),
  ('Sewer'),
  ('Quality Control Inspector')
ON DUPLICATE KEY UPDATE `role_name` = VALUES(`role_name`);

CREATE TABLE IF NOT EXISTS `user_roles` (
  `employee_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  PRIMARY KEY (`employee_id`, `role_id`),
  KEY `role_id` (`role_id`),
  CONSTRAINT `fk_user_roles_employee`
    FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`)
    ON UPDATE CASCADE ON DELETE CASCADE,
  CONSTRAINT `fk_user_roles_role`
    FOREIGN KEY (`role_id`) REFERENCES `roles` (`role_id`)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

INSERT INTO `user_roles` (`employee_id`, `role_id`)
SELECT e.`employee_id`, r.`role_id`
FROM `employees` AS e
JOIN `roles` AS r ON r.`role_name` = e.`job_role`
ON DUPLICATE KEY UPDATE
  `role_id` = VALUES(`role_id`);
