CREATE TABLE `question_reports` (`id` text PRIMARY KEY NOT NULL, `uid` text NOT NULL, `qid` text NOT NULL, `package` integer NOT NULL, `reason` text NOT NULL, `comment` text, `status` text NOT NULL DEFAULT 'open', `created_at` integer NOT NULL, `updated_at` integer NOT NULL, `resolution` text, `resolved_by` text);--> statement-breakpoint
CREATE UNIQUE INDEX `question_reports_one_open_per_student` ON `question_reports` (`uid`,`qid`) WHERE `status`='open';--> statement-breakpoint
CREATE INDEX `question_reports_status_date` ON `question_reports` (`status`,`created_at`);
