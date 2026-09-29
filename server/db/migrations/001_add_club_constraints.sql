-- Existing database migration for the club schema changes.
-- Run this once against an existing HABL MySQL database.

ALTER TABLE users
  MODIFY COLUMN provider ENUM('LOCAL', 'KAKAO') NOT NULL DEFAULT 'LOCAL';

ALTER TABLE clubs
  ADD COLUMN latitude DECIMAL(10, 8) NULL,
  ADD COLUMN longitude DECIMAL(11, 8) NULL;

ALTER TABLE club_leaders
  ADD CONSTRAINT uq_club_leaders_user_id UNIQUE (user_id);