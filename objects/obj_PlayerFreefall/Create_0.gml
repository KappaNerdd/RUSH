drawAngle = 0;
vel = 0;
yspd = 0;
boostEnergy = 100;
full_Speed = 0;
rushMode = false;
ground = true;
jumping = false;
visXScale = 1;
face_Left = false;

instance_change(global.PlayerSelection[global.PlayerChar].players.speedStage.freeFall, true);
global.PlayerID = global.PlayerSelection[global.PlayerChar].players.speedStage.freeFall;
