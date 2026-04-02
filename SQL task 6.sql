CREATE TABLE events (
    id INT AUTO_INCREMENT PRIMARY KEY,
    event_name VARCHAR(100) NOT NULL,
    event_date DATETIME NOT NULL
);

INSERT INTO events (event_name, event_date) VALUES 
('Tech Summit 2026', '2026-05-15 09:00:00'),
('Product Launch', '2026-11-20 14:30:00'),
('New Year Gala', '2027-01-01 20:00:00'),
('Retrospective Meet', '2025-12-10 10:15:00');

SELECT NOW() AS current_system_time;

SELECT 
    event_name, 
    DATE_FORMAT(event_date, '%W, %M %D, %Y') AS formatted_date
FROM events;
-- Example output: "Friday, May 15th, 2026"

SELECT 
    CONCAT(event_name, ' is scheduled for ', event_date) AS event_announcement
FROM events;