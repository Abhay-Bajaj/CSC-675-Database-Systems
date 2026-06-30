-- =====================================================
-- inserts.sql
-- Sample data for the Digital Media Library (digitallib)
-- =====================================================
USE `digitallib`;
-- 1. RegisteredUsers
INSERT INTO `RegisteredUsers` (registered_user_id, username, password_hash, first_name, last_name) VALUES
(1, 'jsmith',    '$2b$12$KIXxQ1v1z1z1z1z1z1z1zu', 'John',  'Smith'),
(2, 'mgarcia',   '$2b$12$ABCxQ1v1z1z1z1z1z1z1zu', 'Maria', 'Garcia'),
(3, 'achen',     '$2b$12$XYZxQ1v1z1z1z1z1z1z1zu', 'Amy',   'Chen'),
(4, 'rpatel',    '$2b$12$LMNxQ1v1z1z1z1z1z1z1zu', 'Raj',   'Patel'),
(5, 'kjohnson',  '$2b$12$DEFxQ1v1z1z1z1z1z1z1zu', 'Karen', 'Johnson');
-- 2. AccountTypes
INSERT INTO `AccountTypes` (account_type_id, type_description, permission_description) VALUES
(1, 'Administrator',   'Full access to manage users, media, and system settings.'),
(2, 'Content Creator', 'Can create channels and upload media volumes.'),
(3, 'Standard Viewer', 'Can view, check out, rank, and review media.');
-- 3. UserAccounts
INSERT INTO `UserAccounts` (user_account_id, record_timestamp, FK_USERACCOUNT_REGISTERED_USER_ID, FK_USERACCOUNTS_ACCOUNT_TYPE_ID) VALUES
(1, '2025-01-10 09:00:00', 1, 1),
(2, '2025-01-12 10:30:00', 2, 2),
(3, '2025-01-15 14:15:00', 3, 2),
(4, '2025-02-01 08:45:00', 4, 3),
(5, '2025-02-03 16:20:00', 5, 3);
-- 4. MediaType
INSERT INTO `MediaType` (media_type_id, media_type_name, media_type_description) VALUES
(1, 'eBook',      'Digital book in electronic format such as PDF or EPUB'),
(2, 'Audiobook',  'Narrated audio recording of a book or written work'),
(3, 'Video',      'Recorded video content including films and documentaries'),
(4, 'Podcast',    'Digital audio series available for streaming or download'),
(5, 'Music',      'Digital audio recordings of musical compositions');
-- 5. MediaVolumeSystemClasses
INSERT INTO `MediaVolumeSystemClasses` (class_id, parent_class_id, class_number, class_name, record_timestamp) VALUES
(1, NULL, 0,   'General Works',          '2025-01-05 09:00:00'),
(2, NULL, 100, 'Philosophy',             '2025-01-05 09:05:00'),
(3, NULL, 500, 'Natural Sciences',       '2025-01-05 09:10:00'),
(4, NULL, 700, 'Arts and Recreation',    '2025-01-05 09:15:00'),
(5, NULL, 800, 'Literature',             '2025-01-05 09:20:00');
-- 6. MediaVolumeSystemDecimals
INSERT INTO `MediaVolumeSystemDecimals` (decimal_id, decimal_value, topic, subject_description, record_timestamp, FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID) VALUES
(1, 000.000, 'General Works',       'Encyclopedias, bibliographies, and general reference works', '2025-01-06 09:00:00', 1),
(2, 100.000, 'Philosophy',          'Philosophy, psychology, and ethics',                         '2025-01-06 09:05:00', 2),
(3, 500.000, 'Natural Sciences',    'Mathematics, astronomy, physics, chemistry, and biology',    '2025-01-06 09:10:00', 3),
(4, 700.000, 'Arts and Recreation', 'Fine arts, music, sports, and recreational activities',      '2025-01-06 09:15:00', 4),
(5, 800.000, 'Literature',          'Fiction, poetry, drama, and literary criticism',             '2025-01-06 09:20:00', 5);
-- 7. ContentProviderChannels
INSERT INTO `ContentProviderChannels` (channel_id, channel_name, channel_description, creation_date, record_timestamp, FK_CONTENTPROVIDERCHANNEL_USER_ACCOUNT_ID) VALUES
(1, 'Garcia Films',      'Independent documentary films.',      '2025-01-20', '2025-01-20 12:00:00', 2),
(2, 'Chen Music Studio', 'Original music and classical pieces.','2025-01-22', '2025-01-22 13:30:00', 3);
-- 8. MediaVolumes
INSERT INTO `MediaVolumes` (media_volume_id, media_title, media_description, file_location, upload_date, record_timestamp, FK_MEDIAVOLUMES_USER_ACCOUNT_ID, FK_MEDIAVOLUMES_MEDIA_TYPE_ID, FK_MEDIAVOUMES_DECIMAL_ID, FK_MEDIAVOLUMES_CHANNEL_ID) VALUES
(1, 'Introduction to General Knowledge', 'A broad overview of general reference topics',      '/media/ebooks/intro_general.pdf',       '2025-01-10', '2025-01-10 10:00:00', 2, 1, 1, 1),
(2, 'Philosophy of Mind Audiobook',      'An audiobook exploring consciousness and identity', '/media/audiobooks/phil_mind.mp3',       '2025-02-14', '2025-02-14 11:00:00', 2, 2, 2, 1),
(3, 'Fundamentals of Physics',           'A video lecture series on core physics concepts',   '/media/videos/physics_fundamentals.mp4','2025-03-05', '2025-03-05 12:00:00', 3, 3, 3, 2),
(4, 'Classical Music Collection',        'A curated collection of classical compositions',    '/media/music/classical_collection.zip', '2025-04-20', '2025-04-20 13:00:00', 3, 5, 4, 2),
(5, 'Great Literature Podcast Series',   'A podcast series discussing classic literary works','/media/podcasts/lit_series.mp3',        '2025-05-15', '2025-05-15 14:00:00', 3, 4, 5, 2);
-- 9. AccountSubscriptions
INSERT INTO `AccountSubscriptions` (account_subscription_id, subscription_start_date, subscription_status, FK_ACCOUNTSUBSCRIPTIONS_USER_ACCOUNT_ID, FK_ACCOUNTSUBSCRIPTIONS_CHANNEL_ID) VALUES
(1, '2025-02-02', 'Active',    4, 1),
(2, '2025-02-04', 'Active',    4, 2);
-- 10. MediaVolumeRankings
INSERT INTO `MediaVolumeRankings` (ranking_id, ranking_value, record_timestamp, MEDIAVOLUMESYSTEMRANKING_USER_ACCOUNT_ID, MEDIAVOLUMESYSTEMRANKINGS_MEDIA_VOLUME_ID) VALUES
(1, '5', '2025-02-10 18:00:00', 4, 1),
(2, '4', '2025-02-11 19:00:00', 5, 1);
-- 11. MediaVolumeCheckouts
INSERT INTO `MediaVolumeCheckouts` (checkout_id, checkout_timestamp, due_date, late_fee, checkout_status, MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID, MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID) VALUES
(1, '2025-03-01 10:00:00', '2025-03-08', NULL, 'Returned',      4, 1),
(2, '2025-03-02 11:00:00', '2025-03-09', 2,    'Returned Late', 5, 3);
-- 12. UserAccountMessages
INSERT INTO `UserAccountMessages` (message_num, message_text, message_type, read_status, record_timestamp, FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID) VALUES
(1, 'Welcome to the Digital Media Library!', 'Welcome',  1, '2025-02-01 09:00:00', 4),
(2, 'Your item is due soon.',                'Reminder', 0, '2025-03-06 09:00:00', 4);
-- 13. UserAccountPayments
INSERT INTO `UserAccountPayments` (payment_id, card_type, encrypted_card_number, expiration_month, expiration_year, is_default, record_timestamp, FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID) VALUES
(1, 'Visa',       'enc_4111xxxxxxxx1111', 8,  2027, 1, '2025-02-01 09:10:00', 4),
(2, 'Mastercard', 'enc_5500xxxxxxxx0004', 11, 2026, 1, '2025-02-03 16:40:00', 5);
-- 14. AccountPaymentTransactions
INSERT INTO `AccountPaymentTransactions` (payment_id, transaction_num, confirmation_number, payment_datetime, payment_amount) VALUES
(1, 1, 'CONF-1001', '2025-03-01 10:05:00', 10),
(2, 1, 'CONF-1002', '2025-03-02 11:05:00', 15);
-- 15. UserSessions
INSERT INTO `UserSessions` (session_num, session_key, login_timestamp, logout_timestamp, expiration_timestamp, FK_USERSESSIONS_USER_ACCOUNT_ID) VALUES
(1, 'sess_admin_001', '2025-03-01 09:00:00', '2025-03-01 10:30:00', '2025-03-01 17:00:00', 1),
(1, 'sess_raj_001',   '2025-03-01 10:00:00', '2025-03-01 10:45:00', '2025-03-01 18:00:00', 4);
-- 16. MediaVolumeReviews
INSERT INTO `MediaVolumeReviews` (review_id, rating_number, review_text, review_timestamp, FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID, FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID) VALUES
(1, 5, 'Beautifully shot and very moving.',          '2025-03-09 18:00:00', 4, 1),
(2, 4, 'Great storytelling about the coast.',        '2025-03-09 19:00:00', 5, 2);
-- 17. MediaAccessEvents
INSERT INTO `MediaAccessEvents` (access_event_id, access_type, access_timestamp, access_status, FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID, FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID) VALUES
(1, 'Stream',   '2025-03-01 10:10:00', 'Success', 4, 1),
(2, 'Stream',   '2025-03-02 11:10:00', 'Success', 5, 3);
-- 18. MediaCheckoutNotifications
INSERT INTO `MediaCheckoutNotifications` (notification_num, notification_date, notification_message, notification_status, record_timestamp, FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID) VALUES
(1, '2025-03-07', 'Your item is due tomorrow.',      'Sent', '2025-03-07 09:00:00', 1),
(2, '2025-03-09', 'Your item is now overdue.',       'Sent', '2025-03-09 09:00:00', 2);