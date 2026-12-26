-- 026_lesson_notes.sql — lesson / study notes authored by teachers (or admins)
--   for a class (optionally a specific subject), read & downloaded by the
--   students of that class through the portal (GET /my/notes).
--
--   A note has a title, a plain-text body and/or an optional attachment link
--   (file_url — e.g. a Drive/Dropbox URL). Only published notes are shown to
--   students. Teachers manage notes for the classes they teach; admins manage
--   all. Soft-deleted via deleted_at.
--
-- CREATE TABLE IF NOT EXISTS works on MySQL and MariaDB; safe to run repeatedly.

CREATE TABLE IF NOT EXISTS `lesson_notes` (
  `id`           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  `school_id`    INT UNSIGNED NOT NULL,
  `class_id`     INT UNSIGNED NOT NULL,
  `subject_id`   INT UNSIGNED NULL,
  `teacher_id`   INT UNSIGNED NULL,
  `title`        VARCHAR(200) NOT NULL,
  `body`         MEDIUMTEXT NULL,
  `file_url`     VARCHAR(500) NULL,
  `is_published` TINYINT(1) NOT NULL DEFAULT 1,
  `created_at`   DATETIME DEFAULT CURRENT_TIMESTAMP,
  `updated_at`   DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `deleted_at`   DATETIME NULL,
  KEY `idx_ln_school`  (`school_id`),
  KEY `idx_ln_class`   (`class_id`),
  KEY `idx_ln_subject` (`subject_id`),
  FOREIGN KEY (`class_id`)   REFERENCES `classes`(`id`)  ON DELETE CASCADE,
  FOREIGN KEY (`subject_id`) REFERENCES `subjects`(`id`) ON DELETE SET NULL,
  FOREIGN KEY (`teacher_id`) REFERENCES `users`(`id`)    ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
