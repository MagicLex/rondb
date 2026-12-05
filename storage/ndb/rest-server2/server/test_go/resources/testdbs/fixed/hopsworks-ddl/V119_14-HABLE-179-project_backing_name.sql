-- RDRS-P1-PORT: schema statements of V119_14__[HABLE-179]_project_backing_name.sql
-- (Hopsworks fork of the Hopsable platform). The procedure's backfill
-- (backing_name = projectname) and its project_backing_name ledger are left out:
-- fixture projects keep a NULL backing name, the fallback that grants projectname.
ALTER TABLE `hopsworks`.`project` ADD COLUMN `backing_name` VARCHAR(100) COLLATE latin1_general_cs DEFAULT NULL;
ALTER TABLE `hopsworks`.`project` ADD UNIQUE KEY `backing_name_UNIQUE` (`backing_name`);
