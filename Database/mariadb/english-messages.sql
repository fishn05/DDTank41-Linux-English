-- English stored-procedure messages for both databases.
-- Apply after the stock routines. Safe to reapply; custom guild rank names are preserved.
USE `Project_Game34`;
DELIMITER $$
DROP FUNCTION IF EXISTS `EnglishTranslation`$$
CREATE FUNCTION `EnglishTranslation`(p_TranslationID VARCHAR(200)) RETURNS VARCHAR(200)
DETERMINISTIC NO SQL
BEGIN
  RETURN CASE p_TranslationID
    WHEN 'SP_Active_PullDown.Sender' THEN 'System Administrator'
    WHEN 'SP_Active_PullDown.Title' THEN 'Activity Reward'
    WHEN 'SP_Active_PullDown.Content' THEN 'You received an activity reward.'
    WHEN 'SP_Auction_Delete.Sender' THEN 'Auction House'
    WHEN 'SP_Auction_Delete.Title' THEN 'Auction Cancelled'
    WHEN 'SP_Auction_Delete.Content' THEN 'Your auction was cancelled.'
    WHEN 'SP_Auction_Scan.Sender' THEN 'Auction House'
    WHEN 'SP_Auction_Scan.Title' THEN 'Auction Complete'
    WHEN 'SP_Auction_Scan.Content' THEN 'Your auction has completed.'
    WHEN 'SP_Auction_Scan.Msg1' THEN 'Auction expired: '
    WHEN 'SP_Auction_Scan.Msg2' THEN 'Your auction for {0} has expired.'
    WHEN 'SP_Auction_Scan.Msg3' THEN 'Auction won: '
    WHEN 'SP_Auction_Scan.Msg4' THEN 'You won {1}, auctioned by <{0}>, for {2} coins.'
    WHEN 'SP_Auction_Scan.Msg5' THEN 'Item sold: '
    WHEN 'SP_Auction_Scan.Msg6' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins after a fee of {3} coins.'
    WHEN 'SP_Auction_Scan.Msg7' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins.'
    WHEN 'SP_Auction_Update.Sender' THEN 'Auction House'
    WHEN 'SP_Auction_Update.Title' THEN 'Auction Return'
    WHEN 'SP_Auction_Update.Content' THEN 'Your auction item has been returned.'
    WHEN 'SP_Auction_Update.Msg1' THEN 'Outbid: '
    WHEN 'SP_Auction_Update.Msg2' THEN 'Your bid of {0} was exceeded by <{1}>. Your {2} coins have been returned.'
    WHEN 'SP_Auction_Update.Msg3' THEN 'Auction won: '
    WHEN 'SP_Auction_Update.Msg4' THEN 'You won {1}, auctioned by <{0}>, for {2} coins.'
    WHEN 'SP_Auction_Update.Msg5' THEN 'Item sold: '
    WHEN 'SP_Auction_Update.Msg6' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins after a fee of {3} coins.'
    WHEN 'SP_Auction_Update.Msg7' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins.'
    WHEN 'SP_Consortia_Add.Duty1' THEN 'Leader'
    WHEN 'SP_Consortia_Add.Duty2' THEN 'Deputy'
    WHEN 'SP_Consortia_Add.Duty3' THEN 'Officer'
    WHEN 'SP_Consortia_Add.Duty4' THEN 'Elite'
    WHEN 'SP_Consortia_Add.Duty5' THEN 'Member'
    WHEN 'SP_ConsortiaAlly_Add.Msg1' THEN 'Guild <{0}> has declared war on you.'
    WHEN 'SP_ConsortiaAlly_Add.Msg2' THEN 'You have declared war on guild <{0}>.'
    WHEN 'SP_ConsortiaAlly_Add.Msg3' THEN 'Guild <{0}> ended your alliance. Your guilds are now neutral.'
    WHEN 'SP_ConsortiaAlly_Add.Msg4' THEN 'You ended your alliance with guild <{0}>. Your guilds are now neutral.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg1' THEN 'You formed an alliance with guild <{0}>.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg2' THEN 'Guild <{0}> formed an alliance with you.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg3' THEN 'You made peace with guild <{0}>. Your guilds are now neutral.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg4' THEN 'Guild <{0}> made peace with you. Your guilds are now neutral.'
    WHEN 'SP_Mail_Delete.Msg1' THEN 'Returned Mail: '
    WHEN 'SP_Mail_Delete.Msg2' THEN 'Your mail to <{0}> was returned because it was rejected or expired.'
    WHEN 'SP_Mail_PaymentCancel.Msg1' THEN 'Returned Mail: '
    WHEN 'SP_Mail_PaymentCancel.Msg2' THEN 'Your mail to <{0}> was returned because it was rejected or expired.'
    WHEN 'SP_Mail_Scan.Sender' THEN 'Auction House'
    WHEN 'SP_Mail_Scan.Title' THEN 'Auction Complete'
    WHEN 'SP_Mail_Scan.Content' THEN 'Your auction has completed.'
    WHEN 'SP_Mail_Scan.Msg1' THEN 'Returned Mail: '
    WHEN 'SP_Mail_Scan.Msg2' THEN 'Your mail to <{0}> was returned because it was rejected or expired.'
    WHEN 'SP_Mail_Update.Msg1' THEN 'Payment Received: '
    WHEN 'SP_Mail_Update.Msg2' THEN '<{0}> paid {2} coins for the {1} you sent.'
    WHEN 'SP_Consortia_Riches_Add.Msg1' THEN 'Guild member {0} donated {1} guild funds.'
    WHEN 'SP_Mail_Update.Msg3' THEN 'Attachment: {0} coins.'
    WHEN 'SP_Admin_SendAllItem.Sender' THEN 'System Administrator'
    ELSE p_TranslationID
  END;
END$$

DROP FUNCTION IF EXISTS `GetTranslation`$$
CREATE FUNCTION `GetTranslation`(p_TranslationID VARCHAR(200)) RETURNS VARCHAR(200)
NOT DETERMINISTIC READS SQL DATA
BEGIN
  DECLARE v_language VARCHAR(200) DEFAULT 'English';
  SET v_language = COALESCE((SELECT `Value` FROM `Server_Config` WHERE `Name` = 'Language' LIMIT 1), 'English');
  RETURN CASE v_language
    WHEN 'Chinese' THEN `ChineseTranslation`(p_TranslationID)
    WHEN 'Traditional' THEN `TraditionalTranslation`(p_TranslationID)
    WHEN 'Portuguese' THEN `PortugueseTranslation`(p_TranslationID)
    WHEN 'Vietnam' THEN `VietnamTranslation`(p_TranslationID)
    ELSE `EnglishTranslation`(p_TranslationID)
  END;
END$$
DELIMITER ;

UPDATE `Server_Config` SET `Value` = 'English'
WHERE `Name` = 'Language' AND `Value` IN ('Chinese', 'Traditional', 'Portuguese', 'Vietnam', 'English');

USE `Project_Player34`;
DELIMITER $$
DROP FUNCTION IF EXISTS `EnglishTranslation`$$
CREATE FUNCTION `EnglishTranslation`(p_TranslationID VARCHAR(200)) RETURNS VARCHAR(200)
DETERMINISTIC NO SQL
BEGIN
  RETURN CASE p_TranslationID
    WHEN 'SP_Active_PullDown.Sender' THEN 'System Administrator'
    WHEN 'SP_Active_PullDown.Title' THEN 'Activity Reward'
    WHEN 'SP_Active_PullDown.Content' THEN 'You received an activity reward.'
    WHEN 'SP_Auction_Delete.Sender' THEN 'Auction House'
    WHEN 'SP_Auction_Delete.Title' THEN 'Auction Cancelled'
    WHEN 'SP_Auction_Delete.Content' THEN 'Your auction was cancelled.'
    WHEN 'SP_Auction_Scan.Sender' THEN 'Auction House'
    WHEN 'SP_Auction_Scan.Title' THEN 'Auction Complete'
    WHEN 'SP_Auction_Scan.Content' THEN 'Your auction has completed.'
    WHEN 'SP_Auction_Scan.Msg1' THEN 'Auction expired: '
    WHEN 'SP_Auction_Scan.Msg2' THEN 'Your auction for {0} has expired.'
    WHEN 'SP_Auction_Scan.Msg3' THEN 'Auction won: '
    WHEN 'SP_Auction_Scan.Msg4' THEN 'You won {1}, auctioned by <{0}>, for {2} coins.'
    WHEN 'SP_Auction_Scan.Msg5' THEN 'Item sold: '
    WHEN 'SP_Auction_Scan.Msg6' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins after a fee of {3} coins.'
    WHEN 'SP_Auction_Scan.Msg7' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins.'
    WHEN 'SP_Auction_Update.Sender' THEN 'Auction House'
    WHEN 'SP_Auction_Update.Title' THEN 'Auction Return'
    WHEN 'SP_Auction_Update.Content' THEN 'Your auction item has been returned.'
    WHEN 'SP_Auction_Update.Msg1' THEN 'Outbid: '
    WHEN 'SP_Auction_Update.Msg2' THEN 'Your bid of {0} was exceeded by <{1}>. Your {2} coins have been returned.'
    WHEN 'SP_Auction_Update.Msg3' THEN 'Auction won: '
    WHEN 'SP_Auction_Update.Msg4' THEN 'You won {1}, auctioned by <{0}>, for {2} coins.'
    WHEN 'SP_Auction_Update.Msg5' THEN 'Item sold: '
    WHEN 'SP_Auction_Update.Msg6' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins after a fee of {3} coins.'
    WHEN 'SP_Auction_Update.Msg7' THEN 'Your {0} was bought by <{1}> for {2} coins. You received {4} coins.'
    WHEN 'SP_Consortia_Add.Duty1' THEN 'Leader'
    WHEN 'SP_Consortia_Add.Duty2' THEN 'Deputy'
    WHEN 'SP_Consortia_Add.Duty3' THEN 'Officer'
    WHEN 'SP_Consortia_Add.Duty4' THEN 'Elite'
    WHEN 'SP_Consortia_Add.Duty5' THEN 'Member'
    WHEN 'SP_ConsortiaAlly_Add.Msg1' THEN 'Guild <{0}> has declared war on you.'
    WHEN 'SP_ConsortiaAlly_Add.Msg2' THEN 'You have declared war on guild <{0}>.'
    WHEN 'SP_ConsortiaAlly_Add.Msg3' THEN 'Guild <{0}> ended your alliance. Your guilds are now neutral.'
    WHEN 'SP_ConsortiaAlly_Add.Msg4' THEN 'You ended your alliance with guild <{0}>. Your guilds are now neutral.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg1' THEN 'You formed an alliance with guild <{0}>.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg2' THEN 'Guild <{0}> formed an alliance with you.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg3' THEN 'You made peace with guild <{0}>. Your guilds are now neutral.'
    WHEN 'SP_ConsortiaApplyAlly_Pass.Msg4' THEN 'Guild <{0}> made peace with you. Your guilds are now neutral.'
    WHEN 'SP_Mail_Delete.Msg1' THEN 'Returned Mail: '
    WHEN 'SP_Mail_Delete.Msg2' THEN 'Your mail to <{0}> was returned because it was rejected or expired.'
    WHEN 'SP_Mail_PaymentCancel.Msg1' THEN 'Returned Mail: '
    WHEN 'SP_Mail_PaymentCancel.Msg2' THEN 'Your mail to <{0}> was returned because it was rejected or expired.'
    WHEN 'SP_Mail_Scan.Sender' THEN 'Auction House'
    WHEN 'SP_Mail_Scan.Title' THEN 'Auction Complete'
    WHEN 'SP_Mail_Scan.Content' THEN 'Your auction has completed.'
    WHEN 'SP_Mail_Scan.Msg1' THEN 'Returned Mail: '
    WHEN 'SP_Mail_Scan.Msg2' THEN 'Your mail to <{0}> was returned because it was rejected or expired.'
    WHEN 'SP_Mail_Update.Msg1' THEN 'Payment Received: '
    WHEN 'SP_Mail_Update.Msg2' THEN '<{0}> paid {2} coins for the {1} you sent.'
    WHEN 'SP_Consortia_Riches_Add.Msg1' THEN 'Guild member {0} donated {1} guild funds.'
    WHEN 'SP_Mail_Update.Msg3' THEN 'Attachment: {0} coins.'
    WHEN 'SP_Admin_SendAllItem.Sender' THEN 'System Administrator'
    ELSE p_TranslationID
  END;
END$$

DROP FUNCTION IF EXISTS `GetTranslation`$$
CREATE FUNCTION `GetTranslation`(p_TranslationID VARCHAR(200)) RETURNS VARCHAR(200)
NOT DETERMINISTIC READS SQL DATA
BEGIN
  DECLARE v_language VARCHAR(200) DEFAULT 'English';
  SET v_language = COALESCE((SELECT `Value` FROM `Server_Config` WHERE `Name` = 'Language' LIMIT 1), 'English');
  RETURN CASE v_language
    WHEN 'Chinese' THEN `ChineseTranslation`(p_TranslationID)
    WHEN 'Traditional' THEN `TraditionalTranslation`(p_TranslationID)
    WHEN 'Portuguese' THEN `PortugueseTranslation`(p_TranslationID)
    WHEN 'Vietnam' THEN `VietnamTranslation`(p_TranslationID)
    ELSE `EnglishTranslation`(p_TranslationID)
  END;
END$$
DELIMITER ;

UPDATE `Server_Config` SET `Value` = 'English'
WHERE `Name` = 'Language' AND `Value` IN ('Chinese', 'Traditional', 'Portuguese', 'Vietnam', 'English');

-- Translate only stock rank names at their original rank levels.
UPDATE `Project_Player34`.`Consortia_Duty` SET `DutyName` = 'Leader'
WHERE `Level` = 1 AND BINARY `DutyName` IN ('会长', 'Hội trưởng', 'President');
UPDATE `Project_Player34`.`Consortia_Duty` SET `DutyName` = 'Deputy'
WHERE `Level` = 2 AND BINARY `DutyName` IN ('副会长', 'Phó hội trưởng', 'Vice President');
UPDATE `Project_Player34`.`Consortia_Duty` SET `DutyName` = 'Officer'
WHERE `Level` = 3 AND BINARY `DutyName` IN ('官员', 'Quan viên');
UPDATE `Project_Player34`.`Consortia_Duty` SET `DutyName` = 'Elite'
WHERE `Level` = 4 AND BINARY `DutyName` IN ('精英', 'Tinh anh', 'Committee');
UPDATE `Project_Player34`.`Consortia_Duty` SET `DutyName` = 'Member'
WHERE `Level` = 5 AND BINARY `DutyName` IN ('会员', 'Hội viên');
