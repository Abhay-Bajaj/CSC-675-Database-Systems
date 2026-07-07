-- =====================================================
-- inserts.sql
-- Sample data for the Digital Media Library (digitallib)
--
-- Run digitallib.sql FIRST to build the tables, then run this file.
-- Tables are filled parent-first so every foreign key points
-- at a row that already exists.
-- =====================================================

USE `digitallib`;

-- -----------------------------------------------------
-- RegisteredUsers  (the people who sign up)
-- -----------------------------------------------------
INSERT INTO `RegisteredUsers`
  (registered_user_id, username, password_hash, first_name, last_name) VALUES
  (1, 'jsmith',    'hash_a1b2c3', 'John',  'Smith'),
  (2, 'mgarcia',   'hash_d4e5f6', 'Maria', 'Garcia'),
  (3, 'achen',     'hash_g7h8i9', 'Amy',   'Chen'),
  (4, 'rpatel',    'hash_j1k2l3', 'Raj',   'Patel'),
  (5, 'kjohnson',  'hash_m4n5o6', 'Karen', 'Johnson'),
  (6, 'dlee',      'hash_p7q8r9', 'David', 'Lee'),
  (7, 'swilliams', 'hash_s1t2u3', 'Sarah', 'Williams'),
  (8, 'tbrown',    'hash_v4w5x6', 'Tom',   'Brown');



-- -----------------------------------------------------
-- AccountTypes  (the roles an account can have)
-- -----------------------------------------------------
INSERT INTO `AccountTypes`
  (account_type_id, type_description, permission_description) VALUES
  (1, 'Administrator',   'Full access to manage users, media, and system settings.'),
  (2, 'Content Creator', 'Can create channels and upload media volumes.'),
  (3, 'Standard Viewer', 'Can view, check out, rank, and review media.');

-- -----------------------------------------------------
-- UserAccounts  (links a registered user to a role)
-- -----------------------------------------------------
INSERT INTO `UserAccounts`
  (user_account_id, record_timestamp,
   FK_USERACCOUNT_REGISTERED_USER_ID, FK_USERACCOUNTS_ACCOUNT_TYPE_ID) VALUES
  (1, '2025-01-10 09:00:00', 1, 1),  -- John  = Administrator
  (2, '2025-01-12 10:30:00', 2, 2),  -- Maria = Content Creator
  (3, '2025-01-15 14:15:00', 3, 2),  -- Amy   = Content Creator
  (4, '2025-02-01 08:45:00', 4, 3),  -- Raj   = Viewer
  (5, '2025-02-03 16:20:00', 5, 3),  -- Karen = Viewer
  (6, '2025-02-10 11:05:00', 6, 3),  -- David = Viewer
  (7, '2025-02-15 13:40:00', 7, 2),  -- Sarah = Content Creator
  (8, '2025-03-01 19:25:00', 8, 3);  -- Tom   = Viewer

-- -----------------------------------------------------
-- MediaType  (kinds of media in the library)
-- -----------------------------------------------------
INSERT INTO `MediaType`
  (media_type_id, media_type_name, media_type_description) VALUES
  (1, 'Video',   'Streaming video content such as films and shows.'),
  (2, 'Audio',   'Audio recordings including songs and audiobooks.'),
  (3, 'eBook',   'Digital books in readable text format.'),
  (4, 'Podcast', 'Episodic audio programs.'),
  (5, 'Image',   'Digital images and photo collections.');

-- -----------------------------------------------------
-- MediaVolumeSystemClasses  (classification tree)
-- class_id is NOT auto-increment, so we set it ourselves.
-- parent_class_id shows the parent/child relationship.
-- -----------------------------------------------------
INSERT INTO `MediaVolumeSystemClasses`
  (class_id, parent_class_id, class_number, class_name, record_timestamp) VALUES
  (1, NULL, 0,   'General Works',          '2025-01-05 09:00:00'),
  (2, NULL, 100, 'Arts and Entertainment', '2025-01-05 09:05:00'),
  (3, 2,    110, 'Film and Video',         '2025-01-05 09:10:00'),  -- child of 2
  (4, 2,    120, 'Music',                  '2025-01-05 09:15:00'),  -- child of 2
  (5, NULL, 500, 'Science',                '2025-01-05 09:20:00'),
  (6, 5,    510, 'Technology',             '2025-01-05 09:25:00');  -- child of 5

-- -----------------------------------------------------
-- MediaVolumeSystemDecimals  (specific topics under a class)
-- decimal_value is UNIQUE, so every value here is different.
-- -----------------------------------------------------
INSERT INTO `MediaVolumeSystemDecimals`
  (decimal_id, decimal_value, topic, subject_description, record_timestamp,
   FK_MEDIAVOLUMESYSTEMDECIMALS_CLASS_ID) VALUES
  (1, 1,   'General Reference',    'Encyclopedias and general collections.',  '2025-01-06 09:00:00', 1),
  (2, 111, 'Documentary Film',     'Non-fiction film works.',                 '2025-01-06 09:05:00', 3),
  (3, 121, 'Classical Music',      'Orchestral and instrumental recordings.', '2025-01-06 09:10:00', 4),
  (4, 511, 'Computer Programming', 'Coding and software development.',        '2025-01-06 09:15:00', 6),
  (5, 512, 'Data Science',         'Data analysis and machine learning.',     '2025-01-06 09:20:00', 6),
  (6, 101, 'Pop Culture',          'Mainstream entertainment topics.',        '2025-01-06 09:25:00', 2);

-- -----------------------------------------------------
-- ContentProviderChannels  (channels owned by creator accounts)
-- -----------------------------------------------------
INSERT INTO `ContentProviderChannels`
  (channel_id, channel_name, channel_description, creation_date, record_timestamp,
   FK_CONTENTPROVIDERCHANNEL_USER_ACCOUNT_ID) VALUES
  (1, 'Garcia Films',        'Independent documentary films.',      '2025-01-20', '2025-01-20 12:00:00', 2),
  (2, 'Chen Music Studio',   'Original music and classical pieces.','2025-01-22', '2025-01-22 13:30:00', 3),
  (3, 'Williams Tech Talks', 'Programming tutorials and tech news.','2025-02-18', '2025-02-18 10:00:00', 7),
  (4, 'Garcia Shorts',       'Short films and video clips.',        '2025-03-05', '2025-03-05 15:45:00', 2);

-- -----------------------------------------------------
-- MediaVolumes  (the actual media items)
-- Each one ties to an uploader account, a media type,
-- a decimal topic, and the channel it belongs to.
-- -----------------------------------------------------
INSERT INTO `MediaVolumes`
  (media_volume_id, media_title, media_description, file_location, upload_date, record_timestamp,
   FK_MEDIAVOLUMES_USER_ACCOUNT_ID, FK_MEDIAVOLUMES_MEDIA_TYPE_ID,
   FK_MEDIAVOUMES_DECIMAL_ID, FK_MEDIAVOLUMES_CHANNEL_ID) VALUES
  (1,  'City Lights Documentary', 'Urban life captured at night.',        '/media/video/citylights.mp4',  '2025-02-01', '2025-02-01 09:00:00', 2, 1, 2, 1),
  (2,  'Coastline Stories',       'Documentary on coastal towns.',        '/media/video/coastline.mp4',   '2025-02-05', '2025-02-05 10:00:00', 2, 1, 2, 1),
  (3,  'Evening Symphony',        'A full orchestral performance.',       '/media/audio/symphony.mp3',    '2025-02-08', '2025-02-08 11:00:00', 3, 2, 3, 2),
  (4,  'Piano Sketches',          'Solo piano recordings.',               '/media/audio/piano.mp3',       '2025-02-10', '2025-02-10 12:00:00', 3, 2, 3, 2),
  (5,  'Intro to Python',         'Beginner programming eBook.',          '/media/ebook/python.pdf',      '2025-02-20', '2025-02-20 09:30:00', 7, 3, 4, 3),
  (6,  'Data Science Weekly',     'Podcast on data trends.',              '/media/podcast/ds_weekly.mp3', '2025-02-22', '2025-02-22 14:00:00', 7, 4, 5, 3),
  (7,  'Build Your First App',    'Step-by-step coding video.',           '/media/video/firstapp.mp4',    '2025-02-25', '2025-02-25 15:00:00', 7, 1, 4, 3),
  (8,  'Sunset Reel',             'Short film about sunsets.',            '/media/video/sunset.mp4',      '2025-03-06', '2025-03-06 16:00:00', 2, 1, 2, 4),
  (9,  'Street Photography Set',  'Collection of street photos.',         '/media/image/street.zip',      '2025-03-08', '2025-03-08 17:00:00', 2, 5, 6, 4),
  (10, 'Music History eBook',     'A short read on music history.',       '/media/ebook/music.pdf',       '2025-03-10', '2025-03-10 09:15:00', 3, 3, 1, 2);

-- -----------------------------------------------------
-- AccountSubscriptions  (viewers subscribing to channels)
-- -----------------------------------------------------
INSERT INTO `AccountSubscriptions`
  (account_subscription_id, subscription_start_date, subscription_status,
   FK_ACCOUNTSUBSCRIPTIONS_USER_ACCOUNT_ID, FK_ACCOUNTSUBSCRIPTIONS_CHANNEL_ID) VALUES
  (1, '2025-02-02', 'Active',    4, 1),
  (2, '2025-02-04', 'Active',    4, 2),
  (3, '2025-02-06', 'Cancelled', 5, 1),
  (4, '2025-02-12', 'Active',    6, 3),
  (5, '2025-03-02', 'Active',    8, 2),
  (6, '2025-03-04', 'Active',    5, 3);

-- -----------------------------------------------------
-- MediaVolumeRankings  (a quick 1-char rank a user gives media)
-- -----------------------------------------------------
INSERT INTO `MediaVolumeRankings`
  (ranking_id, ranking_value, record_timestamp,
   MEDIAVOLUMESYSTEMRANKING_USER_ACCOUNT_ID, MEDIAVOLUMESYSTEMRANKINGS_MEDIA_VOLUME_ID) VALUES
  (1, '5', '2025-02-10 18:00:00', 4, 1),
  (2, '4', '2025-02-11 19:00:00', 5, 1),
  (3, '5', '2025-02-12 20:00:00', 6, 3),
  (4, '3', '2025-02-25 21:00:00', 8, 5),
  (5, '4', '2025-02-26 08:00:00', 4, 3),
  (6, '5', '2025-02-27 09:00:00', 5, 6),
  (7, '4', '2025-02-28 10:00:00', 6, 5),
  (8, '5', '2025-03-01 11:00:00', 1, 7);

-- -----------------------------------------------------
-- MediaVolumeCheckouts  (a user checks out a media item)
-- late_fee can be NULL when there is no fee.
-- -----------------------------------------------------
INSERT INTO `MediaVolumeCheckouts`
  (checkout_id, checkout_timestamp, due_date, late_fee, checkout_status,
   MEDIAVOLUMECHECKOUTS_USER_ACCOUNT_ID, MEDIAVOLUMECHECKOUTS_MEDIA_VOLUME_ID) VALUES
  (1, '2025-03-01 10:00:00', '2025-03-08', NULL, 'Returned',      4, 1),
  (2, '2025-03-02 11:00:00', '2025-03-09', 2,    'Returned Late', 5, 3),
  (3, '2025-03-03 12:00:00', '2025-03-10', NULL, 'Active',        6, 5),
  (4, '2025-03-04 13:00:00', '2025-03-11', NULL, 'Active',        8, 6),
  (5, '2025-03-05 14:00:00', '2025-03-12', 5,    'Returned Late', 4, 7),
  (6, '2025-03-06 15:00:00', '2025-03-13', NULL, 'Returned',      5, 2);

-- -----------------------------------------------------
-- UserAccountMessages  (system messages to an account)
-- Primary key is (message_num, user_account_id), so message_num
-- restarts at 1 for each user.
-- -----------------------------------------------------
INSERT INTO `UserAccountMessages`
  (message_num, message_text, message_type, read_status, record_timestamp,
   FK_USERACCOUNTMESSAGES_USER_ACCOUNT_ID) VALUES
  (1, 'Welcome to the Digital Media Library!', 'Welcome',  1, '2025-02-01 09:00:00', 4),
  (2, 'Your item is due soon.',                'Reminder', 0, '2025-03-06 09:00:00', 4),
  (1, 'Welcome to the Digital Media Library!', 'Welcome',  1, '2025-02-03 16:30:00', 5),
  (1, 'Welcome to the Digital Media Library!', 'Welcome',  0, '2025-02-10 11:10:00', 6),
  (1, 'Your subscription is now active.',      'Account',  1, '2025-03-01 19:30:00', 8),
  (2, 'A new item was added to a channel you follow.', 'Update', 0, '2025-03-08 10:00:00', 5);

-- -----------------------------------------------------
-- UserAccountPayments  (saved payment methods)
-- -----------------------------------------------------
INSERT INTO `UserAccountPayments`
  (payment_id, card_type, encrypted_card_number, expiration_month, expiration_year,
   is_default, record_timestamp, FK_USERACCOUNTPAYMENTS_USER_ACCOUNT_ID) VALUES
  (1, 'Visa',       'enc_4111xxxxxxxx1111', 8,  2027, 1, '2025-02-01 09:10:00', 4),
  (2, 'Mastercard', 'enc_5500xxxxxxxx0004', 11, 2026, 1, '2025-02-03 16:40:00', 5),
  (3, 'Visa',       'enc_4012xxxxxxxx0026', 5,  2028, 1, '2025-02-10 11:20:00', 6),
  (4, 'Amex',       'enc_3400xxxxxxx1000',  2,  2027, 1, '2025-03-01 19:40:00', 8),
  (5, 'Visa',       'enc_4111xxxxxxxx2222', 9,  2029, 1, '2025-01-12 10:40:00', 2),
  (6, 'Mastercard', 'enc_5200xxxxxxxx0007', 12, 2026, 1, '2025-01-15 14:30:00', 3);

-- -----------------------------------------------------
-- AccountPaymentTransactions  (charges made on a payment method)
-- FK points to UserAccountPayments.payment_id.
-- transaction_num restarts per payment method.
-- -----------------------------------------------------
INSERT INTO `AccountPaymentTransactions`
  (payment_id, transaction_num, confirmation_number, payment_datetime, payment_amount,
   FK_ACCOUNTPAYMENTTRANSACTIONS_PAYMENT_ID) VALUES
  (1, 1, 'CONF-1001', '2025-03-01 10:05:00', 10, 1),
  (2, 1, 'CONF-1002', '2025-03-02 11:05:00', 15, 2),
  (3, 1, 'CONF-1003', '2025-03-03 12:05:00', 10, 3),
  (4, 1, 'CONF-1004', '2025-03-04 13:05:00', 20, 4),
  (5, 1, 'CONF-1005', '2025-01-12 10:45:00', 15, 5),
  (5, 2, 'CONF-1006', '2025-02-12 10:45:00', 15, 5);

-- -----------------------------------------------------
-- UserSessions  (login sessions)
-- Primary key is (session_num, user_account_id).
-- logout_timestamp can be NULL if still logged in.
-- -----------------------------------------------------
INSERT INTO `UserSessions`
  (session_num, session_key, login_timestamp, logout_timestamp, expiration_timestamp,
   FK_USERSESSIONS_USER_ACCOUNT_ID) VALUES
  (1, 'sess_admin_001', '2025-03-01 09:00:00', '2025-03-01 10:30:00', '2025-03-01 17:00:00', 1),
  (1, 'sess_raj_001',   '2025-03-01 10:00:00', '2025-03-01 10:45:00', '2025-03-01 18:00:00', 4),
  (2, 'sess_raj_002',   '2025-03-05 14:00:00', NULL,                  '2025-03-05 22:00:00', 4),
  (1, 'sess_karen_001', '2025-03-02 11:00:00', '2025-03-02 12:00:00', '2025-03-02 19:00:00', 5),
  (1, 'sess_sarah_001', '2025-02-20 09:30:00', '2025-02-20 11:00:00', '2025-02-20 17:30:00', 7),
  (1, 'sess_david_001', '2025-03-03 12:00:00', NULL,                  '2025-03-03 20:00:00', 6);

-- -----------------------------------------------------
-- MediaVolumeReviews  (full written reviews)
-- NOTE: this table has a UNIQUE index on BOTH foreign keys,
-- so each user can appear only once AND each media item only once.
-- That is why every row below uses a different user and a different media.
-- -----------------------------------------------------
INSERT INTO `MediaVolumeReviews`
  (review_id, rating_number, review_text, review_timestamp,
   FK_MEDIAVOLUMEREVIEWS_USER_ACCOUNT_ID, FK_MEDIAVOLUMEREVIEWS_MEDIA_VOLUME_ID) VALUES
  (1, 5, 'Beautifully shot and very moving.',          '2025-03-09 18:00:00', 4, 1),
  (2, 4, 'Great storytelling about the coast.',        '2025-03-09 19:00:00', 5, 2),
  (3, 5, 'The symphony recording is stunning.',        '2025-03-10 20:00:00', 6, 3),
  (4, 3, 'Good piano work but a little short.',        '2025-03-10 21:00:00', 1, 4),
  (5, 4, 'Clear and helpful for beginners.',           '2025-03-11 08:00:00', 8, 5),
  (6, 5, 'My favorite data science podcast so far.',   '2025-03-11 09:00:00', 3, 6);

-- -----------------------------------------------------
-- MediaAccessEvents  (a log of who opened/streamed what)
-- -----------------------------------------------------
INSERT INTO `MediaAccessEvents`
  (access_event_id, access_type, access_timestamp, access_status,
   FK_MEDIAACCESSEVENTS_USER_ACCOUNT_ID, FK_MEDIAACCESSEVENTS_MEDIA_VOLUME_ID) VALUES
  (1, 'Stream',   '2025-03-01 10:10:00', 'Success', 4, 1),
  (2, 'Stream',   '2025-03-02 11:10:00', 'Success', 5, 3),
  (3, 'Download', '2025-03-03 12:10:00', 'Success', 6, 5),
  (4, 'Stream',   '2025-03-04 13:10:00', 'Success', 8, 6),
  (5, 'Stream',   '2025-03-05 14:10:00', 'Failed',  4, 7),
  (6, 'Download', '2025-03-06 15:10:00', 'Success', 5, 2),
  (7, 'Stream',   '2025-03-07 16:10:00', 'Success', 1, 8),
  (8, 'Stream',   '2025-03-08 17:10:00', 'Success', 6, 3);

-- -----------------------------------------------------
-- MediaCheckoutNotifications  (notices tied to a checkout)
-- Primary key is (notification_num, checkout_id).
-- -----------------------------------------------------
INSERT INTO `MediaCheckoutNotifications`
  (notification_num, notification_date, notification_message, notification_status, record_timestamp,
   FK_MEDIACHECKOUTNOTIFICATIONS_CHECKOUT_ID) VALUES
  (1, '2025-03-07', 'Your item is due tomorrow.',      'Sent', '2025-03-07 09:00:00', 1),
  (1, '2025-03-09', 'Your item is now overdue.',       'Sent', '2025-03-09 09:00:00', 2),
  (2, '2025-03-10', 'A late fee has been applied.',     'Sent', '2025-03-10 09:00:00', 2),
  (1, '2025-03-09', 'Reminder: item due soon.',        'Sent', '2025-03-09 10:00:00', 3),
  (1, '2025-03-11', 'Your item is now overdue.',       'Sent', '2025-03-11 09:00:00', 5),
  (1, '2025-03-10', 'Reminder: item due soon.',        'Sent', '2025-03-10 11:00:00', 4);
