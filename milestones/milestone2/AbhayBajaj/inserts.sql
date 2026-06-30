USE mydb;

-- Parent/sample records needed for foreign keys

INSERT INTO RegisteredUser
(registered_user_id, username, password_hash, first_name, last_name)
VALUES
(1, 'abhaybajaj', 'hashed_password_001', 'Abhay', 'Bajaj');

INSERT INTO AccountTypes
(account_type_id, type_description, permission_description)
VALUES
(1, 'Premium Student Account', 'Can checkout, review, and access digital media');

INSERT INTO UserAccounts
(user_account_id, record_timestamp, registered_user_id, account_type_id)
VALUES
(1, '2026-06-29 10:00:00', 1, 1);

INSERT INTO MediaType
(media_type_id, media_type_name, media_type_description)
VALUES
(1, 'E-Book', 'Digital textbook or online reading material');

INSERT INTO MediaVolumeSystemClasses
(class_id, parent_class_id, class_number, class_name, record_timestamp)
VALUES
(1, NULL, 500, 'Computer Science', '2026-06-29 10:05:00'),
(2, 1, 510, 'Database Systems', '2026-06-29 10:06:00');

INSERT INTO MediaVolumeSystemDecimals
(decimal_id, decimal_value, topic, subject_description, record_timestamp, class_id)
VALUES
(1, 510.75, 'Relational Databases', 'Database design, SQL, and normalization', '2026-06-29 10:07:00', 2);

INSERT INTO ContentProviderChannels
(channel_id, channel_name, channel_description, record_timestamp)
VALUES
(1, 'SFSU Digital Library', 'University digital media provider', '2026-06-29 10:08:00');

INSERT INTO MediaVolumes
(media_volume_id, media_title, media_description, file_location, upload_date, record_timestamp, user_account_id, media_type_id, decimal_id, channel_id)
VALUES
(1, 'Database Systems Concepts', 'Digital media volume about relational database design.', '/media/database-systems.pdf', '2026-06-29', '2026-06-29 10:10:00', 1, 1, 1, 1);

-- Abhay assigned tables

INSERT INTO UserAccountPayments
(payment_id, card_type, encrypted_card_number, expiration_month, expiration_year, is_default, record_timestamp, user_account_id)
VALUES
(1, 'Visa', 'encrypted_visa_ending_4242', 12, 2028, 1, '2026-06-29 10:15:00', 1),
(2, 'Mastercard', 'encrypted_mastercard_ending_1881', 7, 2027, 0, '2026-06-29 10:16:00', 1);

INSERT INTO AccountPaymentTransactions
(payment_id, transaction_num, confirmation_number, payment_datetime, payment_amount)
VALUES
(1, 1001, 'CONF-VISA-1001', '2026-06-29 10:20:00', 19.99),
(2, 1002, 'CONF-MC-1002', '2026-06-29 10:25:00', 9.99);

INSERT INTO MediaVolumeReviews
(review_id, rating_number, review_text, review_timestamp, user_account_id, media_volume_id)
VALUES
(1, 5, 'Very helpful resource for understanding normalization and SQL schema design.', '2026-06-29 11:00:00', 1, 1),
(2, 4, 'Clear examples and useful database design explanations.', '2026-06-29 11:10:00', 1, 1);

INSERT INTO MediaAccessEvents
(access_event_id, access_type, access_timestamp, access_status, user_account_id, media_volume_id)
VALUES
(1, 'View', '2026-06-29 11:30:00', 'Success', 1, 1),
(2, 'Download', '2026-06-29 11:35:00', 'Success', 1, 1);