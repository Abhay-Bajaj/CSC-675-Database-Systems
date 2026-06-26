/**
 * Media Library System
 * --> CSC675 Database Development
 * --> Tracy S Brown, Normalized Database Prototype Design
 */

USE MediaLibrarySystem;

insert into MediaLibrarySystem.AccountTypePermissions (acctype_perm_code, acctype_perm_desc)
    values('RD01', 'Read 01'),
          ('RD02', 'Read 02'),
          ('RD03', 'Read 03'),
          ('WR01', 'Write 01'),
          ('WR02', 'Write 02'),
          ('WR03', 'Write 03'),
          ('RWR1', 'Ready Write 01'),
          ('RWR2', 'Ready Write 02'),
          ('RWR3', 'Ready Write 03'),
          ('NONE', 'No Permissions');

insert into MediaLibrarySystem.AccountTypes (acctype_code, acctype_perm_code, typedesc)
    values('AC1', 'RD01', 'Account Type 01'),
          ('AC2', 'RD02', 'Account Type 02'),
          ('AC3', 'RD03', 'Account Type 03'),
          ('AC4', 'WR01', 'Account Type 04'),
          ('AC5', 'WR02', 'Account Type 05'),
          ('AC6', 'WR03', 'Account Type 06'),
          ('AC7', 'RWR1', 'Account Type 07'),
          ('AC8', 'RWR2', 'Account Type 08'),
          ('AC9', 'RWR3', 'Account Type 09'),
          ('C10', 'NONE', 'Account Type 10');

insert into MediaLibrarySystem.Users (basuser_recid, reguser_username, reguser_emailaddress)
    values('1', 'user1', 'user1@email.com'),
          ('2', 'user2', 'user2@email.com'),
          ('3', 'user3', 'user3@email.com'),
          ('4', 'user4', 'user4@email.com'),
          ('5', 'user5', 'user5@email.com'),
          ('6', 'user6', 'user6@email.com'),
          ('7', 'user7', 'user7@email.com'),
          ('8', 'user8', 'user8@email.com'),
          ('9', 'user9', 'user9@email.com'),
          ('10', 'user10', 'user10@email.com');

insert into MediaLibrarySystem.UserPasswords (userpas_recid, basuser_recid, userpas_password)
    values('1', '1', '01e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('2', '2', '02e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('3', '3', '03e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('4', '4', '04e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('5', '5', '05e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('6', '6', '06e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('7', '7', '07e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('8', '8', '08e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('9', '9', '09e40739a5ebfa96230129eff0ae6a35c5b7bc43'),
          ('10', '10', '09e40739a5ebfa96230129eff0ae6a35c5b7bc43');

insert into MediaLibrarySystem.RegisteredUsers (reguser_recid, basuser_recid, reguser_firstname, reguser_lastname)
    values('1', '1', 'first name 01', 'last name 01'),
          ('2', '2', 'first name 02', 'last name 02'),
          ('3', '3', 'first name 03', 'last name 03'),
          ('4', '4', 'first name 04', 'last name 04'),
          ('5', '5', 'first name 05', 'last name 05'),
          ('6', '6', 'first name 06', 'last name 06'),
          ('7', '7', 'first name 07', 'last name 07'),
          ('8', '8', 'first name 08', 'last name 08'),
          ('9', '9', 'first name 09', 'last name 09'),
          ('10', '10', 'first name 10', 'last name 10');

insert into MediaLibrarySystem.AddressStateCities (statecity_recid, addr_state, addr_city)
    values('1', 'CA', 'City 01'),
          ('2', 'CA', 'City 02'),
          ('3', 'CA', 'City 03'),
          ('4', 'CA', 'City 04'),
          ('5', 'CA', 'City 05'),
          ('6', 'CA', 'City 06'),
          ('7', 'CA', 'City 07'),
          ('8', 'CA', 'City 08'),
          ('9', 'CA', 'City 09'),
          ('10', 'CA', 'City 10');

insert into MediaLibrarySystem.RegisteredUserAddresses (reguseraddr_recid, reguser_recid, statecity_recid, reguser_street_address_1, reguser_street_address_2, reguser_zipcode)
    values('1', '1', '1', '001 Street Address', 'Apt 001', '00001'),
          ('2', '2', '1', '002 Street Address', 'Apt 002', '00002'),
          ('3', '3', '2', '003 Street Address', 'Apt 003', '00003'),
          ('4', '4', '2', '004 Street Address', 'Apt 004', '00004'),
          ('5', '5', '3', '005 Street Address', 'Apt 005', '00005'),
          ('6', '6', '3', '006 Street Address', 'Apt 006', '00006'),
          ('7', '7', '4', '007 Street Address', 'Apt 007', '00007'),
          ('8', '8', '4', '008 Street Address', 'Apt 008', '00008'),
          ('9', '9', '5', '009 Street Address', 'Apt 009', '00009'),
          ('10', '10', '5', '010 Street Address', 'Apt 010', '00010');

insert into MediaLibrarySystem.UserAccounts (useracc_recid, reguser_recid, acctype_code)
    values('1', '1', 'AC1'),
          ('2', '2', 'AC2'),
          ('3', '3', 'AC3'),
          ('4', '4', 'AC4'),
          ('5', '5', 'AC5'),
          ('6', '6', 'AC6'),
          ('7', '7', 'AC7'),
          ('8', '8', 'AC8'),
          ('9', '9', 'AC9'),
          ('10', '10', 'C10');

insert into MediaLibrarySystem.UserSessions (usrsession_recid, useracc_recid, sessionkey, isactive)
    values('1', '1', '01f71dffbbfacd54bdc0bc0bd2e01e9', '0'),
          ('2', '2', '02f71dffbbfacd54bdc0bc0bd2e01e9', '1'),
          ('3', '3', '03f71dffbbfacd54bdc0bc0bd2e01e9', '0'),
          ('4', '4', '04f71dffbbfacd54bdc0bc0bd2e01e9', '1'),
          ('5', '5', '05f71dffbbfacd54bdc0bc0bd2e01e9', '0'),
          ('6', '6', '06f71dffbbfacd54bdc0bc0bd2e01e9', '1'),
          ('7', '7', '07f71dffbbfacd54bdc0bc0bd2e01e9', '0'),
          ('8', '8', '08f71dffbbfacd54bdc0bc0bd2e01e9', '1'),
          ('9', '9', '09f71dffbbfacd54bdc0bc0bd2e01e9', '0'),
          ('10', '10', '10f71dffbbfacd54bdc0bc0bd2e01e9', '1');

insert into MediaLibrarySystem.UserSessionLogins (usrsession_login_recid, usrsession_recid)
    values('1', '1'),
          ('2', '2'),
          ('3', '3'),
          ('4', '4'),
          ('5', '5'),
          ('6', '6'),
          ('7', '7'),
          ('8', '8'),
          ('9', '9'),
          ('10', '10');

insert into MediaLibrarySystem.UserSessionLogouts (usrsession_logouts_recid, usrsession_recid)
    values('1', '1'),
          ('2', '2'),
          ('3', '3'),
          ('4', '4'),
          ('5', '5'),
          ('6', '6'),
          ('7', '7'),
          ('8', '8'),
          ('9', '9'),
          ('10', '10');

insert into MediaLibrarySystem.PaymentDefinitionTypes (paymentdeftype_code, paymentdeftype_desc)
    values('PD01', 'Credit Card 01'),
          ('PD02', 'Credit Card 02'),
          ('PD03', 'Credit Card 03'),
          ('PD04', 'Credit Card 04'),
          ('PD05', 'Credit Card 05'),
          ('PD06', 'Credit Card 06'),
          ('PD07', 'Credit Card 07'),
          ('PD08', 'Credit Card 08'),
          ('PD09', 'Credit Card 09'),
          ('PD10', 'Credit Card 10');

insert into MediaLibrarySystem.UserAccountPaymentDefinitions (useracc_paymentdef_recid, useracc_recid, paymentdeftype_code, creditcardnumber, creditcardexpmonth, creditcardexpyear, creditcardcode)
    values('1', '1', 'PD01', '1000000000000000', '01', '2026', '001'),
          ('2', '2', 'PD02', '2000000000000000', '02', '2026', '002'),
          ('3', '3', 'PD03', '3000000000000000', '03', '2026', '003'),
          ('4', '4', 'PD04', '4000000000000000', '04', '2026', '004'),
          ('5', '5', 'PD05', '5000000000000000', '05', '2026', '005'),
          ('6', '6', 'PD06', '6000000000000000', '06', '2026', '006'),
          ('7', '7', 'PD07', '7000000000000000', '07', '2026', '007'),
          ('8', '8', 'PD08', '8000000000000000', '08', '2026', '008'),
          ('9', '9', 'PD09', '9000000000000000', '09', '2026', '009'),
          ('10', '10', 'PD10', '1000000000000001', '10', '2026', '010');

insert into MediaLibrarySystem.ContentProviderChannels (channel_recid, owner_useracc_recid, channel_name)
    values('1', '1', 'Channel 01'),
          ('2', '2', 'Channel 02'),
          ('3', '2', 'Channel 03'),
          ('4', '3', 'Channel 04'),
          ('5', '3', 'Channel 05'),
          ('6', '4', 'Channel 06'),
          ('7', '4', 'Channel 07'),
          ('8', '5', 'Channel 08'),
          ('9', '6', 'Channel 09'),
          ('10', '7', 'Channel 10');

insert into MediaLibrarySystem.UserAccountSubscriptions (useracc_subr_recid, useracc_recid, channel_recid)
    values('1', '1', '1'),
          ('2', '2', '2'),
          ('3', '3', '1'),
          ('4', '4', '2'),
          ('5', '5', '3'),
          ('6', '6', '4'),
          ('7', '7', '3'),
          ('8', '8', '5'),
          ('9', '9', '6'),
          ('10', '10', '7');

insert into MediaLibrarySystem.UserAccountEnableSubscriptions (useracc_subr_enable_recid, useracc_subr_recid, is_enabled)
    values('1', '1', '0'),
          ('2', '2', '1'),
          ('3', '3', '0'),
          ('4', '4', '1'),
          ('5', '5', '0'),
          ('6', '6', '1'),
          ('7', '7', '0'),
          ('8', '8', '1'),
          ('9', '9', '0'),
          ('10', '10', '1');

insert into MediaLibrarySystem.UserAccountPaymentDefinitionSubscriptions (useracc_paymentdef_subr_recid, useracc_subr_recid, useracc_paymentdef_recid)
    values('1', '1', '1'),
          ('2', '2', '2'),
          ('3', '3', '3'),
          ('4', '4', '4'),
          ('5', '5', '5'),
          ('6', '6', '6'),
          ('7', '7', '7'),
          ('8', '8', '8'),
          ('9', '9', '9'),
          ('10', '10', '10');

insert into MediaLibrarySystem.UserAccountPaymentTransactions (usracc_paytrans_recid, useracc_paymentdef_subr_recid, paymentamount)
    values('1', '1', '25.00'),
          ('2', '2', '35.00'),
          ('3', '3', '25.00'),
          ('4', '4', '35.00'),
          ('5', '5', '25.00'),
          ('6', '6', '35.00'),
          ('7', '7', '25.00'),
          ('8', '8', '35.00'),
          ('9', '9', '25.00'),
          ('10', '10', '35.00');

insert into MediaLibrarySystem.UserAccountPaymentTransactionsDates (usracc_paytrans_date_recid, usracc_paytrans_recid, paymentdate)
    values('1', '1', '2026-06-25'),
          ('2', '2', '2026-06-24'),
          ('3', '3', '2026-06-25'),
          ('4', '4', '2026-06-24'),
          ('5', '5', '2026-06-25'),
          ('6', '6', '2026-06-24'),
          ('7', '7', '2026-06-25'),
          ('8', '8', '2026-06-24'),
          ('9', '9', '2026-06-25'),
          ('10', '10', '2026-06-24');

insert into MediaLibrarySystem.UserAccountPaymentTransactionConfirmations (usracc_paytrans_confirm_recid, usracc_paytrans_recid, is_confirmed)
    values('1', '1', '1'),
          ('2', '2', '1'),
          ('3', '3', '1'),
          ('4', '4', '1'),
          ('5', '5', '1'),
          ('6', '6', '1'),
          ('7', '7', '1'),
          ('8', '8', '1'),
          ('9', '9', '1'),
          ('10', '10', '1');

insert into MediaLibrarySystem.MediaTypesPlayers (medtype_player_recid, medtype_code, media_player)
    values('1', 'MT01', 'Media Type Player 01'),
          ('2', 'MT02', 'Media Type Player 02'),
          ('3', 'MT03', 'Media Type Player 03'),
          ('4', 'MT04', 'Media Type Player 04'),
          ('5', 'MT05', 'Media Type Player 05'),
          ('6', 'MT06', 'Media Type Player 06'),
          ('7', 'MT07', 'Media Type Player 07'),
          ('8', 'MT08', 'Media Type Player 08'),
          ('9', 'MT09', 'Media Type Player 09'),
          ('10', 'MT10', 'Media Type Player 10');

insert into MediaLibrarySystem.MediaTypesImages (medtype_image_recid, medtype_code, media_image_filepath)
    values('1', 'MT01', 'Media Type Image 01'),
          ('2', 'MT02', 'Media Type Image 02'),
          ('3', 'MT03', 'Media Type Image 03'),
          ('4', 'MT04', 'Media Type Image 04'),
          ('5', 'MT05', 'Media Type Image 05'),
          ('6', 'MT06', 'Media Type Image 06'),
          ('7', 'MT07', 'Media Type Image 07'),
          ('8', 'MT08', 'Media Type Image 08'),
          ('9', 'MT09', 'Media Type Image 09'),
          ('10', 'MT10', 'Media Type Image 10');

insert into MediaLibrarySystem.MediaTypes (medtype_code, mediatype, medtype_player_recid, medtype_image_recid)
    values('MT01', 'Media Type 01', '1', '1'),
          ('MT02', 'Media Type 02', '2', '2'),
          ('MT03', 'Media Type 03', '3', '3'),
          ('MT04', 'Media Type 04', '4', '4'),
          ('MT05', 'Media Type 05', '5', '5'),
          ('MT06', 'Media Type 06', '6', '6'),
          ('MT07', 'Media Type 07', '7', '7'),
          ('MT08', 'Media Type 08', '8', '8'),
          ('MT09', 'Media Type 09', '9', '9'),
          ('MT10', 'Media Type 10', '10', '10');

insert into MediaLibrarySystem.MediaVolumes (mediavl_recid, medtype_code, volumename, volumedesc, volumefilepath, volumesizemb, volumeviews)
    values('1', 'MT01', 'Media Volume #1', 'Media Volume Desc 01', '/path/to/media01', '100', '1'),
          ('2', 'MT02', 'Media Volume #2', 'Media Volume Desc 02', '/path/to/media02', '100', '2'),
          ('3', 'MT03', 'Media Volume #3', 'Media Volume Desc 03', '/path/to/media03', '100', '3'),
          ('4', 'MT04', 'Media Volume #4', 'Media Volume Desc 04', '/path/to/media04', '100', '4'),
          ('5', 'MT05', 'Media Volume #5', 'Media Volume Desc 05', '/path/to/media05', '100', '5'),
          ('6', 'MT06', 'Media Volume #6', 'Media Volume Desc 06', '/path/to/media06', '100', '6'),
          ('7', 'MT07', 'Media Volume #7', 'Media Volume Desc 07', '/path/to/media07', '100', '7'),
          ('8', 'MT08', 'Media Volume #8', 'Media Volume Desc 08', '/path/to/media08', '100', '8'),
          ('9', 'MT09', 'Media Volume #9', 'Media Volume Desc 09', '/path/to/media09', '100', '9'),
          ('10', 'MT10', 'Media Volume 10', 'Media Volume Desc 10', '/path/to/media10', '100', '10');

insert into MediaLibrarySystem.MediaVolumeSystemClasses (media_vol_catcode, media_vol_catcode_parent, category)
    values('001', '', 'Category 01'),
          ('002', '', 'Category 02'),
          ('003', '', 'Category 03'),
          ('004', '', 'Category 04'),
          ('005', '', 'Category 05'),
          ('006', '001', 'Category 06'),
          ('007', '002', 'Category 07'),
          ('008', '003', 'Category 08'),
          ('009', '004', 'Category 09'),
          ('010', '005', 'Category 10');

insert into MediaLibrarySystem.MediaVolumeSystemDecimals (media_sysdec_recid, media_vol_catcode, mediasystemdecimal, decimaldesc)
    values('1', '001', '900', 'Decimal Description 01'),
          ('2', '002', '901', 'Decimal Description 02'),
          ('3', '003', '902', 'Decimal Description 03'),
          ('4', '004', '903', 'Decimal Description 04'),
          ('5', '005', '904', 'Decimal Description 05'),
          ('6', '006', '905', 'Decimal Description 06'),
          ('7', '007', '906', 'Decimal Description 07'),
          ('8', '008', '907', 'Decimal Description 08'),
          ('9', '009', '908', 'Decimal Description 09'),
          ('10', '010', '909', 'Decimal Description 10');

insert into MediaLibrarySystem.MediaVolumeUserAccounts (useracc_mediavl_recid, mediavl_recid, useracc_recid)
    values('1', '1', '1'),
          ('2', '2', '2'),
          ('3', '3', '3'),
          ('4', '4', '4'),
          ('5', '5', '5'),
          ('6', '6', '6'),
          ('7', '7', '7'),
          ('8', '8', '8'),
          ('9', '9', '9'),
          ('10', '10', '10');

insert into MediaLibrarySystem.MediaVolumeRankings (media_rank_recid, useracc_mediavl_recid, ranking)
    values('1', '1', '1'),
          ('2', '2', '2'),
          ('3', '3', '3'),
          ('4', '4', '4'),
          ('5', '5', '5'),
          ('6', '6', '1'),
          ('7', '7', '2'),
          ('8', '8', '3'),
          ('9', '9', '4'),
          ('10', '10', '5');

insert into MediaLibrarySystem.MediaVolumeRankingEvents (media_rank_event_recid, media_rank_recid, ranking_event)
    values('1', '1', 'Ranking Event #1'),
          ('2', '2', 'Ranking Event #2'),
          ('3', '3', 'Ranking Event #3'),
          ('4', '4', 'Ranking Event #4'),
          ('5', '3', 'Ranking Event #5'),
          ('6', '2', 'Ranking Event #6'),
          ('7', '1', 'Ranking Event #7'),
          ('8', '5', 'Ranking Event #8'),
          ('9', '6', 'Ranking Event #9'),
          ('10', '7', 'Ranking Event #10');

insert into MediaLibrarySystem.ContentProviderChannelMedia (channel_media_recid, channel_recid, mediavl_recid)
    values('1', '1', '1'),
          ('2', '2', '2'),
          ('3', '3', '3'),
          ('4', '4', '4'),
          ('5', '5', '5'),
          ('6', '6', '6'),
          ('7', '7', '7'),
          ('8', '8', '8'),
          ('9', '9', '9'),
          ('10', '10', '10');

insert into MediaLibrarySystem.MediaVolumeCheckOuts (mchkout_recid, useracc_recid, channel_media_recid)
    values('1', '1', '1'),
          ('2', '2', '2'),
          ('3', '3', '3'),
          ('4', '4', '4'),
          ('5', '5', '5'),
          ('6', '6', '6'),
          ('7', '7', '7'),
          ('8', '8', '8'),
          ('9', '9', '9'),
          ('10', '10', '10');

insert into MediaLibrarySystem.MediaVolumeCheckOutNotifications (mediavol_checkout_notification_recid, mchkout_recid, notification)
    values('1', '1', 'Notification 01'),
          ('2', '2', 'Notification 02'),
          ('3', '3', 'Notification 03'),
          ('4', '4', 'Notification 04'),
          ('5', '5', 'Notification 05'),
          ('6', '6', 'Notification 06'),
          ('7', '7', 'Notification 07'),
          ('8', '8', 'Notification 08'),
          ('9', '9', 'Notification 09'),
          ('10', '10', 'Notification 10');

insert into MediaLibrarySystem.MediaVolumeCheckOutNotificationsDates (mediavol_checkoutdate_notification_recid, mediavol_checkout_notification_recid, notificationdate)
    values('1', '1', '2026-06-24'),
          ('2', '2', '2026-06-25'),
          ('3', '3', '2026-06-24'),
          ('4', '4', '2026-06-25'),
          ('5', '5', '2026-06-24'),
          ('6', '6', '2026-06-25'),
          ('7', '7', '2026-06-24'),
          ('8', '8', '2026-06-24'),
          ('9', '9', '2026-06-25'),
          ('10', '10', '2026-06-25');

insert into MediaLibrarySystem.ContentProviderChannelMediaViews (channel_media_views_recid, channel_media_recid, channelmedia_views)
    values('1', '1', '234'),
          ('2', '2', '235'),
          ('3', '3', '236'),
          ('4', '4', '237'),
          ('5', '5', '238'),
          ('6', '6', '239'),
          ('7', '7', '240'),
          ('8', '8', '241'),
          ('9', '9', '242'),
          ('10', '10', '242');

insert into MediaLibrarySystem.ContentProviderChannelDescriptions (channel_desc_recid, channel_recid, channel_desc)
    values('1', '1', 'Channel Description 01'),
          ('2', '2', 'Channel Description 02'),
          ('3', '3', 'Channel Description 03'),
          ('4', '4', 'Channel Description 04'),
          ('5', '5', 'Channel Description 05'),
          ('6', '6', 'Channel Description 06'),
          ('7', '7', 'Channel Description 07'),
          ('8', '8', 'Channel Description 08'),
          ('9', '9', 'Channel Description 09'),
          ('10', '10', 'Channel Description 10');

insert into MediaLibrarySystem.MediaVolumeCheckOutDates(mchkout_date_recid, mchkout_recid, datecheckedout)
    values('1', '1', '2026-06-24'),
          ('2', '2', '2026-06-25'),
          ('3', '3', '2026-06-24'),
          ('4', '4', '2026-06-25'),
          ('5', '5', '2026-06-24'),
          ('6', '6', '2026-06-25'),
          ('7', '7', '2026-06-24'),
          ('8', '8', '2026-06-25'),
          ('9', '9', '2026-06-24'),
          ('10', '10', '2026-06-25');

insert into MediaLibrarySystem.MediaVolumeCheckInDates(mchekin_date_recid, mchkout_recid, datecheckedin)
    values('1', '1', '2026-06-25'),
          ('2', '2', '2026-06-25'),
          ('3', '3', '2026-06-25'),
          ('4', '4', '2026-06-25'),
          ('5', '5', '2026-06-25'),
          ('6', '6', '2026-06-25'),
          ('7', '7', '2026-06-25'),
          ('8', '8', '2026-06-25'),
          ('9', '9', '2026-06-25'),
          ('10', '10', '2026-06-25');

insert into MediaLibrarySystem.MediaVolumeCheckInTotalDays (mediacheckin_datedays_recid, mchekin_date_recid, totaldayscheckedout)
    values('1', '1', '1'),
          ('2', '2', '1'),
          ('3', '3', '1'),
          ('4', '4', '1'),
          ('5', '5', '1'),
          ('6', '6', '1'),
          ('7', '7', '1'),
          ('8', '8', '1'),
          ('9', '9', '1'),
          ('10', '10', '1');

insert into MediaLibrarySystem.MediaVolumeCatalogs (mediavl_catalog_recid, mediavl_recid, media_sysdec_recid, cutternumber)
    values('1', '1', '1', '100'),
          ('2', '2', '2', '101'),
          ('3', '3', '3', '102'),
          ('4', '4', '4', '103'),
          ('5', '5', '5', '104'),
          ('6', '6', '6', '105'),
          ('7', '7', '7', '106'),
          ('8', '8', '8', '107'),
          ('9', '9', '9', '108'),
          ('10', '10', '10', '109');

insert into MediaLibrarySystem.MediaUploadTransactionsDates (media_uploadtrnx_date_recid, useracc_mediavl_recid, trnx_dateuploaded)
    values('1', '1', '2026-06-24'),
          ('2', '2', '2026-06-24'),
          ('3', '3', '2026-06-24'),
          ('4', '4', '2026-06-24'),
          ('5', '5', '2026-06-24'),
          ('6', '6', '2026-06-24'),
          ('7', '7', '2026-06-24'),
          ('8', '8', '2026-06-24'),
          ('9', '9', '2026-06-24'),
          ('10', '10', '2026-06-24');

insert into MediaLibrarySystem.MediaUploadTransactionsEvents (media_uploadtrnx_event_recid, useracc_mediavl_recid, media_tranx_event)
    values('1', '1', 'Transaction Event #1'),
          ('2', '2', 'Transaction Event #2'),
          ('3', '3', 'Transaction Event #3'),
          ('4', '4', 'Transaction Event #4'),
          ('5', '5', 'Transaction Event #5'),
          ('6', '6', 'Transaction Event #6'),
          ('7', '7', 'Transaction Event #7'),
          ('8', '8', 'Transaction Event #8'),
          ('9', '9', 'Transaction Event #9'),
          ('10', '10', 'Transaction Event #10');

insert into MediaLibrarySystem.MediaVolumeReviews (media_reviews_recid, useracc_mediavl_recid, media_review)
    values('1', '1', 'Media Review #1'),
          ('2', '2', 'Media Review #2'),
          ('3', '3', 'Media Review #3'),
          ('4', '4', 'Media Review #4'),
          ('5', '5', 'Media Review #5'),
          ('6', '6', 'Media Review #6'),
          ('7', '7', 'Media Review #7'),
          ('8', '8', 'Media Review #8'),
          ('9', '9', 'Media Review #9'),
          ('10', '10', 'Media Review #10');

insert into MediaLibrarySystem.UserAccountMessages (usracc_message_recid, useracc_recid, user_message, is_read)
    values('1', '1', 'User Message 01', '1'),
          ('2', '2', 'User Message 02', '1'),
          ('3', '3', 'User Message 03', '1'),
          ('4', '4', 'User Message 04', '1'),
          ('5', '5', 'User Message 05', '1'),
          ('6', '6', 'User Message 06', '1'),
          ('7', '7', 'User Message 07', '1'),
          ('8', '8', 'User Message 08', '1'),
          ('9', '9', 'User Message 09', '1'),
          ('10', '10', 'User Message 10', '1');

insert into MediaLibrarySystem.UserAccountMessageEvents (usracc_message_event_recid, usracc_message_recid, message_event)
    values('1', '1', 'Message Event 01'),
          ('2', '2', 'Message Event 02'),
          ('3', '3', 'Message Event 03'),
          ('4', '4', 'Message Event 04'),
          ('5', '5', 'Message Event 05'),
          ('6', '6', 'Message Event 06'),
          ('7', '7', 'Message Event 07'),
          ('8', '8', 'Message Event 08'),
          ('9', '9', 'Message Event 09'),
          ('10', '10', 'Message Event 10');

insert into MediaLibrarySystem.MediaAccessEventCodes (mediaevent_code, mediaevent_desc)
    values('EV1', 'Media Event 01'),
          ('EV2', 'Media Event 02'),
          ('EV3', 'Media Event 03'),
          ('EV4', 'Media Event 04'),
          ('EV5', 'Media Event 05'),
          ('EV6', 'Media Event 06'),
          ('EV7', 'Media Event 07'),
          ('EV8', 'Media Event 08'),
          ('EV9', 'Media Event 09'),
          ('E10', 'Media Event 10');

insert into MediaLibrarySystem.MediaAccessEvents (media_accessevents_recid, useracc_mediavl_recid, mediaevent_code)
    values('1', '1', 'EV1'),
          ('2', '2', 'EV2'),
          ('3', '3', 'EV3'),
          ('4', '4', 'EV4'),
          ('5', '5', 'EV5'),
          ('6', '6', 'EV6'),
          ('7', '7', 'EV7'),
          ('8', '8', 'EV8'),
          ('9', '9', 'EV9'),
          ('10', '10', 'E10');

