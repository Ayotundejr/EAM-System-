CREATE TABLE IF NOT EXISTS `company` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_code` varchar(50) NOT NULL UNIQUE,
	`company_name` varchar(200) NOT NULL,
	`timezone` varchar(64),
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `app_user` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`email` varchar(255) NOT NULL UNIQUE,
	`display_name` varchar(200),
	`is_active` boolean NOT NULL DEFAULT 1,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `role` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`role_code` varchar(50) NOT NULL UNIQUE,
	`role_name` varchar(200) NOT NULL,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `location` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`location_code` varchar(50) NOT NULL UNIQUE,
	`location_name` varchar(200) NOT NULL,
	`parent_location_id` bigint,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `asset_category` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`category_code` varchar(50) NOT NULL UNIQUE,
	`category_name` varchar(200) NOT NULL,
	`parent_category_id` bigint,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `asset` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`asset_code` varchar(100) NOT NULL UNIQUE,
	`asset_name` varchar(200) NOT NULL,
	`asset_category_id` bigint NOT NULL,
	`serial_number` varchar(100),
	`purchase_date` date,
	`asset_status_id` bigint COMMENT 'Operational lifecycle status (e.g., active, in repair, retired).',
	`asset_tag` varchar(255) COMMENT 'Optional RFID/barcode tag.',
	`warranty_start_date` date,
	`warranty_end_date` date,
	`manufacturer` varchar(255),
	`model` varchar(255),
	`criticality` varchar(255) COMMENT 'Operational criticality (e.g., low/medium/high).',
	`operating_location_id` bigint COMMENT 'Current/primary operating location.',
	`decommission_date` date,
	`is_operational` boolean COMMENT 'Convenience flag for operational filtering.',
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`asset_location_id` bigint COMMENT 'Alias for current operating location (optional).',
	`asset_serial_alt` varchar(255) COMMENT 'Optional alternate serial/identifier.',
	`asset_notes` text COMMENT 'Operational notes (non-master data).',
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `project` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`project_code` varchar(50) NOT NULL UNIQUE,
	`project_name` varchar(200) NOT NULL,
	`start_date` date,
	`end_date` date,
	`status_id` bigint COMMENT 'Normalized project status.',
	`status` varchar(30) COMMENT 'Legacy free-text status (keep for backward compatibility).',
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `asset_assignment` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`asset_id` bigint NOT NULL,
	`project_id` bigint,
	`location_id` bigint,
	`assignment_type` varchar(30) NOT NULL DEFAULT '''PROJECT'' ',
	`assignment_status_id` bigint COMMENT 'Normalized assignment status.',
	`assignment_status` varchar(30) NOT NULL UNIQUE DEFAULT '''ACTIVE'' ' COMMENT 'Legacy free-text status (keep for backward compatibility).',
	`is_active` boolean COMMENT 'Convenience flag for active assignment filtering.',
	`start_date` date NOT NULL,
	`end_date` date,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `maintenance_work_order` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`work_order_code` varchar(50) NOT NULL UNIQUE,
	`asset_id` bigint NOT NULL,
	`work_order_type` varchar(30),
	`priority` varchar(20),
	`status_id` bigint COMMENT 'Normalized work order status.',
	`status` varchar(30) COMMENT 'Legacy free-text status (keep for backward compatibility).',
	`scheduled_date` date,
	`completed_date` date,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `maintenance_activity` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`work_order_id` bigint NOT NULL,
	`activity_code` varchar(50),
	`activity_description` text,
	`sequence_no` int,
	`status_id` bigint COMMENT 'Normalized activity status.',
	`status` varchar(30) COMMENT 'Legacy free-text status (keep for backward compatibility).',
	`planned_date` date,
	`actual_date` date,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `inventory_item` (
	`default_location_id` bigint COMMENT 'Default warehouse/storage location for this item.',
	`is_active` boolean COMMENT 'Convenience flag for item availability.',
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`item_code` varchar(100) NOT NULL UNIQUE,
	`item_name` varchar(200) NOT NULL,
	`uom` varchar(30),
	`reorder_point` decimal(18,4),
	`is_serial_tracked` boolean NOT NULL DEFAULT 0,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `inventory_transaction` (
	`inventory_location_id` bigint COMMENT 'Where the inventory moved from/to.',
	`reference_entity_type` varchar(255) COMMENT 'Normalized reference type (optional).',
	`reference_entity_id` bigint COMMENT 'Normalized reference id (optional).',
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`created_by` bigint NOT NULL,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`reference_id` bigint,
	`reference_type` varchar(50),
	`transaction_date` date NOT NULL,
	`quantity` decimal(18,4) NOT NULL,
	`transaction_type` varchar(30) NOT NULL,
	`inventory_item_id` bigint NOT NULL,
	`transaction_code` varchar(50) UNIQUE,
	`company_id` bigint NOT NULL,
	`id` bigint AUTO_INCREMENT NOT NULL,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `inspection` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`inspection_code` varchar(50),
	`asset_id` bigint NOT NULL,
	`inspection_date` date NOT NULL,
	`inspector_user_id` bigint,
	`result_status_id` bigint COMMENT 'Normalized inspection result status.',
	`result_status` varchar(30) COMMENT 'Legacy free-text result status (keep for backward compatibility).',
	`notes` text,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `meter_reading` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`asset_id` bigint NOT NULL,
	`meter_name` varchar(100) NOT NULL,
	`reading_value` decimal(18,4) NOT NULL,
	`reading_date` date NOT NULL,
	`unit_of_measure` varchar(30),
	`source` varchar(50),
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `cost_record` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`cost_code` varchar(50),
	`asset_id` bigint,
	`work_order_id` bigint,
	`supplier_id` bigint,
	`cost_amount` decimal(18,2) NOT NULL,
	`currency_code` varchar(3),
	`cost_date` date,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `supplier` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`supplier_code` varchar(50) NOT NULL UNIQUE,
	`supplier_name` varchar(200) NOT NULL,
	`phone` varchar(50),
	`email` varchar(255),
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `document` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`document_code` varchar(50),
	`document_title` varchar(200) NOT NULL,
	`document_type` varchar(50),
	`storage_uri` varchar(500) NOT NULL,
	`reference_type` varchar(50),
	`reference_id` bigint,
	`uploaded_date` date,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `alert` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`alert_code` varchar(50),
	`alert_type` varchar(50) NOT NULL,
	`severity` varchar(20),
	`asset_id` bigint,
	`work_order_id` bigint,
	`message` text,
	`is_resolved` boolean NOT NULL DEFAULT 0,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `notification` (
	`user_id` bigint,
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`notification_code` varchar(50),
	`alert_id` bigint,
	`channel` varchar(30),
	`message` text,
	`sent_date` timestamp,
	`read_date` timestamp,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `audit_log` (
	`actor_user_id` bigint,
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`event_type` varchar(50) NOT NULL,
	`entity_type` varchar(100) NOT NULL,
	`entity_id` bigint,
	`event_date` timestamp NOT NULL,
	`before_state` json,
	`after_state` json,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `dashboard_snapshot` (
	`generated_by_user_id` bigint,
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`snapshot_date` date NOT NULL UNIQUE,
	`snapshot_type` varchar(50) NOT NULL UNIQUE,
	`payload` json NOT NULL,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
CREATE TABLE IF NOT EXISTS `kpi_snapshot` (
	`id` bigint AUTO_INCREMENT NOT NULL,
	`company_id` bigint NOT NULL,
	`dashboard_snapshot_id` bigint NOT NULL UNIQUE,
	`kpi_code` varchar(50) NOT NULL UNIQUE,
	`kpi_value` decimal(18,4),
	`kpi_unit` varchar(30),
	`calculated_date` date NOT NULL,
	`is_deleted` boolean NOT NULL DEFAULT 0,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
	PRIMARY KEY (`id`)
);
-- Reference table for asset lifecycle statuses (per company).
CREATE TABLE IF NOT EXISTS `status_asset` (
	`id` bigint NOT NULL,
	`company_id` bigint NOT NULL,
	`status_code` varchar(255) NOT NULL COMMENT 'Stable code used by UI/workflows.',
	`status_name` varchar(255) NOT NULL,
	`is_default` boolean,
	`is_deleted` boolean NOT NULL,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Reference table for asset lifecycle statuses (per company).';
-- Reference table for asset assignment statuses (per company).
CREATE TABLE IF NOT EXISTS `status_assignment` (
	`id` bigint NOT NULL,
	`company_id` bigint NOT NULL,
	`status_code` varchar(255) NOT NULL,
	`status_name` varchar(255) NOT NULL,
	`is_deleted` boolean NOT NULL,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Reference table for asset assignment statuses (per company).';
-- Reference table for project statuses (per company).
CREATE TABLE IF NOT EXISTS `status_project` (
	`id` bigint NOT NULL,
	`company_id` bigint NOT NULL,
	`status_code` varchar(255) NOT NULL,
	`status_name` varchar(255) NOT NULL,
	`is_deleted` boolean NOT NULL,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Reference table for project statuses (per company).';
-- Reference table for maintenance work order statuses (per company).
CREATE TABLE IF NOT EXISTS `status_work_order` (
	`id` bigint NOT NULL,
	`company_id` bigint NOT NULL,
	`status_code` varchar(255) NOT NULL,
	`status_name` varchar(255) NOT NULL,
	`is_deleted` boolean NOT NULL,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Reference table for maintenance work order statuses (per company).';
-- Reference table for maintenance activity statuses (per company).
CREATE TABLE IF NOT EXISTS `status_activity` (
	`id` bigint NOT NULL,
	`company_id` bigint NOT NULL,
	`status_code` varchar(255) NOT NULL,
	`status_name` varchar(255) NOT NULL,
	`is_deleted` boolean NOT NULL,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Reference table for maintenance activity statuses (per company).';
-- Reference table for inspection result statuses (per company).
CREATE TABLE IF NOT EXISTS `status_inspection` (
	`id` bigint NOT NULL,
	`company_id` bigint NOT NULL,
	`status_code` varchar(255) NOT NULL,
	`status_name` varchar(255) NOT NULL,
	`is_deleted` boolean NOT NULL,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Reference table for inspection result statuses (per company).';
-- Join table implementing the missing User ↔ Role relationship (many-to-many) per company.
CREATE TABLE IF NOT EXISTS `user_role` (
	`id` bigint NOT NULL,
	`company_id` bigint NOT NULL,
	`user_id` bigint NOT NULL,
	`role_id` bigint NOT NULL,
	`is_deleted` boolean NOT NULL,
	`created_by` bigint NOT NULL,
	`created_date` timestamp NOT NULL,
	`modified_by` bigint NOT NULL,
	`modified_date` timestamp NOT NULL,
	PRIMARY KEY (`id`)
) COMMENT='Join table implementing the missing User ↔ Role relationship (many-to-many) per company.';
ALTER TABLE `app_user` ADD CONSTRAINT `app_user_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `role` ADD CONSTRAINT `role_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `location` ADD CONSTRAINT `location_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `location` ADD CONSTRAINT `location_fk4` FOREIGN KEY (`parent_location_id`) REFERENCES `location`(`id`);
ALTER TABLE `asset_category` ADD CONSTRAINT `asset_category_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `asset_category` ADD CONSTRAINT `asset_category_fk4` FOREIGN KEY (`parent_category_id`) REFERENCES `asset_category`(`id`);
ALTER TABLE `asset` ADD CONSTRAINT `asset_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `asset` ADD CONSTRAINT `asset_fk4` FOREIGN KEY (`asset_category_id`) REFERENCES `asset_category`(`id`);
ALTER TABLE `asset` ADD CONSTRAINT `asset_fk7` FOREIGN KEY (`asset_status_id`) REFERENCES `status_asset`(`id`);
ALTER TABLE `asset` ADD CONSTRAINT `asset_fk14` FOREIGN KEY (`operating_location_id`) REFERENCES `location`(`id`);
ALTER TABLE `asset` ADD CONSTRAINT `asset_fk22` FOREIGN KEY (`asset_location_id`) REFERENCES `location`(`id`);
ALTER TABLE `project` ADD CONSTRAINT `project_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `project` ADD CONSTRAINT `project_fk6` FOREIGN KEY (`status_id`) REFERENCES `status_project`(`id`);
ALTER TABLE `asset_assignment` ADD CONSTRAINT `asset_assignment_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `asset_assignment` ADD CONSTRAINT `asset_assignment_fk2` FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`);
ALTER TABLE `asset_assignment` ADD CONSTRAINT `asset_assignment_fk3` FOREIGN KEY (`project_id`) REFERENCES `project`(`id`);
ALTER TABLE `asset_assignment` ADD CONSTRAINT `asset_assignment_fk4` FOREIGN KEY (`location_id`) REFERENCES `location`(`id`);
ALTER TABLE `asset_assignment` ADD CONSTRAINT `asset_assignment_fk6` FOREIGN KEY (`assignment_status_id`) REFERENCES `status_assignment`(`id`);
ALTER TABLE `maintenance_work_order` ADD CONSTRAINT `maintenance_work_order_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `maintenance_work_order` ADD CONSTRAINT `maintenance_work_order_fk3` FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`);
ALTER TABLE `maintenance_work_order` ADD CONSTRAINT `maintenance_work_order_fk6` FOREIGN KEY (`status_id`) REFERENCES `status_work_order`(`id`);
ALTER TABLE `maintenance_activity` ADD CONSTRAINT `maintenance_activity_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `maintenance_activity` ADD CONSTRAINT `maintenance_activity_fk2` FOREIGN KEY (`work_order_id`) REFERENCES `maintenance_work_order`(`id`);
ALTER TABLE `maintenance_activity` ADD CONSTRAINT `maintenance_activity_fk6` FOREIGN KEY (`status_id`) REFERENCES `status_activity`(`id`);
ALTER TABLE `inventory_item` ADD CONSTRAINT `inventory_item_fk0` FOREIGN KEY (`default_location_id`) REFERENCES `location`(`id`);
ALTER TABLE `inventory_item` ADD CONSTRAINT `inventory_item_fk3` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `inventory_transaction` ADD CONSTRAINT `inventory_transaction_fk0` FOREIGN KEY (`inventory_location_id`) REFERENCES `location`(`id`);
ALTER TABLE `inventory_transaction` ADD CONSTRAINT `inventory_transaction_fk13` FOREIGN KEY (`inventory_item_id`) REFERENCES `inventory_item`(`id`);
ALTER TABLE `inventory_transaction` ADD CONSTRAINT `inventory_transaction_fk15` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `inspection` ADD CONSTRAINT `inspection_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `inspection` ADD CONSTRAINT `inspection_fk3` FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`);
ALTER TABLE `inspection` ADD CONSTRAINT `inspection_fk5` FOREIGN KEY (`inspector_user_id`) REFERENCES `app_user`(`id`);
ALTER TABLE `inspection` ADD CONSTRAINT `inspection_fk6` FOREIGN KEY (`result_status_id`) REFERENCES `status_inspection`(`id`);
ALTER TABLE `meter_reading` ADD CONSTRAINT `meter_reading_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `meter_reading` ADD CONSTRAINT `meter_reading_fk2` FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`);
ALTER TABLE `cost_record` ADD CONSTRAINT `cost_record_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `cost_record` ADD CONSTRAINT `cost_record_fk3` FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`);
ALTER TABLE `cost_record` ADD CONSTRAINT `cost_record_fk4` FOREIGN KEY (`work_order_id`) REFERENCES `maintenance_work_order`(`id`);
ALTER TABLE `cost_record` ADD CONSTRAINT `cost_record_fk5` FOREIGN KEY (`supplier_id`) REFERENCES `supplier`(`id`);
ALTER TABLE `supplier` ADD CONSTRAINT `supplier_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `document` ADD CONSTRAINT `document_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `alert` ADD CONSTRAINT `alert_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `alert` ADD CONSTRAINT `alert_fk5` FOREIGN KEY (`asset_id`) REFERENCES `asset`(`id`);
ALTER TABLE `alert` ADD CONSTRAINT `alert_fk6` FOREIGN KEY (`work_order_id`) REFERENCES `maintenance_work_order`(`id`);
ALTER TABLE `notification` ADD CONSTRAINT `notification_fk0` FOREIGN KEY (`user_id`) REFERENCES `app_user`(`id`);
ALTER TABLE `notification` ADD CONSTRAINT `notification_fk2` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `notification` ADD CONSTRAINT `notification_fk4` FOREIGN KEY (`alert_id`) REFERENCES `alert`(`id`);
ALTER TABLE `audit_log` ADD CONSTRAINT `audit_log_fk0` FOREIGN KEY (`actor_user_id`) REFERENCES `app_user`(`id`);
ALTER TABLE `audit_log` ADD CONSTRAINT `audit_log_fk2` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `dashboard_snapshot` ADD CONSTRAINT `dashboard_snapshot_fk0` FOREIGN KEY (`generated_by_user_id`) REFERENCES `app_user`(`id`);
ALTER TABLE `dashboard_snapshot` ADD CONSTRAINT `dashboard_snapshot_fk2` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `kpi_snapshot` ADD CONSTRAINT `kpi_snapshot_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `kpi_snapshot` ADD CONSTRAINT `kpi_snapshot_fk2` FOREIGN KEY (`dashboard_snapshot_id`) REFERENCES `dashboard_snapshot`(`id`);
ALTER TABLE `status_asset` ADD CONSTRAINT `status_asset_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `status_assignment` ADD CONSTRAINT `status_assignment_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `status_project` ADD CONSTRAINT `status_project_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `status_work_order` ADD CONSTRAINT `status_work_order_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `status_activity` ADD CONSTRAINT `status_activity_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `status_inspection` ADD CONSTRAINT `status_inspection_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `user_role` ADD CONSTRAINT `user_role_fk1` FOREIGN KEY (`company_id`) REFERENCES `company`(`id`);
ALTER TABLE `user_role` ADD CONSTRAINT `user_role_fk2` FOREIGN KEY (`user_id`) REFERENCES `user`(`id`);
ALTER TABLE `user_role` ADD CONSTRAINT `user_role_fk3` FOREIGN KEY (`role_id`) REFERENCES `role`(`id`);
CREATE INDEX `idx_asset_assignment_asset_dates` USING BTREE ON `asset_assignment` (`company_id`, `asset_id`, `start_date`, `end_date`);
CREATE INDEX `idx_inventory_tx_item_date` USING BTREE ON `inventory_transaction` (`company_id`, `inventory_item_id`, `transaction_date`);
CREATE UNIQUE INDEX `uq_status_asset_company_code` USING BTREE ON `status_asset` (`company_id`, `status_code`);
CREATE UNIQUE INDEX `uq_status_assignment_company_code` USING BTREE ON `status_assignment` (`company_id`, `status_code`);
CREATE UNIQUE INDEX `uq_status_project_company_code` USING BTREE ON `status_project` (`company_id`, `status_code`);
CREATE UNIQUE INDEX `uq_status_work_order_company_code` USING BTREE ON `status_work_order` (`company_id`, `status_code`);
CREATE UNIQUE INDEX `uq_status_activity_company_code` USING BTREE ON `status_activity` (`company_id`, `status_code`);
CREATE UNIQUE INDEX `uq_status_inspection_company_code` USING BTREE ON `status_inspection` (`company_id`, `status_code`);
CREATE UNIQUE INDEX `uq_user_role_company_user_role` USING BTREE ON `user_role` (`company_id`, `user_id`, `role_id`);