-- Insert default statuses if they don't exist
INSERT IGNORE INTO status (statusId, statusName) VALUES (1, 'To Do');
INSERT IGNORE INTO status (statusId, statusName) VALUES (2, 'In Progress');
INSERT IGNORE INTO status (statusId, statusName) VALUES (3, 'Completed');
