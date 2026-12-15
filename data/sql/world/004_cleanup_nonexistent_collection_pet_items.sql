-- ============================================================================
-- mod-twow-collections: Cleanup nonexistent collection_pet items (WorldDatabase)
-- ============================================================================
-- Removes stale rows from `collection_pet` whose `itemId` does not exist in
-- `item_template` (46497, 50006, 69005, 80002, 83010 from the base world dump),
-- resolving `Table collection_pet has nonexistent item <id>, ignoring.` in DBErrors.log.

DELETE FROM `collection_pet`
WHERE `itemId` IN (46497, 50006, 69005, 80002, 83010)
  AND NOT EXISTS (
      SELECT 1 FROM `item_template` WHERE `item_template`.`entry` = `collection_pet`.`itemId`
  );
