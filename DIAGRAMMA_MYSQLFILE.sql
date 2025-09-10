CREATE TABLE `users` (
  `user_id` int PRIMARY KEY,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) UNIQUE NOT NULL,
  `phone_number` varchar(255) UNIQUE,
  `profile_picture` varchar(255),
  `role_guest` bool NOT NULL DEFAULT 1,
  `role_host` bool NOT NULL,
  `created_at` timestamp DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE `properties` (
  `property_id` int PRIMARY KEY,
  `host_id` int NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` text,
  `location` varchar(255) NOT NULL,
  `price_per_night` decimal(10,2) NOT NULL,
  `fk_policy_id` int,
  `max_guests` int NOT NULL,
  `category_id` int NOT NULL,
  `rules` text,
  `created_at` timestamp DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE `bookings` (
  `booking_id` int PRIMARY KEY,
  `guest_id` int NOT NULL,
  `property_id` int NOT NULL,
  `check_in_date` date NOT NULL,
  `check_out_date` date NOT NULL,
  `guest_count` int NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'Pending',
  `created_at` timestamp DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE `payments` (
  `payment_id` int PRIMARY KEY,
  `user_id` int,
  `booking_id` int NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` timestamp DEFAULT (CURRENT_TIMESTAMP),
  `payment_status` varchar(255) DEFAULT 'Pending',
  `payment_method` varchar(255) NOT NULL
);

CREATE TABLE `reviews` (
  `review_id` int PRIMARY KEY,
  `from_user_id` int NOT NULL,
  `to_user_id` int NOT NULL,
  `property_id` int NOT NULL,
  `rating` decimal(3,2) DEFAULT 0,
  `comment` text,
  `review_date` timestamp DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE `messages` (
  `message_id` int PRIMARY KEY,
  `sender_id` int NOT NULL,
  `receiver_id` int NOT NULL,
  `message_text` text NOT NULL,
  `date_sent` timestamp DEFAULT (CURRENT_TIMESTAMP)
);

CREATE TABLE `amenity` (
  `amenity_id` int PRIMARY KEY,
  `amenity_name` text NOT NULL
);

CREATE TABLE `property_amenity` (
  `fk_property_id` int,
  `fk_amenity_id` int,
  PRIMARY KEY (`fk_property_id`, `fk_amenity_id`)
);

CREATE TABLE `category` (
  `category_id` int PRIMARY KEY,
  `name` text NOT NULL
);

CREATE TABLE `photo` (
  `photo_id` int PRIMARY KEY,
  `url` text NOT NULL,
  `fk_property_id` int
);

CREATE TABLE `wishlist` (
  `fk_user_id` int,
  `fk_property_id` int,
  `added_at` timestamp DEFAULT (CURRENT_TIMESTAMP),
  PRIMARY KEY (`fk_user_id`, `fk_property_id`)
);

CREATE TABLE `discount` (
  `discount_id` int PRIMARY KEY,
  `fk_property_id` int,
  `discount_rate` int,
  `start_date` datetime,
  `end_date` datetime
);

CREATE TABLE `availability` (
  `availability_id` int PRIMARY KEY,
  `fk_property_id` int,
  `available_date` date,
  `is_available` bool NOT NULL
);

CREATE TABLE `cancellation_policy` (
  `policy_id` int PRIMARY KEY,
  `cancel_days_before` int,
  `refund_percentage` int DEFAULT 0
);

CREATE TABLE `support_request` (
  `request_id` int PRIMARY KEY,
  `fk_user_id` int,
  `fk_target_user_id` int,
  `submited_at` timestamp DEFAULT (CURRENT_TIMESTAMP),
  `description` text,
  `status` varchar(255) DEFAULT 'Open',
  `response_text` text,
  `responded_at` datetime
);

CREATE TABLE `referral` (
  `referral_id` int PRIMARY KEY,
  `fk_referrer_id` int,
  `fk_referred_id` int,
  `sent_at` datetime,
  `activated` bool,
  `reward_given` bool
);

CREATE TABLE `user_relationships` (
  `main_user_id` int,
  `related_user_id` int,
  `created_at` timestamp,
  PRIMARY KEY (`main_user_id`, `related_user_id`)
);

CREATE TABLE `user_reports` (
  `report_id` int PRIMARY KEY,
  `reporter_id` int,
  `reported_user_id` int,
  `related_booking_id` int,
  `reason` text,
  `status` varchar(20) DEFAULT 'Open',
  `created_at` timestamp
);

CREATE TABLE `property_view` (
  `user_id` int PRIMARY KEY,
  `property_id` int,
  `viewed_at` datetime
);

CREATE TABLE `notifications` (
  `notification_id` int PRIMARY KEY,
  `user_id` int,
  `title` varchar(100),
  `message` text,
  `is_read` boolean
);

CREATE TABLE `loyalty_points` (
  `user_id` int PRIMARY KEY,
  `points` int,
  `last_updated` timestamp
);

CREATE TABLE `refunds` (
  `refund_id` int PRIMARY KEY,
  `payment_id` int,
  `amount` decimal(10,2),
  `refund_date` timestamp,
  `reason` text
);

ALTER TABLE `properties` ADD FOREIGN KEY (`host_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `properties` ADD FOREIGN KEY (`fk_policy_id`) REFERENCES `cancellation_policy` (`policy_id`);

ALTER TABLE `properties` ADD FOREIGN KEY (`category_id`) REFERENCES `category` (`category_id`);

ALTER TABLE `bookings` ADD FOREIGN KEY (`guest_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `bookings` ADD FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `payments` ADD FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `payments` ADD FOREIGN KEY (`booking_id`) REFERENCES `bookings` (`booking_id`);

ALTER TABLE `reviews` ADD FOREIGN KEY (`from_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `reviews` ADD FOREIGN KEY (`to_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `reviews` ADD FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `messages` ADD FOREIGN KEY (`sender_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `messages` ADD FOREIGN KEY (`receiver_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `property_amenity` ADD FOREIGN KEY (`fk_property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `property_amenity` ADD FOREIGN KEY (`fk_amenity_id`) REFERENCES `amenity` (`amenity_id`);

ALTER TABLE `photo` ADD FOREIGN KEY (`fk_property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `wishlist` ADD FOREIGN KEY (`fk_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `wishlist` ADD FOREIGN KEY (`fk_property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `discount` ADD FOREIGN KEY (`fk_property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `availability` ADD FOREIGN KEY (`fk_property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `support_request` ADD FOREIGN KEY (`fk_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `support_request` ADD FOREIGN KEY (`fk_target_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `referral` ADD FOREIGN KEY (`fk_referrer_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `referral` ADD FOREIGN KEY (`fk_referred_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `user_relationships` ADD FOREIGN KEY (`main_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `user_relationships` ADD FOREIGN KEY (`related_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `user_reports` ADD FOREIGN KEY (`reporter_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `user_reports` ADD FOREIGN KEY (`reported_user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `user_reports` ADD FOREIGN KEY (`related_booking_id`) REFERENCES `bookings` (`booking_id`);

ALTER TABLE `property_view` ADD FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `property_view` ADD FOREIGN KEY (`property_id`) REFERENCES `properties` (`property_id`);

ALTER TABLE `notifications` ADD FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `loyalty_points` ADD FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

ALTER TABLE `refunds` ADD FOREIGN KEY (`payment_id`) REFERENCES `payments` (`payment_id`);
