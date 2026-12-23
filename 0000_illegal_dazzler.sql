CREATE TABLE `trials` (
	`id` text PRIMARY KEY NOT NULL,
	`verifier` text NOT NULL,
	`expires` integer NOT NULL,
	`revoked` integer DEFAULT 0 NOT NULL,
	`session` text,
	`until` integer,
	`progress` text NOT NULL,
	`version` integer DEFAULT 0 NOT NULL
);
