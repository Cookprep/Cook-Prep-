CREATE TABLE `payments` (
	`id` text PRIMARY KEY NOT NULL,
	`uid` text NOT NULL,
	`package` integer NOT NULL,
	`amount_cents` integer NOT NULL,
	`reference_hash` text NOT NULL,
	`confirmed_at` integer NOT NULL
);
--> statement-breakpoint
CREATE UNIQUE INDEX `payments_reference_hash_unique` ON `payments` (`reference_hash`);--> statement-breakpoint
ALTER TABLE `trials` ADD `failed_attempts` integer DEFAULT 0 NOT NULL;--> statement-breakpoint
ALTER TABLE `trials` ADD `locked_until` integer DEFAULT 0 NOT NULL;