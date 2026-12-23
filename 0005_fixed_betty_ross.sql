CREATE TABLE `owner_sessions` (
	`id` integer PRIMARY KEY NOT NULL,
	`session_hash` text,
	`expires` integer DEFAULT 0 NOT NULL,
	`seen` integer DEFAULT 0 NOT NULL,
	`failed` integer DEFAULT 0 NOT NULL,
	`locked_until` integer DEFAULT 0 NOT NULL
);
