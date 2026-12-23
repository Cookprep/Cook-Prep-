CREATE TABLE `lab_access` (
	`uid` text PRIMARY KEY NOT NULL,
	`enabled` integer DEFAULT 1 NOT NULL
);
--> statement-breakpoint
CREATE TABLE `lab_runs` (
	`id` text PRIMARY KEY NOT NULL,
	`uid` text NOT NULL,
	`kind` text NOT NULL,
	`form` text NOT NULL,
	`payload` text NOT NULL,
	`version` integer DEFAULT 0 NOT NULL,
	`deadline` integer NOT NULL,
	`ended` integer DEFAULT 0 NOT NULL
);
--> statement-breakpoint
CREATE TABLE `lab_sessions` (
	`session` text PRIMARY KEY NOT NULL,
	`seen` integer NOT NULL
);
