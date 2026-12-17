//Make invisible at first and move actual object from view
image_alpha = 0;
x = -1000000;

//Change Some Global Shit
global.DisableHUD = false;
global.FreeFall = false;
global.Freeplay = true;
global.MIND = false;
global.Health = global.MaxHealth;
global.CustomMus = false
global.CustomMusic = noone;

//Change to Kappa & Lucifer if opening for the first time
if global.SelectedPlayer != 0 {
	global.PlayerChar = global.SelectedPlayer;
	global.Girly = scr_GetOtherChar()[global.PlayerChar].check.girly;
} else {
	global.SelectedPlayer = global.PlayerChar;
}

if global.SelectedPartner != 0 {
	global.PartnerChar = global.SelectedPartner;
} else {
	global.SelectedPartner = global.PartnerChar;
}

//Music
set_song_ingame(scr_GetCharSel()[global.PlayerChar].music.freeplay.main);
scr_BPMCreate(160);
scr_MusicTag();

//Mode Options
mode = [
	{ //Speed Stage
		name: "freeplay_Speed",
		desc: "freeplay_SpeedDesc",
		locked: false,
		icon: spr_SpeedStageIcon,
		nameIcon: spr_SpeedNorm,
	},
	
	{ //Action Stage
		name: "freeplay_Action",
		desc: "freeplay_ActionDesc",
		locked: true,
		icon: spr_ActionStageIcon,
		nameIcon: spr_ActionNorm,
	},
		
	{ //Special Stage
		name: "freeplay_Special",
		desc: "freeplay_SpecialDesc",
		locked: true,
		icon: spr_ActionStageIcon,
		nameIcon: spr_ActionNorm,
	},
	
	{ //Change Characters
		name: "freeplay_ChooseChar2",
		desc: "freeplay_ChooseChar2Desc",
		locked: false,
		icon: spr_ChangeCharIcon,
		nameIcon: spr_ChangeCharNorm,
	},
	
	{ //Boombox
		name: "title_Boombox",
		desc: "title_BoomboxDesc",
		locked: false,
		icon: spr_BoomboxIcon,
		nameIcon: spr_BoomboxNorm,
	},
	
	{ //Stickers
		name: "freeplay_Stickers",
		desc: "freeplay_StickersDesc",
		locked: false,
		icon: spr_StickersIcon,
		nameIcon: spr_StickersNorm,
	},
	
	{ //Options
		name: "title_Options",
		desc: "title_OptionsDesc",
		locked: false,
		icon: spr_OptionsIcon,
		nameIcon: spr_OptionsNorm,
	},
	
	{ //Leave
		name: "title_MainMenu",
		desc: "title_MainMenuDesc",
		locked: false,
		icon: spr_MainMenuIcon,
		nameIcon: spr_MainMenuNorm,
	},
]

modeChoice = 0;
modeChosen = false;
modeAngle = 720;
modeName = "freeplay_Speed";

//Rank Checking
ranks = [
	[spr_RankFNew, spr_RankFHead],
	[spr_RankDNew, spr_RankDHead],
	[spr_RankCNew, spr_RankCHead],
	[spr_RankBNew, spr_RankBHead],
	[spr_RankANew, spr_RankAHead],
	[spr_RankSNew, spr_RankSHead],
	[spr_RankPNew, spr_RankPHead],
]

sprays = [
	[spr_JSRSprayYellow, spr_JSRSprayHead, c_yellow],
	[spr_JSRSprayBlue, spr_JSRSprayS, c_aqua],
	[spr_JSRSprayRed, spr_JSRSprayPlus, c_red],
	[spr_JSRSprayGreen, spr_JSRSprayClouds, c_lime],
	[spr_JSRSprayBlack, spr_JSRSpraySpark, c_olive],
]

//Sonic Rush Spikes Animation
srSpikesFrames = 0;
srSpikesLimit = 20;
srSpikesX = -200;
srSpikesCol = scr_AltRGB();
srSpikesCol2 = scr_AltRGB("partner");

//MIND Animation
mindFrames = 0;
mindAnim = 1 / 12;
mindLimit = 3;

//Char Box Animation
boxFrames = 0;
boxAnim = 1 / 2;
boxLimit = sprite_get_number(scr_GetCharSel()[global.PlayerChar].ui.box);

//Lock Animation
lock = false;
lockAnim = 1 / 3;
lockFrames = 0;

//Rank Animation
rankFrames = 0;
rankAnim = 1 / 4;

//Extra Animation Shit
extraScale = global.BaseScale;
backTextX = global.BaseX;
otherBackTextX = -global.BaseX;
baseTextX = 384;
otherBaseTextX = -384;
backTextAlpha = 0;

menuX = 250;
menuY = -250;
menuAngle = -720;
iconScale = 0;
extraScale = 1;

levTime = 0;
levScore = 0;
levRing = 0;
levEnemy = 0;

//Char Positions & Angles
char1X = -500;
char1XAlt = 0;
char1Y = 216;
char1YAlt = 0;
char1Angle = -1;

char1HSpeed = random_range(-0.5, 0.5);
char1HAngle = random_range(-360, 360);
char1VSpeed = random_range(-0.5, 0.5);
char1VAngle = random_range(-360, 360);
char1RotSpeed = random_range(-0.05, 0.05);
char1RotOff = random_range(-360, 360);

char2X = 768 + 500;
char2XAlt = 0;
char2Y = 216;
char2YAlt = 0;
char2Angle = -1;

char2HSpeed = random_range(-0.5, 0.5);
char2HAngle = random_range(-360, 360);
char2VSpeed = random_range(-0.5, 0.5);
char2VAngle = random_range(-360, 360);
char2RotSpeed = random_range(-0.05, 0.05);
char2RotOff = random_range(-360, 360);

charGrav = 0.25;
charExtraY = 0;

//Checks
confirm = false;
confirmTimer = 90;

cancelled = false;
cancelTimer = 60;

changeChar = false;
changeCharTimer = 90;
changeCharAlpha = 0;
changeCharFrames = 0;

//Choosing
speedStaging = false;
speedLevel = false;

actionStage = false;
actionLevel = false;

chosenSStage = 0;
chosenSpeed = 1;

chosenAStage = 0;
chosenAction = 1;

levelChoice = false;
levelAlpha = 0;

generalAngle = 0;

//Moving
moveTimer = 1;
moveFrames = 15;

//Selection Animations
menuBallX = 384;
menuBallY = -200;
menuBallAngle = 0;
menuBallSpeed = 0.5;

//Chosen Mode Shit
modeX = 0;
modeY = 0;
modeScale = 1;

mode2X = 0;
mode2Y = 0;

//Naming Shit
nameX = 384;
nameY = -300;
nameAlpha = 0;

otherNameX = 0;
otherNameY = 0;

//Level Chosen
levelScaleX = 0;
levelScaleY = 13;
levelAlpha = 0;
levelWhiteAlpha = 0;
descScaleX = 0;

//Extra Bottom Shit
extraBottomY = 0;