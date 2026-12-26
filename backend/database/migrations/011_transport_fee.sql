-- 011_transport_fee.sql
-- Track transport-fee payment per student assignment, so the Transport → Fees
-- tab can show amount paid vs. the route's term fee and the outstanding balance.
--
-- Idempotent: the column is added only if it isn't already present, so this file
-- is safe to run repeatedly and in any order relative to the other migrations
-- (no "duplicate column" error on a database that already has it).
SET @c := (SELECT COUNT(*) FROM information_schema.COLUMNS
           WHERE TABLE_SCHEMA = DATABASE()
             AND TABLE_NAME   = 'student_transport'
             AND COLUMN_NAME  = 'fee_paid');
SET @s := IF(@c = 0,
  'ALTER TABLE `student_transport` ADD COLUMN `fee_paid` DECIMAL(10,2) NOT NULL DEFAULT 0 AFTER `pickup_point`',
  'DO 0');
PREPARE st FROM @s;
EXECUTE st;
DEALLOCATE PREPARE st;
