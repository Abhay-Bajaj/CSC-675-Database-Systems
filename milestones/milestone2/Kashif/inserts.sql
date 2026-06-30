-- ============================================
-- Kashif's Sample Inserts
-- Digital Media Library System
-- ============================================

-- 1. RegisteredUser
INSERT INTO RegisteredUser (username, password_hash, first_name, last_name) VALUES
('jsmith92',   '$2b$12$KIXxQ1v1z1z1z1z1z1z1zu', 'John',  'Smith'),
('mjohnson',   '$2b$12$ABCxQ1v1z1z1z1z1z1z1zu', 'Mary',  'Johnson'),
('kpatel88',   '$2b$12$XYZxQ1v1z1z1z1z1z1z1zu', 'Kiran', 'Patel'),
('lwilliams',  '$2b$12$LMNxQ1v1z1z1z1z1z1z1zu', 'Laura', 'Williams'),
('dchen99',    '$2b$12$DEFxQ1v1z1z1z1z1z1z1zu', 'David', 'Chen');

-- 2. MediaType
INSERT INTO MediaType (media_type_name, media_type_description) VALUES
('eBook',      'Digital book in electronic format such as PDF or EPUB'),
('Audiobook',  'Narrated audio recording of a book or written work'),
('Video',      'Recorded video content including films and documentaries'),
('Podcast',    'Digital audio series available for streaming or download'),
('Music',      'Digital audio recordings of musical compositions');

-- 3. MediaVolumeSystemDecimals
INSERT INTO MediaVolumeSystemDecimals (class_id, decimal_value, topic, subject_description, record_timestamp) VALUES
(1, 000.000, 'General Works',       'Encyclopedias, bibliographies, and general reference works', NOW()),
(2, 100.000, 'Philosophy',          'Philosophy, psychology, and ethics',                         NOW()),
(3, 500.000, 'Natural Sciences',    'Mathematics, astronomy, physics, chemistry, and biology',    NOW()),
(4, 700.000, 'Arts and Recreation', 'Fine arts, music, sports, and recreational activities',      NOW()),
(5, 800.000, 'Literature',          'Fiction, poetry, drama, and literary criticism',              NOW());

-- 4. MediaVolumes
INSERT INTO MediaVolumes (user_account_id, media_type_id, decimal_id, media_title, media_description, file_location, upload_date, record_timestamp) VALUES
(1, 1, 1, 'Introduction to General Knowledge', 'A broad overview of general reference topics',      '/media/ebooks/intro_general.pdf',       '2025-01-10', NOW()),
(2, 2, 2, 'Philosophy of Mind Audiobook',       'An audiobook exploring consciousness and identity', '/media/audiobooks/phil_mind.mp3',       '2025-02-14', NOW()),
(3, 3, 3, 'Fundamentals of Physics',            'A video lecture series on core physics concepts',  '/media/videos/physics_fundamentals.mp4','2025-03-05', NOW()),
(4, 5, 4, 'Classical Music Collection',         'A curated collection of classical compositions',   '/media/music/classical_collection.zip', '2025-04-20', NOW()),
(5, 4, 5, 'Great Literature Podcast Series',    'A podcast series discussing classic literary works','/media/podcasts/lit_series.mp3',        '2025-05-15', NOW());

-- 5. MediaVolumeCheckOutNotifications
INSERT INTO MediaVolumeCheckOutNotifications (checkout_id, notification_date, notification_message, notification_status, record_timestamp) VALUES
(1, '2025-06-01', 'Your checkout is due in 3 days. Please return or renew.', 'Pending', NOW()),
(1, '2025-06-03', 'Your checkout is due today. Please return immediately.',   'Sent',    NOW()),
(2, '2025-06-10', 'Your checkout is due in 3 days. Please return or renew.', 'Pending', NOW()),
(3, '2025-07-01', 'Your item is overdue. A late fee has been applied.',       'Sent',    NOW()),
(4, '2025-07-05', 'Your checkout has been returned. Thank you.',              'Sent',    NOW());