-- Keep the default channel and area names consistent. Leave custom names alone.
UPDATE Project_Player34.Server_List SET Name = 'Killer Chicken'
WHERE ID = 4 AND BINARY Name = 'Gà Sát Thủ';
UPDATE Project_Player34.Server_List SET ZoneName = 'Killer Chicken'
WHERE ZoneId = 1001 AND BINARY ZoneName = 'Gà Sát Thủ';
UPDATE Project_Game34.AreaConfig SET AreaName = 'Killer Chicken'
WHERE AreaID = 1001 AND BINARY AreaName = 'Gà Sát Thủ';
UPDATE Project_Game34.AreaConfig SET AreaServer = 'Killer Chicken'
WHERE AreaID = 1001 AND BINARY AreaServer = 'Gà Sát Thủ';
