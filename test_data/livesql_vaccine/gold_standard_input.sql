CREATE TABLE `shipments`
(`shipmentregistry` VARCHAR(1023),
`timemark` DATETIME,
`routealign` VARCHAR(1023),
`customsflag` VARCHAR(1023),
`imppermitref` VARCHAR(1023),
`exppermitref` VARCHAR(1023),
`regprofile` VARCHAR(1023),
`insureflag` VARCHAR(1023),
`insureref` VARCHAR(1023),
`qualcheck` VARCHAR(1023),
`integritymark` VARCHAR(1023),
`contamlevel` VARCHAR(1023),
`sterilemark` VARCHAR(1023),
`packagestate` VARCHAR(1023),
`sealflag` VARCHAR(1023),
`sealref` VARCHAR(1023),
`tampersign` VARCHAR(1023),
`handlingguide` VARCHAR(1023),
`storagepose` VARCHAR(1023),
`generalnote` VARCHAR(1023));
CREATE TABLE `container`
(`containregistry` VARCHAR(1023),
`containmodel` VARCHAR(1023),
`volliters` BIGINT,
`masskg` DOUBLE,
`containflag` VARCHAR(1023),
`coolkind` VARCHAR(1023),
`coolmass` DOUBLE,
`coolremainpct` DOUBLE,
`coolrefills` BIGINT,
`refilllatest` DATE,
`refillnext` DATE,
`batterypct` DOUBLE,
`pwrfeed` VARCHAR(1023),
`pwrbackupflag` VARCHAR(1023),
`shipown` VARCHAR(1023));
CREATE TABLE `datalogger`
(`loggerreg` VARCHAR(1023),
`logflag` VARCHAR(1023),
`loginterval` BIGINT,
`transmitflag` VARCHAR(1023),
`datauptime` DATETIME,
`datapct` DOUBLE,
`batteryswap` DATE,
`firmvers` VARCHAR(1023),
`softupdate` VARCHAR(1023),
`syshealth` VARCHAR(1023),
`memusepct` BIGINT,
`storecapmb` BIGINT,
`storeremainmb` BIGINT,
`netsignal` VARCHAR(1023),
`commproto` VARCHAR(1023),
`syncflag` VARCHAR(1023),
`syncfreqhr` BIGINT,
`containlog` VARCHAR(1023),
`shiplog` VARCHAR(1023));
CREATE TABLE `transportinfo`
(`vehiclereg` VARCHAR(1023),
`vehiclekind` VARCHAR(1023),
`vehtempc` DOUBLE,
`speedkm` DOUBLE,
`distdonekm` DOUBLE,
`distleftkm` DOUBLE,
`eta` DATETIME,
`departsite` VARCHAR(1023),
`currentsite` VARCHAR(1023),
`destsite` VARCHAR(1023),
`gpsflag` VARCHAR(1023),
`latvalue` DOUBLE,
`lonvalue` DOUBLE,
`altmeter` DOUBLE,
`locupdatemin` BIGINT,
`locupdatemark` DATETIME,
`transmode` VARCHAR(1023),
`carrlabel` VARCHAR(1023),
`carrcert` VARCHAR(1023),
`shiptransit` VARCHAR(1023),
`containtransit` VARCHAR(1023));
CREATE TABLE `vaccinedetails`
(`vacregistry` BIGINT,
`vacvariant` VARCHAR(1023),
`mfgsource` VARCHAR(1023),
`batchlabel` VARCHAR(1023),
`prodday` DATE,
`expireday` DATE,
`lotmeasure` BIGINT,
`vialtally` BIGINT,
`dosepervial` BIGINT,
`dosetotal` BIGINT,
`shipinject` VARCHAR(1023),
`containvac` VARCHAR(1023));
CREATE TABLE `regulatoryandmaintenance`
(`regmaintregistry` BIGINT,
`maintflag` VARCHAR(1023),
`maintdatelast` DATE,
`maintdatenext` DATE,
`calibflag` VARCHAR(1023),
`calibdatelast` DATE,
`calibdatenext` DATE,
`docuflag` VARCHAR(1023),
`compscore` DOUBLE,
`riskflag` VARCHAR(1023),
`incidents` BIGINT,
`resolveflag` VARCHAR(1023),
`respperson` VARCHAR(1023),
`contactno` VARCHAR(1023),
`contactemerg` VARCHAR(1023),
`inspectdatelast` DATE,
`inspectdatenext` DATE,
`inspectoutcome` VARCHAR(1023),
`correctactions` VARCHAR(1023),
`preventsteps` VARCHAR(1023),
`validflag` VARCHAR(1023),
`verifymethod` VARCHAR(1023),
`shipgov` VARCHAR(1023),
`vehgov` VARCHAR(1023));
CREATE TABLE `sensordata`
(`sensortrack` BIGINT,
`storetempc` DOUBLE,
`temptolc` DOUBLE,
`tempnowc` DOUBLE,
`tempdevcount` BIGINT,
`tempmaxc` DOUBLE,
`tempminc` DOUBLE,
`tempstabidx` DOUBLE,
`humiditypct` DOUBLE,
`presskpa` DOUBLE,
`shockflag` VARCHAR(1023),
`tiltflag` VARCHAR(1023),
`impactflag` VARCHAR(1023),
`vibelvlmms` DOUBLE,
`lightlux` BIGINT,
`acceldata` DOUBLE,
`handleevents` BIGINT,
`critevents` BIGINT,
`alerts` BIGINT,
`alerttime` DATETIME,
`alertkind` VARCHAR(1023),
`containlink` VARCHAR(1023),
`vehsenseref` VARCHAR(1023));
INSERT INTO shipments VALUES ('VS113526', '2024-12-07 05:24:11.095446', 'Compliant', 'Cleared', 'IP92460', 'EP46429', 'Non-Compliant', 'Active', 'INS97642', 'Failed', 'Intact', 'High', 'Unknown', 'Excellent', 'Broken', 'SEAL34744', 'None Detected', 'Urgent', 'Horizontal', 'Rise industry maintain year structure north.');
INSERT INTO shipments VALUES ('VS504822', '2024-11-14 08:46:17.372461', 'Under Review', 'In Process', 'IP56404', 'EP25016', 'Non-Compliant', 'Expired', 'INS97381', 'Passed', 'Under Investigation', 'Medium', 'Compromised', 'Good', 'Broken', 'SEAL71472', 'None Detected', 'Standard', 'Not Specified', 'Recent real leg wife.');
INSERT INTO shipments VALUES ('VS906145', '2024-04-21 00:18:14.372461', 'Compliant', 'Pending', 'IP76375', 'EP21022', 'Compliant', 'Expired', 'INS57111', 'Passed', 'Intact', 'High', 'Maintained', 'Good', 'Missing', 'SEAL81365', 'Confirmed', 'Special Care', 'Not Specified', 'Company break professional reach plant former mission.');
INSERT INTO shipments VALUES ('VS271193', '2024-12-02 05:31:44.151416', 'Under Review', 'In Process', 'IP18290', 'EP12572', 'Non-Compliant', 'Expired', 'INS85172', 'Pending', 'Intact', 'High', 'Compromised', 'Fair', 'Intact', 'SEAL44254', 'Suspected', 'Urgent', 'Not Specified', 'Might carry protect age quite.');
INSERT INTO shipments VALUES ('VS326481', '2024-05-18 14:53:08.378516', 'Compliant', 'Cleared', 'IP37772', 'EP47702', 'Compliant', 'Expired', 'INS58692', 'Failed', 'Intact', 'Low', 'Maintained', 'Excellent', 'Intact', 'SEAL53962', 'None Detected', 'Urgent', 'Upright', '');
INSERT INTO shipments VALUES ('VS458136', '2024-03-08 02:33:38.105577', 'Deviation', 'Pending', 'IP39750', 'EP96662', 'Compliant', 'Expired', 'INS37609', 'Failed', 'Under Investigation', 'Low', 'Maintained', 'Poor', 'Broken', 'SEAL39861', 'None Detected', 'Urgent', 'Not Specified', 'Ahead statement light game condition.');
INSERT INTO shipments VALUES ('VS817098', '2024-05-15 07:53:25.439248', 'Deviation', 'Pending', 'IP96732', 'EP53509', 'Compliant', 'Active', 'INS57951', 'Pending', 'Intact', 'Medium', 'Unknown', 'Excellent', 'Broken', 'SEAL20051', 'Confirmed', 'Special Care', 'Horizontal', '');
INSERT INTO shipments VALUES ('VS586066', '2024-04-16 23:14:02.263036', 'Deviation', 'In Process', 'IP75487', 'EP21252', 'Under Review', 'Expired', 'INS33362', 'Failed', 'Under Investigation', 'Low', 'Unknown', 'Fair', 'Missing', 'SEAL19551', 'None Detected', 'Standard', 'Upright', 'Even ball bit still check.');
INSERT INTO shipments VALUES ('VS331186', '2025-02-07 13:15:39.323536', 'Deviation', 'In Process', 'IP38117', 'EP29812', 'Non-Compliant', 'Pending', 'INS40200', 'Passed', 'Under Investigation', 'Medium', 'Maintained', 'Excellent', 'Broken', 'SEAL51224', 'Suspected', 'Special Care', 'Not Specified', 'Share animal maintain success.');
INSERT INTO shipments VALUES ('VS458593', '2024-11-13 09:21:22.445351', 'Under Review', 'Cleared', 'IP49267', 'EP60343', 'Under Review', 'Pending', 'INS97394', 'Pending', 'Under Investigation', 'Low', 'Unknown', 'Poor', 'Missing', 'SEAL24467', 'Suspected', 'Urgent', 'Not Specified', '');
INSERT INTO shipments VALUES ('VS111220', '2024-07-09 20:37:07.445351', 'Deviation', 'In Process', 'IP95810', 'EP85925', 'Under Review', 'Active', 'INS71513', 'Pending', 'Intact', 'High', 'Maintained', 'Excellent', 'Missing', 'SEAL50012', 'None Detected', 'Standard', 'Not Specified', '');
INSERT INTO shipments VALUES ('VS706874', '2024-12-06 10:33:09.111638', 'Deviation', 'In Process', 'IP13883', 'EP76425', 'Compliant', 'Expired', 'INS69866', 'Pending', 'Intact', 'Low', 'Unknown', 'Fair', 'Intact', 'SEAL77257', 'Confirmed', 'Standard', 'Upright', 'Least manager important police toward.');
INSERT INTO shipments VALUES ('VS807341', '2024-10-23 15:14:02.161445', 'Under Review', 'In Process', 'IP81073', 'EP76236', 'Non-Compliant', 'Active', 'INS36727', 'Failed', 'Intact', 'Low', 'Compromised', 'Fair', 'Broken', 'SEAL34922', 'Suspected', 'Urgent', 'Upright', 'Brother dark child trial serious.');
INSERT INTO shipments VALUES ('VS126297', '2024-08-21 20:37:30.451378', 'Deviation', 'Cleared', 'IP77084', 'EP92242', 'Under Review', 'Active', 'INS54918', 'Passed', 'Compromised', 'High', 'Compromised', 'Excellent', 'Intact', 'SEAL19853', 'None Detected', 'Special Care', 'Upright', '');
INSERT INTO shipments VALUES ('VS891332', '2024-07-17 09:30:18.272856', 'Under Review', 'Cleared', 'IP42875', 'EP88667', 'Non-Compliant', 'Active', 'INS28897', 'Passed', 'Intact', 'Low', 'Compromised', 'Poor', 'Broken', 'SEAL51406', 'Suspected', 'Special Care', 'Horizontal', 'Family simple political red.');
INSERT INTO shipments VALUES ('VS713548', '2025-02-02 09:51:56.390705', 'Deviation', 'In Process', 'IP28459', 'EP48167', 'Non-Compliant', 'Pending', 'INS88794', 'Failed', 'Intact', 'Medium', 'Compromised', 'Good', 'Broken', 'SEAL31522', 'None Detected', 'Urgent', 'Horizontal', 'Opportunity summer another fly of TV.');
INSERT INTO shipments VALUES ('VS478361', '2024-11-15 19:33:05.165524', 'Compliant', 'In Process', 'IP49481', 'EP97550', 'Under Review', 'Expired', 'INS59321', 'Failed', 'Intact', 'Low', 'Compromised', 'Good', 'Intact', 'SEAL14932', 'Confirmed', 'Standard', 'Not Specified', '');
INSERT INTO shipments VALUES ('VS307079', '2024-10-01 08:37:16.331661', 'Deviation', 'Cleared', 'IP88510', 'EP97555', 'Non-Compliant', 'Active', 'INS12061', 'Passed', 'Intact', 'High', 'Maintained', 'Poor', 'Intact', 'SEAL62925', 'Confirmed', 'Special Care', 'Horizontal', 'Not person door question stand part consider.');
INSERT INTO shipments VALUES ('VS692998', '2024-08-30 23:42:49.335717', 'Deviation', 'Cleared', 'IP16039', 'EP88709', 'Under Review', 'Expired', 'INS78153', 'Pending', 'Intact', 'Medium', 'Compromised', 'Good', 'Intact', 'SEAL52067', 'Confirmed', 'Urgent', 'Horizontal', 'Big station already Mrs cup around people.');
INSERT INTO shipments VALUES ('VS802392', '2024-12-30 11:00:41.457487', 'Compliant', 'Pending', 'IP49592', 'EP70596', 'Non-Compliant', 'Pending', 'INS49990', 'Passed', 'Under Investigation', 'High', 'Maintained', 'Good', 'Intact', 'SEAL72986', 'None Detected', 'Standard', 'Horizontal', '');
INSERT INTO shipments VALUES ('VS328536', '2024-12-11 16:28:34.127377', 'Compliant', 'Pending', 'IP97502', 'EP34793', 'Under Review', 'Expired', 'INS36470', 'Failed', 'Under Investigation', 'Medium', 'Maintained', 'Poor', 'Intact', 'SEAL65988', 'Suspected', 'Urgent', 'Not Specified', '');
INSERT INTO shipments VALUES ('VS256156', '2024-06-16 04:38:48.469647', 'Compliant', 'Pending', 'IP51675', 'EP45261', 'Compliant', 'Expired', 'INS44014', 'Pending', 'Intact', 'Medium', 'Unknown', 'Fair', 'Missing', 'SEAL81116', 'Confirmed', 'Standard', 'Not Specified', 'Film large table could.');
INSERT INTO shipments VALUES ('VS262005', '2024-07-17 20:27:00.469647', 'Under Review', 'Cleared', 'IP89463', 'EP55652', 'Under Review', 'Pending', 'INS98560', 'Passed', 'Intact', 'Low', 'Maintained', 'Fair', 'Broken', 'SEAL15473', 'Confirmed', 'Standard', 'Not Specified', 'Its career response street floor attorney.');
INSERT INTO shipments VALUES ('VS272702', '2024-07-24 01:35:44.421031', 'Compliant', 'Cleared', 'IP10612', 'EP82166', 'Non-Compliant', 'Pending', 'INS62885', 'Passed', 'Intact', 'High', 'Compromised', 'Poor', 'Broken', 'SEAL85445', 'Suspected', 'Special Care', 'Upright', 'While more size human involve.');
INSERT INTO shipments VALUES ('VS602740', '2024-11-02 17:40:22.421031', 'Under Review', 'Cleared', 'IP80938', 'EP93340', 'Compliant', 'Expired', 'INS74532', 'Failed', 'Compromised', 'High', 'Maintained', 'Excellent', 'Broken', 'SEAL17954', 'Confirmed', 'Standard', 'Horizontal', '');
INSERT INTO container VALUES ('C62575', 'Cryo Container', 155, 153.7, 'In Transit', 'Dry Ice', 37.8, 80.30, 0, '2025-02-09', '2025-02-20', 72, 'Battery', 'Available', 'VS113526');
INSERT INTO container VALUES ('C72441', 'Cryo Container', 145, 77.1, 'Return', 'Dry Ice', 28.6, 53.50, 2, '2025-02-11', '2025-02-20', 21, 'Hybrid', 'In Use', 'VS504822');
INSERT INTO container VALUES ('C63415', 'Cryo Container', 316, 160.6, 'Return', 'Liquid Nitrogen', 42.8, 87.80, 1, '2025-02-12', '2025-02-23', 83, 'External', 'In Use', 'VS906145');
INSERT INTO container VALUES ('C22121', 'Ultra-Low Freezer', 116, 157.7, 'Return', 'Dry Ice', 37, 27.40, 4, '2025-02-12', '2025-02-23', 31, 'External', 'Not Available', 'VS271193');
INSERT INTO container VALUES ('C17412', 'Cryo Container', 241, 148.2, 'In Transit', 'Dry Ice', 24.2, 56.70, 1, '2025-02-11', '2025-02-21', 46, 'Hybrid', 'In Use', 'VS326481');
INSERT INTO container VALUES ('C21719', 'Ultra-Low Freezer', 485, 108.8, 'In Transit', 'Liquid Nitrogen', 22.1, 88.40, 3, '2025-02-17', '2025-02-23', 56, 'Hybrid', 'Not Available', 'VS458136');
INSERT INTO container VALUES ('C76653', 'Cryo Container', 118, 23, 'Return', 'Dry Ice', 14.2, 52.50, 5, '2025-02-11', '2025-02-21', 51, 'External', 'In Use', 'VS817098');
INSERT INTO container VALUES ('C47347', 'Thermal Shipper', 58, 194.6, 'Delivered', 'Phase Change Material', 47.4, 30.90, 5, '2025-02-18', '2025-02-24', 22, 'External', 'Not Available', 'VS586066');
INSERT INTO container VALUES ('C70184', 'Cryo Container', 192, 109.3, 'Return', 'Liquid Nitrogen', 14.5, 99.70, 5, '2025-02-09', '2025-02-23', 27, 'Hybrid', 'In Use', 'VS331186');
INSERT INTO container VALUES ('C74708', 'Thermal Shipper', 393, 78.5, 'Return', 'Dry Ice', 23.7, 78.90, 3, '2025-02-11', '2025-02-24', 26, 'External', 'Available', 'VS458593');
INSERT INTO container VALUES ('C95582', 'Cryo Container', 377, 35.3, 'Return', 'Liquid Nitrogen', 16.9, 39.20, 1, '2025-02-14', '2025-02-21', 97, 'Hybrid', 'Available', 'VS111220');
INSERT INTO container VALUES ('C17800', 'Ultra-Low Freezer', 240, 115.9, 'In Transit', 'Dry Ice', 21.9, 81.70, 2, '2025-02-11', '2025-02-24', 80, 'Hybrid', 'Available', 'VS706874');
INSERT INTO container VALUES ('C84530', 'Cryo Container', 462, 47.8, 'In Transit', 'Dry Ice', 48.4, 85.30, 2, '2025-02-15', '2025-02-23', 70, 'External', 'Available', 'VS807341');
INSERT INTO container VALUES ('C18060', 'Thermal Shipper', 462, 38.1, 'In Transit', 'Dry Ice', 40.4, 86.20, 1, '2025-02-18', '2025-02-22', 86, 'Battery', 'Available', 'VS126297');
INSERT INTO container VALUES ('C41615', 'Cryo Container', 291, 121.9, 'Delivered', 'Dry Ice', 39, 85.70, 1, '2025-02-10', '2025-02-20', 51, 'External', 'In Use', 'VS891332');
INSERT INTO container VALUES ('C30520', 'Ultra-Low Freezer', 125, 28, 'Delivered', 'Phase Change Material', 13.6, 43.30, 4, '2025-02-17', '2025-02-23', 55, 'External', 'Available', 'VS713548');
INSERT INTO container VALUES ('C37076', 'Ultra-Low Freezer', 423, 156.9, 'Delivered', 'Phase Change Material', 44.2, 46.10, 0, '2025-02-18', '2025-02-22', 92, 'External', 'In Use', 'VS478361');
INSERT INTO container VALUES ('C12953', 'Ultra-Low Freezer', 303, 98.5, 'Active', 'Liquid Nitrogen', 30.8, 31.60, 1, '2025-02-11', '2025-02-21', 87, 'Battery', 'In Use', 'VS307079');
INSERT INTO container VALUES ('C22047', 'Thermal Shipper', 380, 115.7, 'Delivered', 'Dry Ice', 24.1, 42.40, 0, '2025-02-10', '2025-02-21', 22, 'Battery', 'In Use', 'VS692998');
INSERT INTO container VALUES ('C68958', 'Cryo Container', 202, 55.3, 'Delivered', 'Phase Change Material', 27.3, 38.50, 3, '2025-02-13', '2025-02-21', 26, 'Battery', 'Not Available', 'VS802392');
INSERT INTO container VALUES ('C32858', 'Thermal Shipper', 223, 187, 'Active', 'Dry Ice', 33.7, 66.10, 5, '2025-02-18', '2025-02-22', 88, 'Hybrid', 'Available', 'VS328536');
INSERT INTO container VALUES ('C33712', 'Thermal Shipper', 61, 59.1, 'In Transit', 'Dry Ice', 15, 43.10, 2, '2025-02-19', '2025-02-23', 99, 'External', 'Available', 'VS256156');
INSERT INTO container VALUES ('C11970', 'Cryo Container', 66, 187.7, 'In Transit', 'Phase Change Material', 47.2, 28.10, 5, '2025-02-17', '2025-02-20', 2, 'External', 'In Use', 'VS262005');
INSERT INTO container VALUES ('C16721', 'Ultra-Low Freezer', 159, 111.1, 'In Transit', 'Liquid Nitrogen', 45.5, 32.20, 5, '2025-02-14', '2025-02-22', 89, 'External', 'In Use', 'VS272702');
INSERT INTO container VALUES ('C31223', 'Cryo Container', 118, 47.3, 'In Transit', 'Phase Change Material', 42.4, 81.20, 4, '2025-02-15', '2025-02-22', 74, 'External', 'Available', 'VS602740');
INSERT INTO datalogger VALUES ('DL3959', 'Malfunction', 1, 'Failed', '2025-02-19 08:02:08', 84.7, '2025-06-24', '5.2.4', 'Pending', 'Poor', 71, 81, 989, 'Good', 'RF', 'Pending', 8, 'C62575', 'VS113526');
INSERT INTO datalogger VALUES ('DL5704', 'Battery Low', 5, 'Real-time', '2025-02-19 07:45:08', 94.5, '2025-07-26', '3.8.6', 'Failed', 'Poor', 19, 415, 19, 'Excellent', 'Bluetooth', 'Failed', 24, 'C72441', 'VS504822');
INSERT INTO datalogger VALUES ('DL8495', 'Active', 5, 'Real-time', '2025-02-19 08:26:08', 86.8, '2025-10-11', '5.9.7', 'Failed', 'Good', 24, 607, 157, 'Good', 'RF', 'Success', 1, 'C63415', 'VS906145');
INSERT INTO datalogger VALUES ('DL3828', 'Malfunction', 1, 'Failed', '2025-02-19 07:54:08', 93.9, '2025-10-24', '5.7.7', 'Current', 'Poor', 57, 155, 253, 'Excellent', 'Satellite', 'Success', 24, 'C17412', 'VS326481');
INSERT INTO datalogger VALUES ('DL4510', 'Battery Low', 30, 'Real-time', '2025-02-19 07:44:08', 92.1, '2025-07-23', '2.9.8', 'Current', 'Good', 15, 346, 53, 'Poor', 'GSM', 'Pending', 4, 'C22121', 'VS271193');
INSERT INTO datalogger VALUES ('DL7097', 'Malfunction', 5, 'Delayed', '2025-02-19 08:16:08', 94.5, '2025-06-18', '3.8.7', 'Pending', 'Fair', 82, 485, 97, 'Excellent', 'Satellite', 'Failed', 1, 'C21719', 'VS458136');
INSERT INTO datalogger VALUES ('DL6774', 'Battery Low', 10, 'Failed', '2025-02-19 08:30:08', 83.1, '2025-06-10', '1.8.7', 'Current', 'Poor', 15, 206, 903, 'Good', 'Bluetooth', 'Failed', 4, 'C76653', 'VS817098');
INSERT INTO datalogger VALUES ('DL2556', 'Malfunction', 10, 'Real-time', '2025-02-19 08:21:08', 92.7, '2025-05-01', '1.4.2', 'Failed', 'Fair', 34, 693, 504, 'Excellent', 'Satellite', 'Success', 12, 'C47347', 'VS586066');
INSERT INTO datalogger VALUES ('DL2649', 'Battery Low', 15, 'Delayed', '2025-02-19 07:35:08', 87.6, '2025-10-17', '3.6.6', 'Pending', 'Fair', 25, 125, 734, 'Good', 'GSM', 'Failed', 8, 'C70184', 'VS331186');
INSERT INTO datalogger VALUES ('DL2545', 'Active', 15, 'Real-time', '2025-02-19 08:07:08', 85, '2025-05-26', '1.4.3', 'Failed', 'Poor', 1, 636, 606, 'Excellent', 'GSM', 'Success', 1, 'C74708', 'VS458593');
INSERT INTO datalogger VALUES ('DL8785', 'Active', 15, 'Failed', '2025-02-19 08:22:08', 88.6, '2025-03-10', '5.7.8', 'Failed', 'Poor', 22, 379, 525, 'Excellent', 'GSM', 'Success', 24, 'C95582', 'VS111220');
INSERT INTO datalogger VALUES ('DL5926', 'Active', 10, 'Failed', '2025-02-19 08:00:08', 83.2, '2025-04-09', '2.4.7', 'Current', 'Good', 92, 378, 34, 'Excellent', 'GSM', 'Failed', 1, 'C17800', 'VS706874');
INSERT INTO datalogger VALUES ('DL2927', 'Active', 30, 'Delayed', '2025-02-19 08:03:08', 90.8, '2025-08-26', '4.2.1', 'Failed', 'Poor', 49, 540, 730, 'None', 'GSM', 'Pending', 12, 'C84530', 'VS807341');
INSERT INTO datalogger VALUES ('DL5190', 'Malfunction', 5, 'Real-time', '2025-02-19 08:28:08', 92.8, '2025-03-31', '3.5.4', 'Current', 'Good', 16, 615, 390, 'Excellent', 'Satellite', 'Success', 1, 'C18060', 'VS126297');
INSERT INTO datalogger VALUES ('DL4039', 'Active', 15, 'Failed', '2025-02-19 08:13:08', 91.8, '2025-07-15', '3.6.6', 'Failed', 'Poor', 83, 565, 198, 'Good', 'GSM', 'Success', 1, 'C41615', 'VS891332');
INSERT INTO datalogger VALUES ('DL5041', 'Active', 10, 'Failed', '2025-02-19 07:41:08', 95, '2026-01-16', '2.8.8', 'Pending', 'Fair', 92, 867, 969, 'Poor', 'Bluetooth', 'Pending', 8, 'C30520', 'VS713548');
INSERT INTO datalogger VALUES ('DL3200', 'Malfunction', 1, 'Delayed', '2025-02-19 07:42:08', 86.9, '2025-11-12', '2.5.9', 'Pending', 'Fair', 91, 332, 388, 'Good', 'Satellite', 'Pending', 1, 'C37076', 'VS478361');
INSERT INTO datalogger VALUES ('DL7755', 'Battery Low', 5, 'Failed', '2025-02-19 08:20:08', 98.4, '2025-05-14', '4.4.6', 'Pending', 'Fair', 82, 445, 16, 'Excellent', 'GSM', 'Success', 24, 'C12953', 'VS307079');
INSERT INTO datalogger VALUES ('DL2009', 'Active', 15, 'Real-time', '2025-02-19 07:44:08', 86.5, '2025-11-04', '4.5.3', 'Failed', 'Fair', 6, 933, 102, 'Excellent', 'GSM', 'Success', 4, 'C22047', 'VS692998');
INSERT INTO datalogger VALUES ('DL8328', 'Battery Low', 1, 'Failed', '2025-02-19 08:32:08', 96.1, '2025-07-15', '1.6.2', 'Pending', 'Fair', 19, 992, 199, 'Excellent', 'Bluetooth', 'Pending', 8, 'C68958', 'VS802392');
INSERT INTO datalogger VALUES ('DL3116', 'Battery Low', 10, 'Failed', '2025-02-19 08:18:08', 88.2, '2025-08-17', '2.1.3', 'Failed', 'Good', 72, 476, 872, 'Excellent', 'Bluetooth', 'Success', 24, 'C32858', 'VS328536');
INSERT INTO datalogger VALUES ('DL3821', 'Battery Low', 5, 'Real-time', '2025-02-19 08:11:08', 97.5, '2025-04-14', '1.8.7', 'Current', 'Good', 19, 456, 581, 'Good', 'GSM', 'Pending', 24, 'C33712', 'VS256156');
INSERT INTO datalogger VALUES ('DL6046', 'Active', 30, 'Failed', '2025-02-19 07:47:08', 93.7, '2025-11-05', '5.3.6', 'Current', 'Good', 60, 311, 854, 'Good', 'RF', 'Pending', 12, 'C11970', 'VS262005');
INSERT INTO datalogger VALUES ('DL7408', 'Battery Low', 15, 'Delayed', '2025-02-19 08:17:08', 91.8, '2025-06-04', '1.2.2', 'Failed', 'Fair', 16, 940, 125, 'Good', 'GSM', 'Pending', 4, 'C16721', 'VS272702');
INSERT INTO datalogger VALUES ('DL3552', 'Active', 30, 'Real-time', '2025-02-19 07:36:08', 93.1, '2025-03-25', '2.5.8', 'Current', 'Good', 69, 949, 706, 'Good', 'RF', 'Success', 8, 'C31223', 'VS602740');
INSERT INTO transportinfo VALUES ('V7868', 'Refrigerated Truck', -61.5, 0, 9499.00, 2553.00, '2025-02-22 01:32:08', 'Greenchester', 'Shawnburgh', 'East Dannymouth', 'Active', 3.048702, 92.258665, 8016.9, 30, '2025-02-19 08:31:08', 'Road', 'Garcia, Carpenter and Porter', 'ISO 9001', 'VS113526', 'C62575');
INSERT INTO transportinfo VALUES ('V2120', 'Cargo Aircraft', -69.4, 35, 8010.00, 4753.00, '2025-02-22 03:32:08', 'Jessicamouth', 'Port Bettyfort', 'Tammybury', 'Lost', -80.058401, -160.89993, 6461.8, 30, '2025-02-19 08:02:08', 'Road', 'Castaneda-Ray', 'ISO 9001', 'VS504822', 'C72441');
INSERT INTO transportinfo VALUES ('V6213', 'Refrigerated Truck', -64.2, 47, 9988.00, 4388.00, '2025-02-21 00:32:08', 'West Sabrina', 'New Benjamin', 'Richardsontown', 'Active', 39.949221, 179.238615, 1289.3, 5, '2025-02-19 08:13:08', 'Road', 'Becker Group', 'GDP', 'VS906145', 'C63415');
INSERT INTO transportinfo VALUES ('V6332', 'Reefer Container', -88.4, 112, 4672.00, 2369.00, '2025-02-20 01:32:08', 'Robertstad', 'North Richardmouth', 'West Dan', 'Active', -64.135245, -98.167355, 5213.9, 30, '2025-02-19 08:02:08', 'Sea', 'Johnson Inc', 'ISO 9001', 'VS271193', 'C22121');
INSERT INTO transportinfo VALUES ('V3280', 'Refrigerated Truck', -66.4, 552, 5036.00, 2079.00, '2025-02-20 16:32:08', 'South Jacqueline', 'Moorechester', 'Benjaminfurt', 'Limited', 71.044001, -58.267095, 728.9, 30, '2025-02-19 08:24:08', 'Air', 'Hurley, Mullins and Campbell', 'CEIV Pharma', 'VS326481', 'C17412');
INSERT INTO transportinfo VALUES ('V8574', 'Reefer Container', -77.6, 61, 9305.00, 3636.00, '2025-02-21 23:32:08', 'New Travis', 'Port Rhondaville', 'Lake William', 'Lost', -5.683234, -137.248469, 93.1, 30, '2025-02-19 08:05:08', 'Rail', 'Bullock-Garrett', 'ISO 9001', 'VS458136', 'C21719');
INSERT INTO transportinfo VALUES ('V6144', 'Refrigerated Truck', -83.1, 111, 901.00, 409.00, '2025-02-20 07:32:08', 'East Amberville', 'Christopherchester', 'West Stephanie', 'Limited', 36.526173, 57.314981, 5161.3, 30, '2025-02-19 08:09:08', 'Sea', 'Chavez-Diaz', 'ISO 9001', 'VS817098', 'C76653');
INSERT INTO transportinfo VALUES ('V8588', 'Reefer Container', -86.6, 25, 294.00, 4120.00, '2025-02-21 20:32:08', 'Thomaston', 'Hoffmanstad', 'North Joshuaton', 'Limited', -17.830483, -63.995344, 3124.7, 15, '2025-02-19 08:24:08', 'Rail', 'Rodriguez-Caldwell', 'GDP', 'VS586066', 'C47347');
INSERT INTO transportinfo VALUES ('V8587', 'Cargo Aircraft', -61.4, 89, 2720.00, 864.00, '2025-02-22 06:32:08', 'New Jasmine', 'Lake Loriview', 'Millerbury', 'Lost', 39.775949, -64.375038, 5564.3, 15, '2025-02-19 08:19:08', 'Road', 'Randall Ltd', 'ISO 9001', 'VS331186', 'C70184');
INSERT INTO transportinfo VALUES ('V9408', 'Reefer Container', -67.2, 95, 381.00, 4548.00, '2025-02-20 10:32:08', 'New Jessicaview', 'Payneland', 'Joshuaberg', 'Active', -32.350902, 134.800078, 8500.1, 15, '2025-02-19 08:30:08', 'Rail', 'Garcia, Campbell and Carrillo', 'CEIV Pharma', 'VS458593', 'C74708');
INSERT INTO transportinfo VALUES ('V6062', 'Reefer Container', -71, 85, 4070.00, 1767.00, '2025-02-20 10:32:08', 'Palmertown', 'South Allen', 'West Emilybury', 'Lost', 20.107037, 148.385567, 6119.9, 15, '2025-02-19 08:26:08', 'Road', 'Hernandez, Arias and Hill', 'CEIV Pharma', 'VS111220', 'C95582');
INSERT INTO transportinfo VALUES ('V2173', 'Cargo Aircraft', -71.6, 47, 4504.00, 3263.00, '2025-02-19 13:32:08', 'East Hannah', 'Fergusonbury', 'Reidbury', 'Active', 47.442706, -125.623721, 3984.1, 10, '2025-02-19 08:24:08', 'Rail', 'Morrison Group', 'ISO 9001', 'VS706874', 'C17800');
INSERT INTO transportinfo VALUES ('V6166', 'Refrigerated Truck', -67.9, 39, 9898.00, 1915.00, '2025-02-19 23:32:08', 'Stevenfort', 'Lake Aaronhaven', 'Wadeland', 'Limited', -33.612445, 4.297009, 8222.6, 10, '2025-02-19 08:15:08', 'Sea', 'Hill, Burns and Watkins', 'CEIV Pharma', 'VS807341', 'C84530');
INSERT INTO transportinfo VALUES ('V1564', 'Reefer Container', -82.3, 57, 8308.00, 3760.00, '2025-02-19 09:32:08', 'Hallside', 'Allisonmouth', 'North Michaelshire', 'Limited', 67.906826, 109.853236, 9885.2, 30, '2025-02-19 08:04:08', 'Road', 'Kelly-Woods', 'GDP', 'VS126297', 'C18060');
INSERT INTO transportinfo VALUES ('V3166', 'Refrigerated Truck', -71.2, 9, 8505.00, 4658.00, '2025-02-21 23:32:08', 'Jenniferburgh', 'East Derek', 'Mistyborough', 'Limited', 62.111932, 76.632818, 1307.1, 5, '2025-02-19 08:02:08', 'Road', 'Mcneil-Rosario', 'ISO 9001', 'VS891332', 'C41615');
INSERT INTO transportinfo VALUES ('V5381', 'Cargo Aircraft', -69.2, 111, 9842.00, 3167.00, '2025-02-22 04:32:08', 'Carlosview', 'Port Jennifer', 'East Jontown', 'Active', 69.342269, 114.666039, 4087.2, 10, '2025-02-19 08:31:08', 'Road', 'Mcdonald, Cook and Gilbert', 'GDP', 'VS713548', 'C30520');
INSERT INTO transportinfo VALUES ('V5756', 'Reefer Container', -76.6, 62, 9719.00, 1334.00, '2025-02-20 15:32:08', 'Garnerchester', 'Adrianaton', 'South Paula', 'Active', -62.570193, -85.561081, 25.8, 30, '2025-02-19 08:29:08', 'Road', 'Williams, Mendoza and Johnson', 'CEIV Pharma', 'VS478361', 'C37076');
INSERT INTO transportinfo VALUES ('V9802', 'Reefer Container', -89.1, 758, 7677.00, 1386.00, '2025-02-20 04:32:08', 'Hammondfurt', 'Stephenshire', 'New Isaac', 'Lost', -42.001658, -158.950376, 3123.2, 15, '2025-02-19 08:05:08', 'Air', 'Pierce, Pace and Price', 'ISO 9001', 'VS307079', 'C12953');
INSERT INTO transportinfo VALUES ('V1011', 'Cargo Aircraft', -66.5, 60, 9987.00, 4503.00, '2025-02-20 17:32:08', 'Port Gregory', 'East Robin', 'New Conniefurt', 'Limited', 84.144038, 47.287548, 4144.7, 30, '2025-02-19 08:10:08', 'Rail', 'Taylor Inc', 'GDP', 'VS692998', 'C22047');
INSERT INTO transportinfo VALUES ('V9785', 'Reefer Container', -71, 54, 3229.00, 688.00, '2025-02-21 16:32:08', 'North Jesushaven', 'Savannahtown', 'Andrewshire', 'Active', -71.19558, -49.262081, 3603.5, 10, '2025-02-19 08:16:08', 'Rail', 'Hernandez-Mann', 'CEIV Pharma', 'VS802392', 'C68958');
INSERT INTO transportinfo VALUES ('V8412', 'Reefer Container', -90, 104, 5100.00, 147.00, '2025-02-22 05:32:08', 'Ryanview', 'West Randy', 'North Luis', 'Limited', 57.002414, 137.856598, 4424.5, 30, '2025-02-19 08:27:08', 'Road', 'Sellers-Ramirez', 'ISO 9001', 'VS328536', 'C32858');
INSERT INTO transportinfo VALUES ('V3077', 'Cargo Aircraft', -79.2, 43, 8718.00, 4761.00, '2025-02-21 14:32:08', 'East Andrew', 'New Robert', 'New Caleb', 'Lost', -62.003068, 131.936409, 3908.1, 10, '2025-02-19 08:17:08', 'Rail', 'Bowman-Patel', 'GDP', 'VS256156', 'C33712');
INSERT INTO transportinfo VALUES ('V3754', 'Reefer Container', -67.8, 51, 9873.00, 2021.00, '2025-02-19 21:32:08', 'West Melissaborough', 'East Dylanfort', 'Lake Veronica', 'Active', -38.579576, -93.716756, 7652, 15, '2025-02-19 08:30:08', 'Road', 'Mcguire Inc', 'GDP', 'VS262005', 'C11970');
INSERT INTO transportinfo VALUES ('V3496', 'Refrigerated Truck', -71.3, 522, 6914.00, 4256.00, '2025-02-21 00:32:08', 'North Sharon', 'Port Jessicafort', 'South Henry', 'Lost', -81.143335, -120.964152, 4953, 10, '2025-02-19 08:02:08', 'Air', 'Montgomery, Mercer and Fuller', 'ISO 9001', 'VS272702', 'C16721');
INSERT INTO transportinfo VALUES ('V4397', 'Cargo Aircraft', -66.4, 780, 4227.00, 432.00, '2025-02-19 14:32:08', 'Charlesfurt', 'Jessicaburgh', 'New Tina', 'Limited', 55.60843, 76.347137, 730.4, 30, '2025-02-19 08:22:08', 'Air', 'Dominguez and Sons', 'GDP', 'VS602740', 'C31223');
INSERT INTO vaccinedetails VALUES (1, 'Viral Vector', 'Sinovac', 'B14726', '2024-12-14', '2026-01-05', 50097, 4717, 10, 47170, 'VS113526', 'C62575');
INSERT INTO vaccinedetails VALUES (677, 'Inactivated', 'AstraZeneca', 'B38623', '2024-09-11', '2025-12-07', 74877, 5024, 1, 5024, 'VS504822', 'C72441');
INSERT INTO vaccinedetails VALUES (681, 'Viral Vector', 'BioNTech', 'B95283', '2024-11-04', '2026-04-07', 17747, 7707, 10, 77070, 'VS906145', 'C63415');
INSERT INTO vaccinedetails VALUES (158, 'Viral Vector', 'BioNTech', 'B90293', '2025-01-03', '2026-02-17', 62393, 8128, 10, 81280, 'VS271193', 'C22121');
INSERT INTO vaccinedetails VALUES (689, 'Inactivated', 'Novavax', 'B14296', '2024-11-24', '2026-12-21', 15005, 5885, 1, 5885, 'VS326481', 'C17412');
INSERT INTO vaccinedetails VALUES (29, 'mRNA', 'Novavax', 'B20281', '2024-10-15', '2025-12-15', 56731, 9884, 5, 49420, 'VS458136', 'C21719');
INSERT INTO vaccinedetails VALUES (836, 'Inactivated', 'BioNTech', 'B61343', '2024-09-18', '2026-12-11', 13033, 870, 5, 4350, 'VS817098', 'C76653');
INSERT INTO vaccinedetails VALUES (432, 'Inactivated', 'BioNTech', 'B55661', '2024-12-09', '2026-04-14', 11035, 3217, 1, 3217, 'VS586066', 'C47347');
INSERT INTO vaccinedetails VALUES (565, 'mRNA', 'BioNTech', 'B35311', '2024-09-03', '2025-09-15', 17476, 2147, 1, 2147, 'VS331186', 'C70184');
INSERT INTO vaccinedetails VALUES (850, 'Viral Vector', 'AstraZeneca', 'B11785', '2025-01-18', '2025-11-06', 77972, 5342, 10, 53420, 'VS458593', 'C74708');
INSERT INTO vaccinedetails VALUES (854, 'Viral Vector', 'Sinovac', 'B96716', '2025-01-06', '2026-12-29', 20029, 407, 5, 2035, 'VS111220', 'C95582');
INSERT INTO vaccinedetails VALUES (47, 'mRNA', 'BioNTech', 'B30494', '2024-12-22', '2026-11-17', 38683, 6808, 5, 34040, 'VS706874', 'C17800');
INSERT INTO vaccinedetails VALUES (185, 'Inactivated', 'Moderna', 'B90911', '2024-10-06', '2026-07-06', 45978, 4350, 1, 4350, 'VS807341', 'C84530');
INSERT INTO vaccinedetails VALUES (863, 'mRNA', 'AstraZeneca', 'B84339', '2024-10-19', '2026-02-01', 74729, 7256, 5, 36280, 'VS126297', 'C18060');
INSERT INTO vaccinedetails VALUES (451, 'Viral Vector', 'BioNTech', 'B26268', '2024-12-15', '2025-08-25', 99829, 7497, 5, 37485, 'VS891332', 'C41615');
INSERT INTO vaccinedetails VALUES (726, 'Inactivated', 'BioNTech', 'B21544', '2024-12-20', '2026-06-18', 23391, 4466, 1, 4466, 'VS713548', 'C30520');
INSERT INTO vaccinedetails VALUES (196, 'Protein Subunit', 'Moderna', 'B40465', '2024-09-05', '2026-10-17', 25661, 3557, 10, 35570, 'VS478361', 'C37076');
INSERT INTO vaccinedetails VALUES (590, 'mRNA', 'Sinovac', 'B43584', '2025-01-09', '2027-01-12', 34886, 1170, 10, 11700, 'VS307079', 'C12953');
INSERT INTO vaccinedetails VALUES (593, 'Protein Subunit', 'Sinovac', 'B77898', '2024-11-12', '2026-03-25', 74327, 6392, 10, 63920, 'VS692998', 'C22047');
INSERT INTO vaccinedetails VALUES (884, 'mRNA', 'Sinovac', 'B13094', '2024-11-12', '2027-01-27', 86972, 2219, 10, 22190, 'VS802392', 'C68958');
INSERT INTO vaccinedetails VALUES (93, 'Viral Vector', 'AstraZeneca', 'B48971', '2024-10-24', '2026-01-02', 9240, 2670, 10, 26700, 'VS328536', 'C32858');
INSERT INTO vaccinedetails VALUES (910, 'Inactivated', 'AstraZeneca', 'B56217', '2024-10-18', '2025-10-28', 66575, 7112, 10, 71120, 'VS256156', 'C33712');
INSERT INTO vaccinedetails VALUES (911, 'Inactivated', 'Sinovac', 'B91883', '2024-10-19', '2025-08-22', 69713, 4575, 5, 22875, 'VS262005', 'C11970');
INSERT INTO vaccinedetails VALUES (791, 'Viral Vector', 'Novavax', 'B39937', '2024-09-14', '2026-05-05', 13996, 1896, 1, 1896, 'VS272702', 'C16721');
INSERT INTO vaccinedetails VALUES (796, 'Inactivated', 'Sinovac', 'B47884', '2024-11-24', '2025-12-19', 53675, 2823, 1, 2823, 'VS602740', 'C31223');
INSERT INTO regulatoryandmaintenance VALUES (1, 'Overdue', '2025-02-05', '2025-03-02', 'Expired', '2024-11-12', '2025-04-30', 'Missing', 84.7, 'High Risk', 2, 'Escalated', 'Teresa Benson', '868-426-9972x25284', '+1-363-545-7828x013', '2025-02-16', '2025-03-10', 'Fail', 'None Required', 'Under Review', 'In Process', 'Hybrid', 'VS113526', 'V7868');
INSERT INTO regulatoryandmaintenance VALUES (677, 'Overdue', '2024-12-29', '2025-03-02', 'Due', '2024-11-22', '2025-08-10', 'Missing', 19.8, 'Low Risk', 4, 'Pending', 'Jacob Aguirre', '001-392-576-6450x61427', '931.374.1432x17697', '2025-01-27', '2025-03-08', 'Fail', 'Pending', 'Planned', 'Validated', 'Electronic', 'VS504822', 'V2120');
INSERT INTO regulatoryandmaintenance VALUES (681, 'Due', '2024-12-14', '2025-04-29', 'Valid', '2024-09-21', '2025-07-08', 'Partial', 2, 'High Risk', 5, 'Escalated', 'Savannah Haynes', '+1-968-258-1593x086', '(219)959-7627', '2025-01-25', '2025-03-17', 'Pass', 'Pending', 'Under Review', 'In Process', 'Manual', 'VS906145', 'V6213');
INSERT INTO regulatoryandmaintenance VALUES (158, 'Overdue', '2025-01-01', '2025-03-17', 'Valid', '2024-11-21', '2025-06-09', 'Missing', 27, 'High Risk', 0, 'Pending', 'Anne Mccoy', '+1-497-406-4207x79630', '001-538-235-4771x17532', '2025-02-12', '2025-03-01', 'Pass', 'None Required', 'Planned', 'Failed', 'Electronic', 'VS271193', 'V6332');
INSERT INTO regulatoryandmaintenance VALUES (689, 'Overdue', '2024-12-01', '2025-04-18', 'Expired', '2024-10-03', '2025-05-24', 'Partial', 45.9, 'High Risk', 3, 'Pending', 'David Hickman', '001-608-817-4957', '+1-781-809-0310x6587', '2025-01-22', '2025-03-05', 'Conditional', 'Completed', 'Under Review', 'Validated', 'Hybrid', 'VS326481', 'V3280');
INSERT INTO regulatoryandmaintenance VALUES (29, 'Overdue', '2025-02-03', '2025-02-24', 'Valid', '2025-01-25', '2025-03-26', 'Partial', 42.9, 'Medium Risk', 4, 'Resolved', 'Kevin Hall II', '+1-416-443-0075x39733', '001-984-678-3772x309', '2025-02-05', '2025-02-26', 'Fail', 'Pending', 'Implemented', 'Failed', 'Hybrid', 'VS458136', 'V8574');
INSERT INTO regulatoryandmaintenance VALUES (836, 'Due', '2025-01-27', '2025-03-05', 'Due', '2024-10-03', '2025-04-12', 'Partial', 22, 'High Risk', 4, 'Escalated', 'William Keller', '+1-589-695-9609x90800', '(510)255-2011', '2025-02-15', '2025-02-20', 'Pass', 'Pending', 'Under Review', 'Failed', 'Electronic', 'VS817098', 'V6144');
INSERT INTO regulatoryandmaintenance VALUES (432, 'Up to Date', '2025-02-10', '2025-02-22', 'Expired', '2024-10-22', '2025-06-30', 'Complete', 3.1, 'Low Risk', 0, 'Resolved', 'Miss Gina Mason DDS', '(257)267-1308', '(429)497-2928x03209', '2025-02-11', '2025-03-18', 'Pass', 'Completed', 'Under Review', 'In Process', 'Electronic', 'VS586066', 'V8588');
INSERT INTO regulatoryandmaintenance VALUES (565, 'Overdue', '2024-12-18', '2025-04-14', 'Valid', '2024-10-07', '2025-03-11', 'Missing', 58.5, 'High Risk', 2, 'Pending', 'Abigail Cantrell', '001-520-952-4202x0982', '+1-254-722-5005', '2025-02-07', '2025-03-04', 'Pass', 'Completed', 'Implemented', 'In Process', 'Hybrid', 'VS331186', 'V8587');
INSERT INTO regulatoryandmaintenance VALUES (850, 'Up to Date', '2025-02-17', '2025-03-28', 'Valid', '2024-11-22', '2025-04-10', 'Partial', 38.5, 'High Risk', 1, 'Pending', 'Brett Nelson', '001-447-568-2000x76397', '+1-483-722-0756x40140', '2025-02-16', '2025-03-03', 'Fail', 'Completed', 'Implemented', 'Failed', 'Hybrid', 'VS458593', 'V9408');
INSERT INTO regulatoryandmaintenance VALUES (854, 'Up to Date', '2025-01-28', '2025-04-23', 'Due', '2024-11-26', '2025-05-08', 'Partial', 16.9, 'High Risk', 1, 'Escalated', 'Kristi Jones', '739.926.3684x67551', '(496)660-1545', '2025-01-20', '2025-03-05', 'Conditional', 'Completed', 'Implemented', 'Validated', 'Manual', 'VS111220', 'V6062');
INSERT INTO regulatoryandmaintenance VALUES (47, 'Overdue', '2025-02-07', '2025-05-13', 'Due', '2024-12-16', '2025-03-03', 'Complete', 0.6, 'Medium Risk', 5, 'Pending', 'James Johnston', '954-715-7653x9564', '(343)636-3715x531', '2025-01-26', '2025-02-21', 'Pass', 'None Required', 'Under Review', 'Failed', 'Manual', 'VS706874', 'V2173');
INSERT INTO regulatoryandmaintenance VALUES (185, 'Up to Date', '2025-01-27', '2025-05-12', 'Expired', '2024-09-10', '2025-08-01', 'Partial', 83.7, 'Low Risk', 1, 'Pending', 'Nicholas Barrera', '461.931.9443x3324', '+1-882-935-0687x0004', '2025-02-14', '2025-02-23', 'Fail', 'Pending', 'Planned', 'In Process', 'Hybrid', 'VS807341', 'V6166');
INSERT INTO regulatoryandmaintenance VALUES (863, 'Up to Date', '2024-12-06', '2025-05-09', 'Expired', '2025-01-22', '2025-05-19', 'Missing', 67.9, 'Medium Risk', 0, 'Pending', 'Elizabeth Watkins', '680.923.2401', '001-348-786-1517x92971', '2025-01-28', '2025-03-08', 'Conditional', 'Pending', 'Under Review', 'Validated', 'Hybrid', 'VS126297', 'V1564');
INSERT INTO regulatoryandmaintenance VALUES (451, 'Overdue', '2025-01-17', '2025-05-20', 'Expired', '2024-09-10', '2025-07-10', 'Partial', 47.3, 'Medium Risk', 0, 'Pending', 'David Stephens', '001-804-261-4204x5095', '492-958-6109x80240', '2025-02-04', '2025-03-04', 'Pass', 'Completed', 'Planned', 'Failed', 'Manual', 'VS891332', 'V3166');
INSERT INTO regulatoryandmaintenance VALUES (726, 'Due', '2024-12-22', '2025-04-29', 'Expired', '2024-12-16', '2025-07-12', 'Missing', 46.9, 'Medium Risk', 0, 'Pending', 'Gary Jackson', '001-861-666-9323', '648-301-2199', '2025-02-14', '2025-03-11', 'Fail', 'Completed', 'Planned', 'Failed', 'Manual', 'VS713548', 'V5381');
INSERT INTO regulatoryandmaintenance VALUES (196, 'Overdue', '2025-01-17', '2025-03-03', 'Expired', '2024-12-30', '2025-04-15', 'Complete', 21.2, 'Medium Risk', 0, 'Escalated', 'Mrs. Melissa Shepard', '(835)994-6688', '(266)678-1708x18193', '2025-02-10', '2025-03-12', 'Pass', 'Completed', 'Planned', 'Validated', 'Manual', 'VS478361', 'V5756');
INSERT INTO regulatoryandmaintenance VALUES (590, 'Up to Date', '2024-12-11', '2025-05-18', 'Due', '2024-10-02', '2025-07-18', 'Complete', 3.8, 'Low Risk', 0, 'Resolved', 'Joseph Rogers', '776.873.4128x57244', '+1-659-972-9676x886', '2025-02-10', '2025-03-01', 'Fail', 'Pending', 'Under Review', 'Validated', 'Electronic', 'VS307079', 'V9802');
INSERT INTO regulatoryandmaintenance VALUES (593, 'Overdue', '2025-01-04', '2025-02-27', 'Expired', '2024-09-02', '2025-03-29', 'Partial', 29.5, 'Low Risk', 3, 'Pending', 'Kristy Paul', '+1-236-827-6901', '904-899-1660x441', '2025-01-20', '2025-03-04', 'Fail', 'Pending', 'Implemented', 'In Process', 'Hybrid', 'VS692998', 'V1011');
INSERT INTO regulatoryandmaintenance VALUES (884, 'Overdue', '2024-12-12', '2025-02-21', 'Valid', '2024-09-30', '2025-06-10', 'Complete', 73.7, 'Low Risk', 1, 'Resolved', 'Elizabeth Smith', '+1-550-266-8436x052', '3117986144', '2025-02-04', '2025-03-03', 'Conditional', 'Pending', 'Under Review', 'Validated', 'Electronic', 'VS802392', 'V9785');
INSERT INTO regulatoryandmaintenance VALUES (93, 'Overdue', '2025-01-09', '2025-02-25', 'Valid', '2024-09-30', '2025-04-25', 'Partial', 43.4, 'Medium Risk', 1, 'Escalated', 'Angela Thompson', '440.805.2766', '770.266.2025x894', '2025-02-19', '2025-02-20', 'Fail', 'Pending', 'Under Review', 'In Process', 'Electronic', 'VS328536', 'V8412');
INSERT INTO regulatoryandmaintenance VALUES (910, 'Overdue', '2024-11-30', '2025-04-10', 'Expired', '2024-10-27', '2025-02-25', 'Complete', 76.4, 'Low Risk', 4, 'Resolved', 'Donald Brown', '853.888.1837x1511', '733.543.2115x275', '2025-02-14', '2025-03-04', 'Conditional', 'Completed', 'Under Review', 'Validated', 'Electronic', 'VS256156', 'V3077');
INSERT INTO regulatoryandmaintenance VALUES (911, 'Up to Date', '2025-02-07', '2025-02-25', 'Due', '2024-11-14', '2025-05-03', 'Partial', 44.4, 'Low Risk', 1, 'Pending', 'Donna Wilson', '620.214.7580x5473', '787-837-7768', '2025-02-11', '2025-03-09', 'Conditional', 'Pending', 'Implemented', 'In Process', 'Electronic', 'VS262005', 'V3754');
INSERT INTO regulatoryandmaintenance VALUES (791, 'Overdue', '2025-02-09', '2025-05-20', 'Due', '2024-11-08', '2025-06-18', 'Complete', 65.7, 'High Risk', 5, 'Escalated', 'Joel Sullivan', '639-655-4286', '4916542089', '2025-02-01', '2025-02-20', 'Conditional', 'Completed', 'Implemented', 'Failed', 'Electronic', 'VS272702', 'V3496');
INSERT INTO regulatoryandmaintenance VALUES (796, 'Overdue', '2025-01-10', '2025-02-20', 'Due', '2024-08-30', '2025-04-13', 'Complete', 87.6, 'High Risk', 3, 'Escalated', 'Chase Chavez', '+1-812-568-9523x589', '+1-251-542-5050x92262', '2025-01-24', '2025-02-27', 'Conditional', 'None Required', 'Planned', 'Validated', 'Manual', 'VS602740', 'V4397');
INSERT INTO sensordata VALUES (1, -88.1, 4.4, -81.2, 4, -46.60, -89.00, 0.99, 12.9, 91.5, 'Normal', 'Normal', 'Malfunction', 5.19, 335, 0.32, 9, 0, 10, '2025-02-19 03:32:08', 'N/A', 'C62575', 'V7868');
INSERT INTO sensordata VALUES (677, -74.1, 3.6, -76.4, 5, -58.00, -90.70, 0.987, 25.3, 101.8, 'Malfunction', 'Triggered', 'Triggered', 8.93, 321, 0.12, 9, 2, 2, '2025-02-18 21:32:08', 'Temperature', 'C72441', 'V2120');
INSERT INTO sensordata VALUES (681, -65.1, 4.2, -87.6, 0, -57.80, -91.30, 0.819, 25.7, 93.2, 'Triggered', 'Normal', 'Malfunction', 7.22, 892, 1.18, 18, 1, 0, '2025-02-18 20:32:08', 'Temperature', 'C63415', 'V6213');
INSERT INTO sensordata VALUES (158, -78, 4.0, -88.2, 0, -54.70, -91.20, 0.962, 27.7, 92.8, 'Normal', 'Malfunction', 'Triggered', 7.92, 164, 0.16, 7, 1, 2, '2025-02-18 15:32:08', 'N/A', 'C22121', 'V6332');
INSERT INTO sensordata VALUES (689, -68.3, 3.7, -74.9, 2, -59.00, -93.50, 0.809, 29.9, 96, 'Normal', 'Normal', 'Triggered', 4.09, 685, 1.23, 16, 5, 9, '2025-02-18 18:32:08', 'GPS', 'C17412', 'V3280');
INSERT INTO sensordata VALUES (29, -83.7, 2.4, -79, 4, -57.90, -86.40, 0.873, 10.8, 102.7, 'Triggered', 'Malfunction', 'Triggered', 2.83, 746, 1.84, 13, 1, 5, '2025-02-19 01:32:08', 'Battery', 'C21719', 'V8574');
INSERT INTO sensordata VALUES (836, -87.8, 3.9, -74.4, 0, -50.50, -85.10, 0.881, 16.0, 93.6, 'Malfunction', 'Normal', 'Malfunction', 8.19, 380, 1.13, 3, 0, 0, '2025-02-19 02:32:08', 'N/A', 'C76653', 'V6144');
INSERT INTO sensordata VALUES (432, -81.2, 2.2, -75.3, 3, -52.10, -86.80, 0.944, 27.7, 104.2, 'Normal', 'Malfunction', 'Triggered', 8.69, 553, 1.96, 13, 2, 10, '2025-02-18 16:32:08', 'N/A', 'C47347', 'V8588');
INSERT INTO sensordata VALUES (565, -73.9, 4.6, -80.2, 6, -45.60, -85.40, 0.996, 10.4, 102.7, 'Malfunction', 'Malfunction', 'Normal', 5.50, 747, 1.02, 5, 4, 5, '2025-02-19 05:32:08', 'N/A', 'C70184', 'V8587');
INSERT INTO sensordata VALUES (850, -63.4, 3.0, -77.8, 10, -46.00, -89.40, 0.889, 15.5, 106.3, 'Normal', 'Malfunction', 'Triggered', 9.14, 115, 0.57, 12, 4, 2, '2025-02-18 08:32:08', 'GPS', 'C74708', 'V9408');
INSERT INTO sensordata VALUES (854, -65.3, 3.6, -82.5, 1, -40.80, -85.00, 0.824, 18.3, 108.9, 'Malfunction', 'Malfunction', 'Triggered', 1.01, 7, 1.67, 1, 4, 4, '2025-02-19 08:32:08', 'N/A', 'C95582', 'V6062');
INSERT INTO sensordata VALUES (47, -75.6, 4.1, -68.8, 6, -41.50, -90.80, 0.984, 22.4, 101.1, 'Triggered', 'Malfunction', 'Normal', 2.65, 452, 0.45, 11, 4, 9, '2025-02-19 03:32:08', 'Battery', 'C17800', 'V2173');
INSERT INTO sensordata VALUES (185, -84.8, 4.0, -71.1, 4, -46.70, -87.60, 0.881, 26.4, 106.8, 'Triggered', 'Normal', 'Malfunction', 0.77, 189, 0.1, 20, 1, 4, '2025-02-18 09:32:08', 'Security', 'C84530', 'V6166');
INSERT INTO sensordata VALUES (863, -74.7, 4.9, -86.6, 2, -49.00, -89.30, 0.851, 24.5, 103.9, 'Triggered', 'Normal', 'Normal', 4.65, 430, 1.1, 16, 1, 3, '2025-02-18 21:32:08', 'Battery', 'C18060', 'V1564');
INSERT INTO sensordata VALUES (451, -64.4, 4.5, -62.7, 2, -51.70, -87.20, 0.807, 15.4, 108.6, 'Triggered', 'Malfunction', 'Triggered', 8.45, 952, 1.04, 17, 2, 10, '2025-02-18 12:32:08', 'N/A', 'C41615', 'V3166');
INSERT INTO sensordata VALUES (726, -79.9, 2.5, -66.7, 8, -43.80, -89.50, 0.85, 22.0, 109.2, 'Normal', 'Malfunction', 'Normal', 9.93, 820, 1.09, 14, 3, 9, '2025-02-19 05:32:08', 'Temperature', 'C30520', 'V5381');
INSERT INTO sensordata VALUES (196, -61.9, 3.7, -83.4, 4, -41.10, -86.10, 0.908, 18.7, 103.3, 'Normal', 'Triggered', 'Triggered', 3.99, 344, 0, 19, 4, 1, '2025-02-18 15:32:08', 'N/A', 'C37076', 'V5756');
INSERT INTO sensordata VALUES (590, -68.3, 2.3, -87.7, 7, -53.90, -89.80, 0.921, 10.7, 106.8, 'Triggered', 'Malfunction', 'Malfunction', 9.73, 457, 1.94, 1, 5, 6, '2025-02-19 08:32:08', 'Security', 'C12953', 'V9802');
INSERT INTO sensordata VALUES (593, -84.8, 3.7, -82.9, 6, -52.60, -86.50, 0.816, 24.8, 105.2, 'Triggered', 'Normal', 'Malfunction', 3.36, 78, 1.21, 5, 2, 8, '2025-02-18 11:32:08', 'Security', 'C22047', 'V1011');
INSERT INTO sensordata VALUES (884, -86.8, 2.7, -67.9, 8, -40.20, -89.20, 0.943, 23.5, 100.9, 'Normal', 'Normal', 'Normal', 9.04, 23, 0.34, 10, 2, 4, '2025-02-19 07:32:08', 'Temperature', 'C68958', 'V9785');
INSERT INTO sensordata VALUES (93, -65.7, 3.9, -63.7, 10, -54.70, -91.30, 0.928, 17.5, 97.6, 'Normal', 'Triggered', 'Malfunction', 3.27, 960, 1.33, 13, 3, 1, '2025-02-18 09:32:08', 'N/A', 'C32858', 'V8412');
INSERT INTO sensordata VALUES (910, -88.4, 3.5, -76.9, 4, -46.20, -93.00, 0.816, 20.0, 106.3, 'Triggered', 'Malfunction', 'Normal', 4.33, 397, 0.45, 12, 4, 6, '2025-02-19 07:32:08', 'Temperature', 'C33712', 'V3077');
INSERT INTO sensordata VALUES (911, -64.9, 3.8, -73.1, 4, -55.90, -93.40, 0.883, 27.2, 102.7, 'Malfunction', 'Normal', 'Normal', 5.87, 560, 1.31, 19, 5, 10, '2025-02-19 01:32:08', 'N/A', 'C11970', 'V3754');
INSERT INTO sensordata VALUES (791, -77.1, 2.9, -70, 4, -52.30, -94.70, 0.814, 29.6, 106.4, 'Malfunction', 'Normal', 'Malfunction', 6.33, 145, 0.57, 8, 2, 7, '2025-02-18 23:32:08', 'N/A', 'C16721', 'V3496');
INSERT INTO sensordata VALUES (796, -69.1, 3.2, -76.4, 3, -50.20, -85.10, 0.813, 26.7, 100.6, 'Normal', 'Malfunction', 'Normal', 4.21, 677, 1.11, 12, 0, 9, '2025-02-18 23:32:08', 'Temperature', 'C31223', 'V4397');
