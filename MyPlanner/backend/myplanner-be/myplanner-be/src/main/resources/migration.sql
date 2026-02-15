-- Add reminderSent column to track if notification was already sent
ALTER TABLE task ADD COLUMN reminderSent BOOLEAN DEFAULT FALSE;
