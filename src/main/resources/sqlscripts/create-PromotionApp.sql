CREATE DATABASE IF NOT EXISTS PromotionApp;

CREATE TABLE PromotionApp.promotions (
    `promotion_id` INT AUTO_INCREMENT,
    `name` VARCHAR(255),
    `description` VARCHAR(255),
    `promotion_type` VARCHAR(255),
    `start_date` DATETIME,
    `end_date` DATETIME,
    `active` BOOLEAN,
PRIMARY KEY (promotion_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE PromotionApp.promotion_rules (
    `promotion_rule_id` INT AUTO_INCREMENT,
    `promotion_id` INT,
    `rule_type` VARCHAR(255),
    `rule_value` VARCHAR(255),
PRIMARY KEY (promotion_rule_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE PromotionApp.promotion_discounts (
    `promotion_discount_id` INT AUTO_INCREMENT,
    `promotion_id` INT,
    `discount_type` VARCHAR(255),
    `discount_value` DOUBLE,
PRIMARY KEY (promotion_discount_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

CREATE TABLE PromotionApp.promotion_redemptions (
    `promotion_redemption_id` INT AUTO_INCREMENT,
    `promotion_id` INT,
    `guest_id` INT,
    `order_id` INT,
    `redeemed_at` DATETIME,
PRIMARY KEY (promotion_redemption_id)) ENGINE=MyISAM DEFAULT CHARSET=latin1;

USE drcvelocity;
