#region //Change Language Sprites
	global.ResultsText = [
		[spr_ResultsNew, spr_ResultsHead],
		[spr_ResultsNewESP, spr_ResultsHead],
	]

	global.RankText = [
		[spr_ResultsRankNew, spr_ResultsRankCheckHead],
		[spr_ResultsRankNewESP, spr_ResultsRankCheckHead],
	]
#endregion

#region ///-----Default Options-----///
	//Audio
	global.MASTER_VOL = 1;
	global.MUSIC_VOL = 1;
	global.SFX_VOL = 1;
	global.TEXT_VOL = 1;
	global.AMBIENCE_VOL = 1;
	global.UniquePauseTheme = false;
	global.Footstep = true;
	global.Invincible = 0;

	//Visual
	global.SimpleBackground = false;
	global.ScreenShake = true;
	global.ExtendCamera = true;
	global.SimplifyVFX = false;
	global.Particles = true;
	global.ConDisplay = false;
	global.Outline = true;
	global.Squash = true;

	//Misc
	global.Language = 1;
	global.TextSpd = 1;
	global.SongTag = true;
	global.ConRumble = true
	global.ConType = 0;
	global.FPSOn = false;
	global.Speedrun = false;
	
	//Display
	global.WindowSize = 1;
	global.FullScreen = false;
	global.VSync = false;
	
	global.WinX = 1538;
	global.WinY = 864;
	
	
	//Preferences
	global.FocusLoss = false;
	global.ColorCode = true;
	global.ChangeColor = 0;
	global.LifeIcon = 0;
	
	//Online
	global.DiscordRich = true;
	global.ShowGhost = true;

	//Controls
	global.ConDeadZone = 0.5;
	global.TrigDeadZone = 0.5;
	global.ControllerOnly = false;
	global.KeyboardP1 = false;
#endregion

#region ///-----Speed & Menu Controls-----///
	//Controls Keyboard
	global.LeftKeySpeed = vk_left;
	global.RightKeySpeed = vk_right;
	global.UpKeySpeed = vk_up;
	global.DownKeySpeed = vk_down;
	global.JumpKeySpeed = "Z";
	global.ActionKeySpeed = "X";
	global.Action1KeySpeed = "C";
	global.Action2KeySpeed = vk_space;
	global.Action3KeySpeed = "V";
	global.Action4KeySpeed = vk_lshift;
	global.PauseKeySpeed = vk_enter;
	global.SelectKeySpeed = vk_lcontrol;

	//Controls Controller
	global.LeftPadSpeed = gp_padl;
	global.RightPadSpeed = gp_padr;
	global.UpPadSpeed = gp_padu;
	global.DownPadSpeed = gp_padd;
	global.JumpButtonSpeed = gp_face1;
	global.ActionButtonSpeed = gp_face2;
	global.Action1ButtonSpeed = gp_face3;
	global.Action2ButtonSpeed = gp_shoulderr;
	global.Action3ButtonSpeed = gp_face4;
	global.Action4ButtonSpeed = gp_shoulderl;
	global.PauseButtonSpeed = gp_start;
	global.SelectButtonSpeed = gp_select;
#endregion

#region ///-----Action Controls-----///
	//Controls Keyboard
	global.LeftKeyAction = vk_left;
	global.RightKeyAction = vk_right;
	global.UpKeyAction = vk_up;
	global.DownKeyAction = vk_down;
	global.LightKeyAction = "X";
	global.MediumKeyAction = "C";
	global.HeavyKeyAction = "V";
	global.SpecialKeyAction = "Z";
	global.DashKeyAction = vk_space;
	global.SuperDashKeyAction = vk_lshift;
	global.ParryKeyAction = "G";
	global.ChargeKeyAction = "B";

	//Controls Controller
	global.LeftPadAction = gp_padl;
	global.RightPadAction = gp_padr;
	global.UpPadAction = gp_padu;
	global.DownPadAction = gp_padd;
	global.LightButtonAction = gp_face3;
	global.MediumButtonAction = gp_face4;
	global.HeavyButtonAction = gp_face2;
	global.SpecialButtonAction = gp_face1;
	global.DashButtonAction = gp_shoulderrb;
	global.SuperDashButtonAction = gp_shoulderr;
	global.ParryButtonAction = gp_shoulderl;
	global.ChargeButtonAction = gp_shoulderlb;
#endregion

#region ///-----Player Controllers-----///
	global.Player1Con = 0;
	global.Player2Con = 0;
	global.Player3Con = 0;
#endregion

#region ///-----File BS-----///
	if !directory_exists("saves") {
		directory_create("saves");
	}
	
	if !directory_exists("global") {
		directory_create("global");
	}
	
	if !directory_exists("options") {
		directory_create("options");
	}

	if !directory_exists("ghosts") {
		directory_create("ghosts");
	}
	
	if !directory_exists("replay") {
		directory_create("replay");
	}
	
	if !directory_exists("custom_boombox") {
		directory_create("custom_boombox");
	}
	
	var _work = working_directory + "custom_boombox/";
				
	var _file = file_text_open_write(_work + "PUT FOLDERS HERE.txt");
	file_text_close(_file);
				
	var _file2 = file_text_open_write(_work + "HOW TO ADD TRACKS.txt");
	file_text_write_string(_file2, 
	"1. Make your own folder in \"custom_boombox\"." +
	"\n2. Add in music files into that folder. (MUST be a \".OGG\" file.)" +
	"\n3. Press the \"reload\" button in-game while browsing the folders section of the Boombox." + 
	"\nOPTIONAL: If you want a custom album cover, add in a .PNG file (preferably at the resolution of 768x768) and name it \"album.png\"." +
	"\nExtra: If you want to have a custom track play during a Level, you need to beat whatever Level you want first, then select a track in the Custom Boombox, then choose \"BOOMBOX CUSTOM\" when selecting a Level. (Works with the Normal Boombox as well.)");
	file_text_close(_file2);
	
	if !directory_exists("screenshots") {
		directory_create("screenshots");
	}
	
	if !directory_exists("crash_logs") {
		directory_create("crash_logs");
	}
	
	if !directory_exists("custom_radios") {
		directory_create("custom_radios");
	}

	global.Replay = false;

	global.FileLimit = 7;

	//File Names
	global.MainDataFile = "ARMAINDATA";
	global.SpeedDataFile = "ARSPEEDDATA";
	global.ActionDataFile = "ARACTIONDATA";
	global.NoMindDataFile = "ARNOMINDDATA";
	global.PastMindDataFile = "ARPASTMINDDATA";
	
	global.OptionsDataFile = "AROPTIONSDATA";
	global.ControlsDataFile = "ARCONTROLSDATA";
	global.JukeboxDataFile = "ARJUKEBOXDATA";
	global.LanguageCreationFile = "LANGCHOSEN";
	
	scr_RenameFiles();

	//YOUR name (I really only added this just to see if I could with no help. Needless to say, it's pretty decent.)
	global.PlayerName = "";

	//Player Time
	global.PlayerTime = 0;
#endregion

#region ///-----Player Char BS-----///
	//Characters you were playing as (Partner characters will come in later) (Ok, I MAY have lied to myself) (Ok, I MAY have not lied to myself) (Ok, I MAY have lied again for now) (There's a good chance I WASN'T lying to myself)
	global.PlayerChar = 0;
	global.PlayerCostume = 0;

	global.PartnerChar = 0;
	global.PartnerCostume = 0;

	global.Partner2Char = -1;
	global.Partner2Costume = 0;
	
	global.PlayerDead = false;
	global.PartnerDead = false;
	
	global.Girly = false;
	global.MIND = false;
	
	global.PlayerID = noone;
	global.PartnerID = noone;
	
	global.SetPlayerID = noone;
	global.SetPartnerID = noone;
	
	global.Money = 0;
	global.Difficulty = 2;
#endregion

#region ///-----Title BS-----///
	global.TitleOpt = "";
	global.TitleSettings = 0;
#endregion

#region //Indicate you're playing from the Freeplay Menu
	global.Freeplay = false;
#endregion

#region //Character Select Shit (This makes it so much easier, holy fuck)
	#region //Old (Actually buns)
		/*global.PlayerSelection =
		[
			//Kappa (HEAD)
			[
				["name_Kappa", false, "name_Kap"], //Char Name (Name of your Character) && Girly 
		
				false, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let you choose to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdleHead, 9, scr_LocalText("name_Kap")], //MIND
				],
		
				[255, 255, 255], //RGB (Must be filled out)
		 
				[spr_PauseMenuBGBasic, 15, spr_MCursorHead], //Character Textbox (Optional: Sprite Strip)
		
				[obj_KappaHeadSpeed, obj_KappaFreeFall], //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardKappaHead, spr_LevelCardKappaHead, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardKappaHead, spr_LevelCardKappaHead, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayKappaHead, spr_FreeplayKappaHead, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameKappaHead, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					//Because of how I coded this in source, you'll have to interpret your character's stats
					17, //Char Age (Optional)
					19, //Acceleration (Max: 20)
					14, //Jump Height (Max: 20)
					13, //Weight (Max: 20)
					11, //Max Speed (Grab from your max_Speed variable)
					16, //Break Speed (Grab from your full_Speed variable)
					18,
				],
		
				[spr_BoostMeterKappaHead, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemKappaHead, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemKappaHeadRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeKappaHead, spr_LifeKappaHead, spr_StageCharKappaHead, spr_LifeKappaHead, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_KappaHeadBoost, spr_KappaHeadBoostSimple, spr_HeadStompingVFX, spr_HeadStompedVFX, spr_HeadSpeedBreakVFX, 1],
				[spr_KappaHeadTrickFinishVFX, 1],
		
				mus_FreeplayKMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Waitin, //Pause Theme (Ditto for Freeplay)
				"Waitin' (Freeplay Kappa Mvt.)",
		
				[mus_NextTime, mus_StandProud, mus_HonorarySonic, mus_HonorarySonic, mus_ImDoneHere], //Results Theme Tracks [shit, good, sick, perfect]
				["You'll Get 'em Next Time", "Stand Proud", "Honorary Sonic", "Honorary Sonic",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardKappaHead, spr_LevelCardKappaHead, 1], //Results Portrait
				["kappahead_icon", "kappahead_icon",],
				[spr_CheckpointHead, spr_RingHeadIcon, spr_RingKappaHandHead, spr_CharSelectKappaHeadIcon, spr_IntroQuoteKappa, 1],
			],
	
			//Kappa
			[
				["name_Kappa", false, "name_Kap"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				false, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let you choose to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Kap1"], //Normal
					[true, spr_KappaIdleHideki, 9, "cost_Kap2"], //Hideki
				],
		
				[010, 036, 203], //RGB (Must be filled out)
		
				[spr_KappaTextbox, 15, spr_MCursorKappa], //Character Textbox (Optional: Sprite Strip)
		
				[obj_KappaSpeed, obj_KappaFreeFall, rm_CharTutKappa], //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardKappaSet, spr_LevelCardKappaHead, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardKappaSet, spr_LevelCardKappaHead, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayKappaSet, spr_FreeplayKappaHead, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameKappa, spr_CharNameKappaHead, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					//Because of how I coded this in source, you'll have to interpret your character's stats
					17, //Char Age (Optional)
					19, //Acceleration (Max: 20)
					14, //Jump Height (Max: 20)
					13, //Weight (Max: 20)
					11, //Max Speed (Grab from your max_Speed variable)
					16, //Break Speed (Grab from your full_Speed variable)
					18,
				],
		
				[spr_BoostMeterKappa, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemKappa, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemKappaRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeKappaSet, spr_LifeKappaSetColor, spr_StageCharKappaSet, spr_LifeKappaHead, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_KappaBoost, spr_KappaBoostSimple, spr_KappaStompingVFX, spr_KappaStompedVFX, spr_KappaSpeedBreakVFX, 1],
				[spr_KappaTrickFinalVFX, 1],
		
				mus_FreeplayKMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Waitin, //Pause Theme (Ditto for Freeplay)
				"Waitin' (Freeplay Kappa Mvt.)",
		
				[mus_NextTime, mus_StandProud, mus_HonorarySonic, mus_HonorarySonic, mus_ImDoneHere], //Results Theme Tracks [shit, good, sick, perfect]
				["You'll Get 'em Next Time", "Stand Proud", "Honorary Sonic", "Honorary Sonic",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardKappaSet, spr_LevelCardKappaHead, 1], //Results Portrait
				["kappahead_icon", "kappa_icon", "kappahideki_icon",],
				[spr_CheckpointKappa, spr_RingKappaIcon, spr_RingKappaHand, spr_CharSelectKappaIcon, spr_IntroQuoteKappa, 1],
			],
		
			//Lucifer
			[
				["name_Lucifer", true, "name_Luci"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				false, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_LuciferIdle, 4, "cost_Luc1"], //Normal
				],
		
				[207, 041, 229], //RGB (Must be filled out)
		
				[spr_LuciferTextbox, 12, spr_MCursorLucifer], //Character Textbox (Optional: Sprite Strip)
		
				[obj_LuciferSpeed, obj_LuciferFreeFall, rm_CharTutLucifer], //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardLuciferSet, spr_LevelCardLuciferHead, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardLuciferSet, spr_LevelCardLuciferHead, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayLuciferSet, spr_FreeplayLuciferHead, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameLucifer, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					//Because of how I coded this in source, you'll have to interpret your character's stats
					17, //Char Age (Optional)
					17, //Acceleration (Max: 20)
					15, //Jump Height (Max: 20)
					13, //Weight (Max: 20)
					10, //Max Speed (Grab from your max_Speed variable)
					15, //Break Speed (Grab from your full_Speed variable)
					17,
				],
		
				[spr_BoostMeterLucifer, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLucifer, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLuciferRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeLuciferSet, spr_LifeLuciferSetColor, spr_StageCharKappaSet, spr_LifeLuciferHead, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_LuciferBoost, spr_LuciferBoostSimple, spr_LuciferStompingVFX, spr_LuciferStompedVFX, spr_LuciferSpeedBreakVFX, 1], //Boost [Normal, Simple, Frames]
				[spr_LuciferTrickFinalVFX, 1], //Final Trick VFX
		
				mus_FreeplayLuMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Waiting, //Pause Theme (Ditto for Freeplay)
				"Waiting (Freeplay Lucifer Mvt.)",
		
				[mus_BeenBetter, mus_YouStrong, mus_HonoraryBlaze, mus_HonoraryBlaze, mus_ItsDone], //Results Theme Tracks [shit, good, sick, perfect]
				["That Could've Been Better", "You Are Strong", "Honorary Blaze", "Honorary Blaze",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardLuciferSet, spr_LevelCardLuciferHead, 1], //Results Portrait
				["lucifer_icon", "lucifer_icon",],
				[spr_CheckpointLucifer, spr_RingLuciferIcon, spr_RingLuciferHand, spr_CharSelectLuciferIcon, spr_IntroQuoteLucifer, 1],
			],
	
			//Sarah
			[
				["name_Sarah", true, "name_Sar"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				false, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_SarahIdleRight, 7, "cost_Sar1"], //Normal
				],
		
				[064, 245, 255], //RGB (Must be filled out)
		
				[spr_SarahTextbox, 11, spr_MCursorSarah],
		
				[obj_SarahSpeed, obj_SarahFreeFall, rm_CharTutSarah], //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardSarahSet, spr_LevelCardSarahHead, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardSarahSet, spr_LevelCardSarahHead, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplaySarahSet, spr_FreeplaySarahHead, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameSarah, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					16, //Char Age (Optional) (Type string, "N/A", or anything else in a string if you don't want to disclose)
					16, //Acceleration (Max: 20)
					16, //Jump Height (Max: 20)
					11, //Weight (Max: 20)
					10, //Max Speed (Grab from your max_Speed variable)
					15, //Break Speed (Grab from your full_Speed variable)
					17,
				],
		
				[spr_BoostMeterSarah, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemSarah, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemSarahRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeSarah, spr_LifeSarahSetColor, spr_StageCharSarahSet, spr_LifeSarahHead, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_SarahBoost, spr_SarahBoostSimple, spr_SarahStompingVFX, spr_SarahStompedVFX, spr_SarahSpeedBreakVFX, 1],
				[spr_SarahTrickFinalVFX, 1],
		
				mus_FreeplaySMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_NoRush, //Pause Theme (Ditto for Freeplay)
				"No Rush (Freeplay Sarah Mvt.)",
		
				[mus_DidYourBest, mus_KnewYouHadIt, mus_HeartsAround, mus_HeartsAround, mus_YouDidIt], //Results Theme Tracks [shit, good, sick, perfect]
				["You Did Your Best", "I Knew You Had it in You", "Hearts All Around", "Hearts All Around",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardSarahSet, spr_LevelCardSarahHead, 1], //Results Portrait
				["sarah_icon", "sarah_icon",],
				[spr_CheckpointSarah, spr_RingSarahIcon, spr_RingSarahHand, spr_CharSelectSarahIcon, spr_IntroQuoteSarah, 1],
			],
	
			//Lone
			[
				["name_Alone", true, "name_Lone"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Lon1"], //Normal
				],
		
				[114, 070, 217], //RGB (Must be filled out)
		
				[spr_LoneTextbox, 42, spr_MCursorLone], //Character Textbox (Optional: Sprite Strip)
		
				obj_SarahSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardLoneSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardLoneSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplaySarahSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameLone, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					16, //Char Age (Optional)
					16,
					15,
					11,
					8,
					15,
					17,
				],
		
				[spr_BoostMeterLone, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLone, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLoneRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeLoneSet, spr_LifeLoneSetColor, spr_StageCharLoneSet, spr_LifeLoneSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_SarahBoost, spr_SarahBoostSimple, spr_LoneStompingVFX, spr_LuciferStompedVFX, spr_IvySpeedBreakVFX, 1],
				[spr_SarahTrickFinalVFX, 1],
		
				mus_FreeplayLMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Arpeggio, //Pause Theme (Ditto for Freeplay)
				"Arpeggio (Freeplay Lone Mvt.)",
		
				[mus_Diminuendo, mus_Allegro, mus_Crescendo, mus_Crescendo, mus_AlFine], //Results Theme Tracks [shit, good, sick, perfect]
				["Diminuendo", "Allegro", "Crescendo", "Crescendo",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardLoneSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointSarah, spr_RingLoneIcon, spr_RingLoneHand, spr_CharSelectLoneIcon, spr_IntroQuoteLone, 1],
			],
	
			//Brock
			[
				["name_Brock", false, "name_Bro"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Bro1"], //Normal
				],
		
				[220, 067, 030], //RGB (Must be filled out)
		
				[spr_BrockTextbox, 13, spr_MCursorBrock], //Character Textbox (Optional: Sprite Strip)
		
				obj_SarahSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardBrockSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardBrockSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplaySarahSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameSarah, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					19, //Char Age (Optional)
					16,
					15,
					11,
					8,
					14,
					16,
				],
		
				[spr_BoostMeterLone, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLone, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLoneRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeBrockSet, spr_LifeBrockSetColor, spr_StageCharBrockSet, spr_LifeBrockSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_KappaBoost, spr_KappaBoostSimple, spr_KappaStompingVFX, spr_KappaStompedVFX, spr_IvySpeedBreakVFX, 1],
				[spr_KappaTrickFinalVFX, 1],
		
				mus_FreeplayBMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Hajime, //Pause Theme (Ditto for Freeplay)
				"Hajime (Freeplay Brock Mvt.)",
		
				[mus_Knuckles, mus_KnewYouHadIt, mus_Fisticuffs, mus_Fisticuffs, mus_ImDoneHere], //Results Theme Tracks [shit, good, sick, perfect]
				["Held-Back", "I Knew You Had it in You", "Fisticuffs", "Fistcuffs",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardBrockSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointKappa, spr_RingKappaIcon, spr_RingKappaHand, spr_CharSelectBrockIcon, spr_IntroQuoteBrock, 1],
			],
	
			//Neegi
			[
				["name_Neegi", true, "name_Nee"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Nee1"], //Normal
				],
		
				[114, 000, 255], //RGB (Must be filled out)
		
				[spr_NeegiTextbox, 13, spr_MCursorNeegi], //Character Textbox (Optional: Sprite Strip)
		
				obj_SarahSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardNeegiSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardNeegiSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplaySarahSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameSarah, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					16, //Char Age (Optional)
					16,
					15,
					11,
					8,
					15,
					17,
				],
		
				[spr_BoostMeterLone, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLone, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLoneRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeNeegiSet, spr_LifeNeegiSetColor, spr_StageCharNeegiSet, spr_LifeNeegiSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_SarahBoost, spr_SarahBoostSimple, spr_SarahStompingVFX, spr_LuciferStompedVFX, spr_IvySpeedBreakVFX, 1],
				[spr_SarahTrickFinalVFX, 1],
		
				mus_FreeplayNMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_EurobeatCheck, //Pause Theme (Ditto for Freeplay)
				"Eurobeat Check (Freeplay Neegi Mvt.)",
		
				[mus_HijoDePuta, mus_KnewYouHadIt, mus_HonorWithin, mus_HonorWithin, mus_ImDoneHere], //Results Theme Tracks [shit, good, sick, perfect]
				["¡HIJO DE PUTA!", "I Knew You Had it in You", "Honor Within", "Honor Within",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardNeegiSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointSarah, spr_RingKappaIcon, spr_RingKappaHand, spr_CharSelectNeegiIcon, spr_IntroQuoteNeegi, 1],
			],
	
			//Cloee
			[
				["name_Cloee", true, "name_Clo"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Clo1"], //Normal
				],
		
				[255, 132, 025], //RGB (Must be filled out)
		
				[spr_CloeeTextbox, 10, spr_MCursorCloee],
		
				obj_SarahSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardCloeeSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardCloeeSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplaySarahSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameSarah, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					16, //Char Age (Optional)
					16,
					15,
					11,
					6,
					14,
					16,
				],
		
				[spr_BoostMeterCloee, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemCloee, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemCloeeRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeCloeeSet, spr_LifeCloeeSetColor, spr_StageCharCloeSet, spr_LifeCloeeSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_SarahBoost, spr_SarahBoostSimple, spr_SarahStompingVFX, spr_LuciferStompedVFX, spr_IvySpeedBreakVFX, 1],
				[spr_SarahTrickFinalVFX, 1],
		
				mus_FreeplayCMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_StarBright, //Pause Theme (Ditto for Freeplay)
				"Star-Bright (Freeplay Cloee Mvt.)",
		
				[mus_NotAllBad, mus_KnewYouHadIt, mus_HeartsAround, mus_HeartsAround, mus_YouDidIt], //Results Theme Tracks [shit, good, sick, perfect]
				["Not All Bad", "I Knew You Had it in You", "Hearts All Around", "Hearts All Around",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardCloeeSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointSarah, spr_RingCloeeIcon, spr_RingCloeeHand, spr_CharSelectCloeeIcon, spr_IntroQuoteCloee, 1],
			],
	
			//Akira
			[
				["name_Akira", false, "name_AK"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Aki1"], //Normal
				],
		
				[143, 000, 000], //RGB (Must be filled out)
		
				[spr_AkiraTextbox, 5, spr_MCursorAkira],
		
				obj_KappaSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardAkiraSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardAkiraSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayAkiraSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameAkira, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					17, //Char Age (Optional)
					16,
					15,
					11,
					11,
					16,
					18,
				],
		
				[spr_BoostMeterAkira, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemAkira, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemAkiraRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeAkiraSet, spr_LifeAkiraSetColor, spr_StageCharAkiraSet, spr_LifeAkiraSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_KappaBoost, spr_KappaBoostSimple, spr_KappaStompingVFX, spr_KappaStompedVFX, spr_IvySpeedBreakVFX, 1],
				[spr_KappaTrickFinalVFX, 1],
		
				mus_FreeplayAMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Flamerunner, //Pause Theme (Ditto for Freeplay)
				"Flamerunner (Freeplay Akira Mvt.)",
		
				[mus_Diminished, mus_Lighter, mus_LitUp2HOT, mus_LitUp2HOT, mus_Lit], //Results Theme Tracks [shit, good, sick, perfect]
				["Diminished", "Lighter", "Feelin' Nice", "Feelin' Nice",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardAkiraSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointKappa, spr_RingAkiraIcon, spr_RingAkiraHand, spr_CharSelectAkiraIcon, spr_IntroQuoteAkira, 1],
			],
	
			//Taylor
			[
				["name_Taylor", true, "name_TJ"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Tay1"], //Normal
				],
		
				[198, 025, 064], //RGB (Must be filled out)
		
				[spr_TaylorTextbox, 4, spr_MCursorTaylor],
		
				obj_SarahSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardTaylorSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardTaylorSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayTaylorSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameSarah, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					19, //Char Age (Optional)
					16,
					15,
					11,
					6,
					14,
					16,
				],
		
				[spr_BoostMeterLone, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLone, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLoneRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeTaylorSet, spr_LifeTaylorSetColor, spr_StageCharTaylorSet, spr_LifeTaylorSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_SarahBoost, spr_SarahBoostSimple, spr_SarahStompingVFX, spr_LuciferStompedVFX, spr_IvySpeedBreakVFX, 1],
				[spr_SarahTrickFinalVFX, 1],
		
				mus_FreeplayTMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Knuckleblaster, //Pause Theme (Ditto for Freeplay)
				"Knuckleblaster (Freeplay Taylor Mvt.)",
		
				[mus_HijoDePuta, mus_KnewYouHadIt, mus_FeelDaWind, mus_FeelDaWind, mus_YouDidIt], //Results Theme Tracks [shit, good, sick, perfect]
				["¡HIJO DE PUTA!", "I Knew You Had it in You", "Feel Da Wind", "Feel Da Wind",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardTaylorSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointSarah, spr_RingKappaIcon, spr_RingKappaHand, spr_CharSelectTaylorIcon, spr_IntroQuoteTaylor, 1],
			],
	
			//Ayana
			[
				["name_Ayana", true, "name_AA"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Aya1"], //Normal
				],
		
				[207, 046, 087], //RGB (Must be filled out)
		
				[spr_AyanaTextbox, 2, spr_MCursorAyana],
		
				obj_SarahSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardAyanaSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardAyanaSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayAyanaSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameSarah, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					19, //Char Age (Optional)
					16,
					15,
					11,
					6,
					15,
					17,
				],
		
				[spr_BoostMeterLone, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLone, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLoneRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeAyanaSet, spr_LifeAyanaSetColor, spr_StageCharAyanaSet, spr_LifeAyanaSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_SarahBoost, spr_SarahBoostSimple, spr_SarahStompingVFX, spr_LuciferStompedVFX, spr_IvySpeedBreakVFX, 1],
				[spr_SarahTrickFinalVFX, 1],
		
				mus_FreeplayAYMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Sharpshooter, //Pause Theme (Ditto for Freeplay)
				"Sharpshooter (Freeplay Ayana Mvt.)",
		
				[mus_HijoDePuta, mus_Playmate, mus_D4NG3R, mus_D4NG3R, mus_YouDidIt], //Results Theme Tracks [shit, good, sick, perfect]
				["¡HIJO DE PUTA!", "Playmate", "D 4 N G 3 R", "D 4 N G 3 R",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardAyanaSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointSarah, spr_RingKappaIcon, spr_RingKappaHand, spr_CharSelectAyanaIcon, spr_IntroQuoteAyana, 1],
			],
		
			//Roxxane
			[
				["name_Roxxane", true, "name_Rocks"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Rox1"], //Normal
				],
		
				[241, 139, 176], //RGB (Must be filled out)
		
				[spr_RoxxaneTextbox, 12, spr_MCursorRoxxane], //Character Textbox (Optional: Sprite Strip)
		
				obj_SarahSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardRoxxaneSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardRoxxaneSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplaySarahSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameRoxxane, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					18, //Char Age (Optional)
					16,
					15,
					11,
					6,
					15,
					17,
				],
		
				[spr_BoostMeterLone, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLone, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLoneRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeRoxxaneSet, spr_LifeRoxxaneSetColor, spr_StageCharRoxxaneSet, spr_LifeRoxxaneSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_SarahBoost, spr_SarahBoostSimple, spr_SarahStompingVFX, spr_KappaStompedVFX, spr_IvySpeedBreakVFX, 1], //Boost [Normal, Simple, Frames]
				[spr_SarahTrickFinalVFX, 1], //Final Trick VFX
		
				mus_FreeplayRXMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_PerraCulo, //Pause Theme (Ditto for Freeplay)
				"Perra-Culo (Freeplay Roxxane Mvt.)",
		
				[mus_HijoDePuta, mus_KnewYouHadIt, mus_JoderSi, mus_JoderSi, mus_PorFin], //Results Theme Tracks [shit, good, sick, perfect]
				["¡HIJO DE PUTA!", "I Knew You Had it in You", "¡JODER SÍ!", "¡JODER SÍ!",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardRoxxaneSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointSarah, spr_RingKappaIcon, spr_RingKappaHand, spr_CharSelectRoxxaneIcon, spr_IntroQuoteRoxxane, 1],
			],
	
			//Rush
			[
				["name_Rush", true, "name_Ru"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				false, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_RushIdle, 9, "cost_Rus1"], //Normal
				],
		
				[000, 200, 248], //RGB (Must be filled out)
		
				[spr_RushTextbox, 24, spr_MCursorRush], //Character Textbox (Optional: Sprite Strip)
		
				[obj_RushSpeed, obj_RushFreeFall, rm_CharTutRush], //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardRushSet, spr_LevelCardRushHead, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardRushSet, spr_LevelCardRushHead, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayRushSet, spr_FreeplayRushHead, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameRush, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					20, //Char Age (Optional)
					20,
					16,
					15,
					12,
					17,
					19,
				],
		
				[spr_BoostMeterRush, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemRush, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemRushRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeRushSet, spr_LifeRushSetColor, spr_StageCharRushSet, spr_LifeRushHead, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_RushBoost, spr_RushBoostSimple, spr_RushStompingVFX, spr_RushStompedVFX, spr_RushSpeedBreakVFX, 1], //Boost
				[spr_RushTrickFinalVFX, 1], //Final Trick VFX
		
				mus_FreeplayRMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_HurryUp, //Pause Theme (Ditto for Freeplay)
				"Hurry Up (Freeplay Rush Mvt.)", //Freeplay/Pause Theme Name (Must be a string, EX: "")
		
				[mus_KiddinMe, mus_NotBad, mus_TalkinAbout, mus_TalkinAbout, mus_Groovy], //Results Theme Tracks [shit, good, sick, perfect]
				["You Gotta be Kiddin' Me", "Ayy, Not Bad", "That's What I'm TALKIN' About!!", "That's What I'm TALKIN' About!!",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardRushSet, spr_LevelCardRushHead, 1], //Results Portrait
				["rush_icon", "rush_icon",],
				[spr_CheckpointRush, spr_RingRushIcon, spr_RingRushHand, spr_CharSelectRushIcon, spr_IntroQuoteRush, 1],
			],
	
			//Edge
			[
				["name_Edge", true, "name_Ed"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				true, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				false, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_KappaIdle, 9, "cost_Edg1"], //Normal
				],
		
				[046, 036, 052], //RGB (Must be filled out)
		
				[spr_EdgeTextbox, 12, spr_MCursorEdge], //Character Textbox (Optional: Sprite Strip)
		
				obj_RushSpeed, //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardEdgeSet, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardEdgeSet, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayRushSet, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameEdge, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					20, //Char Age (Optional)
					20,
					15,
					11,
					12,
					17,
					19,
				],
		
				[spr_BoostMeterLone, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemLone, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemLoneRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeEdgeSet, spr_LifeEdgeSetColor, spr_StageCharEdgeSet, spr_LifeEdgeSet, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_RushBoost, spr_RushBoostSimple, spr_KappaStompingVFX, spr_KappaStompedVFX, spr_IvySpeedBreakVFX, 1], //Boost
				[spr_RushTrickFinalVFX, 1], //Final Trick VFX
		
				mus_FreeplayEMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_BlackArms, //Pause Theme (Ditto for Freeplay)
				"Black-Arms (Freeplay Edge Mvt.)",
		
				[mus_BrokenChaos, mus_KnewYouHadIt, mus_HeartsAround, mus_HeartsAround, mus_Skrrrt], //Results Theme Tracks [shit, good, sick, perfect]
				["Broken Chaos", "I Knew You Had it in You", "Hearts All Around", "Hearts All Around",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardEdgeSet, 1], //Results Portrait
				["rush_icon", "rush_icon"],
				[spr_CheckpointRush, spr_RingKappaIcon, spr_RingKappaHand, spr_CharSelectEdgeIcon, spr_IntroQuoteEdge, 1],
			],
	
			//Ivy
			[
				["name_Ivy", false, "name_Ivy"], //Char Name (Name of your Character)
		
				true, //Char Playable (If false, your character will not appear in Character Select screen at all)
				false, //Char Locked (If true, your character will appear blacked out and won't be selectable)
				true, //Char Ask Girly (If true, Character Select will let the player you to have "Girly" remixes for certain tracks while playing this character)
		
				[ //Char Costumes (Must Have at least 1)
					[true, spr_IvyIdle, 11, "cost_Ivy1"], //Normal
				],
		
				[255, 189, 000], //RGB (Must be filled out)
		
				[spr_IvyTextbox, 8, spr_MCursorIvy], //Character Textbox (Optional: Sprite Strip)
		
				[obj_IvySpeed, obj_IvyFreeFall, rm_CharTutIvy], //SPEED STAGE Player Object
				obj_ActionPlayer, //ACTION STAGE Player Object
		
				[spr_LevelCardIvySet, spr_LevelCardIvyHead, 1], //SPEED STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_LevelCardIvySet, spr_LevelCardIvyHead, 1], //ACTION STAGE Level Portrait (Optional (Costumes): Sprite Strip)
				[spr_FreeplayIvySet, spr_FreeplayIvyHead, 1], //Freeplay Character Portrait (Optional (Costumes): Sprite Strip)
				[spr_CharNameIvy, 1], //Character Select/Freeplay Char Name (Optional (Animated): Sprite Strip)
		
				[ //Character Select Stats (SPEED STAGE)
					13, //Char Age (Optional)
					16,
					12,
					11,
					9,
					14,
					16,
				],
		
				[spr_BoostMeterIvy, 1], //Boost Meter (Sprite Strip)
				[spr_BoostEmblemIvy, 1], //Trick Particles/Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_BoostEmblemIvyRush, 1], //RUSH MODE Version of Boost Emblem (Optional (Animated): Sprite Strip)
				[spr_LifeIvySet, spr_LifeIvySetColor, spr_StageCharIvySet, spr_LifeIvyHead, 1], //Extra Life Icon/STAGE Char Icon (Optional (Costumes): Sprite Strip)
				[spr_IvyBoost, spr_IvyBoostSimple, spr_IvyStompingVFX, spr_IvyStompedVFX, spr_IvySpeedBreakVFX, 1], //Boost
				[spr_IvyTrickFinalVFX, 1], //Trick Icon that appears when you do a Rush Trick Finish (Optional (Animated): Sprite Strip)
		
				mus_FreeplayIMvt, //Freeplay Theme (Recommend 160 BPM, for consistancy with base tracks)
				mus_Holster, //Pause Theme (Ditto for Freeplay)
				"Holster (Freeplay Ivy Mvt.)", //Freeplay/Pause Theme Name (Must be a string, EX: "")
		
				[mus_ShotDown, mus_ArrightPardner, mus_JUSTICE, mus_JUSTICE, mus_GunSlinger], //Results Theme Tracks [shit, good, sick, perfect]
				["Shot Down", "It's Arright, Pardner", "JUSTICE", "JUSTICE",], //Results Theme Track Names (Must be a string, EX: "My Balls")
				["Kappa Nerd", "Kappa Nerd", "Kappa Nerd", "Kappa Nerd",], //Results Theme Track Composer(s) (Must be a string, EX: "Lord Beerus")
				[spr_LevelCardIvySet, spr_LevelCardIvyHead, 1], //Results Portrait
				["ivy_icon", "ivy_icon"], //Discord Character Icon
				[spr_CheckpointIvy, spr_RingIvyIcon, spr_RingIvyHand, spr_CharSelectIvyIcon, spr_IntroQuoteIvy, 1],
			],
		]; */
	#endregion
	
	#region //New (Fuckin' goated)
		global.PlayerSelection = [
			{ //Kappa
				naming: { //Character Names
					full: "name_Kappa", //Full name
					first: "name_Kap", //First name
					charID: "kappa", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: false, //Check if character is locked
					girly: false, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [010, 036, 203], //Main RGB colors
					alt: [010, 036, 203], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_KappaFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Rush-Style (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Kap1",
						discordIcon: "kappa_icon",
					},
					
					{ //Hideki
						locked: false,
						idleSpr: spr_KappaIdleHideki,
						name: "cost_Kap2",
						discordIcon: "kappahideki_icon",
					},
				],
				
				level: { //Stuff used for levels
					checkpoint: spr_CheckpointKappa, //Checkpoints
					goalRingIcon: spr_RingKappaIcon, //GOAL Ring icon
					goalRingHand: spr_RingKappaHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeKappaSet, //Base
						cheer: spr_LifeKappaSet, //Cheering
						hurt: spr_LifeKappaSet, //Taking damage
						low: spr_LifeKappaSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeKappaSet, //Starting animation
							loop: spr_LifeKappaSet, //Looping animation
							ending: spr_LifeKappaSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterKappaEmpty, spr_MeterKappaEmptyHead], //Actual gauge 1
						meter2: [spr_MeterKappa1st, spr_MeterKappa1stHead], //Actual gauge 2
						meter3: [spr_MeterKappa2nd, spr_MeterKappa2ndHead], //Actual gauge 3
						meter4: [spr_MeterKappa3rd, spr_MeterKappa3rdHead], //Actual gauge 4
						meter5: [spr_MeterKappaGold, spr_MeterKappaGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemKappa1st, spr_EmblemKappa1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemKappa2nd, spr_EmblemKappa2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemKappa3rd, spr_EmblemKappa3rdHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemKappaRush, spr_EmblemKappaRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_KappaTextbox, //Char textbox
					cursor: spr_MCursorKappa, //Char hand cursor
					charLogo: spr_CharNameKappa, //Char name logo
					charSelectLogo: spr_CharSelectKappaIcon, //Char select silhouette
					charQuote: spr_IntroQuoteKappa, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardKappaSet, //Idle
							cheer: spr_LevelCardKappaSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayKappaSet, //Base (no special interaction with other chars)
							
							pairs: { //This is gon' be some Max & Ruby-type-shit, also Sonic Advance 3
								"kappa_lucifer": { //Kappa & Lucifer
									piece: spr_FreeplayKappaSet, //Render
									duo: "duo_KL", //Duo Name
								},
								
								"lucifer_kappa": { //Lucifer & Kappa
									piece: spr_FreeplayKappaHead, //Render
									duo: "duo_LK", //Duo Name
								},
							},
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayKappaSet, //Idle
						cheer: spr_FreeplayKappaSet, //Cheer when level is chosen
						mind: spr_FreeplayKappaHead, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardKappaSet, //SPEED STAGE
						actionStage: spr_LevelCardKappaSet, //ACTION STAGE
						mind: spr_LevelCardKappaHead, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardKappaSet, //Waiting for rank
						shit: spr_LevelCardKappaSet, //Shit (F, D-Rank)
						good: spr_LevelCardKappaSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardKappaSet, //Sick (S-Rank)
						perfect: spr_LevelCardKappaSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayKMvt, //Main
						pause: mus_Waitin, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsK, //Before ranks
						shit: mus_ResultsKShit, //Shit (F, D-Rank)
						good: mus_ResultsKGood, //Good (C, B, A-Rank)
						sick: mus_ResultsKSick, //Sick (S-Rank)
						perfect: mus_ResultsKSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincK, //Invincibility
				},
			},
		
			{ //Kappa
				naming: { //Character Names
					full: "name_Kappa", //Full name
					first: "name_Kap", //First name
					charID: "kappa", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: false, //Check if character is locked
					girly: false, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [010, 036, 203], //Main RGB colors
					alt: [010, 036, 203], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_KappaFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Rush-Style (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Kap1",
						discordIcon: "kappa_icon",
					},
					
					{ //Hideki
						locked: false,
						idleSpr: spr_KappaIdleHideki,
						name: "cost_Kap2",
						discordIcon: "kappahideki_icon",
					},
				],
				
				level: { //Stuff used for levels
					checkpoint: spr_CheckpointKappa, //Checkpoints
					goalRingIcon: spr_RingKappaIcon, //GOAL Ring icon
					goalRingHand: spr_RingKappaHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeKappaSet, //Base
						cheer: spr_LifeKappaSet, //Cheering
						hurt: spr_LifeKappaSet, //Taking damage
						low: spr_LifeKappaSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeKappaSet, //Starting animation
							loop: spr_LifeKappaSet, //Looping animation
							ending: spr_LifeKappaSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterKappaEmpty, spr_MeterKappaEmptyHead], //Actual gauge 1
						meter2: [spr_MeterKappa1st, spr_MeterKappa1stHead], //Actual gauge 2
						meter3: [spr_MeterKappa2nd, spr_MeterKappa2ndHead], //Actual gauge 3
						meter4: [spr_MeterKappa3rd, spr_MeterKappa3rdHead], //Actual gauge 4
						meter5: [spr_MeterKappaGold, spr_MeterKappaGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemKappa1st, spr_EmblemKappa1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemKappa2nd, spr_EmblemKappa2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemKappa3rd, spr_EmblemKappa3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemKappa4th, spr_EmblemKappa4thHead], //Gauge emblem 4
						rushEmblem: [spr_EmblemKappaRush, spr_EmblemKappaRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_KappaTextbox, //Char textbox
					cursor: spr_MCursorKappa, //Char hand cursor
					charLogo: spr_CharNameKappa, //Char name logo
					charSelectLogo: spr_CharSelectKappaIcon, //Char select silhouette
					charQuote: spr_IntroQuoteKappa, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardKappaSet, //Idle
							cheer: spr_LevelCardKappaSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayKappaSet, //Base (no special interaction with other chars)
							
							pairs: { //This is gon' be some Max & Ruby-type-shit, also Sonic Advance 3
								"kappa_lucifer": { //Kappa & Lucifer
									piece: spr_FreeplayKappaSet, //Render
									duo: "duo_KL", //Duo Name
								},
								
								"lucifer_kappa": { //Lucifer & Kappa
									piece: spr_FreeplayKappaHead, //Render
									duo: "duo_LK", //Duo Name
								},
							},
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayKappaSet, //Idle
						cheer: spr_FreeplayKappaSet, //Cheer when level is chosen
						mind: spr_FreeplayKappaHead, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardKappaSet, //SPEED STAGE
						actionStage: spr_LevelCardKappaSet, //ACTION STAGE
						mind: spr_LevelCardKappaHead, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardKappaSet, //Waiting for rank
						shit: spr_LevelCardKappaSet, //Shit (F, D-Rank)
						good: spr_LevelCardKappaSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardKappaSet, //Sick (S-Rank)
						perfect: spr_LevelCardKappaSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayKMvt, //Main
						pause: mus_Waitin, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsK, //Before ranks
						shit: mus_ResultsKShit, //Shit (F, D-Rank)
						good: mus_ResultsKGood, //Good (C, B, A-Rank)
						sick: mus_ResultsKSick, //Sick (S-Rank)
						perfect: mus_ResultsKSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincK, //Invincibility
				},
			},
				
			{ //Lucifer
				naming: { //Character Names
					full: "name_Lucifer", //Full name
					first: "name_Luci", //First name
					charID: "lucifer", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: false, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutLucifer, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [207, 041, 229], //Main RGB colors
					alt: [207, 041, 229], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_LuciferSpeed, //Main SPEED STAGE object
						freeFall: obj_LuciferFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Rush-Style (Default)
						locked: false,
						idleSpr: spr_LuciferIdle,
						name: "cost_Luc1",
						discordIcon: "lucifer_icon",
					},
				],
				
				level: { //Stuff used for levels
					checkpoint: spr_CheckpointLucifer, //Checkpoints
					goalRingIcon: spr_RingLuciferIcon, //GOAL Ring icon
					goalRingHand: spr_RingLuciferHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeLuciferSet, //Base
						cheer: spr_LifeLuciferSet, //Cheering
						hurt: spr_LifeLuciferSet, //Taking damage
						low: spr_LifeLuciferSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeLuciferSet, //Starting animation
							loop: spr_LifeLuciferSet, //Looping animation
							ending: spr_LifeLuciferSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterLuciferEmpty, spr_MeterLuciferEmptyHead], //Actual gauge 1
						meter2: [spr_MeterLucifer1st, spr_MeterLucifer1stHead], //Actual gauge 2
						meter3: [spr_MeterLucifer2nd, spr_MeterLucifer2ndHead], //Actual gauge 3
						meter4: [spr_MeterLucifer3rd, spr_MeterLucifer3rdHead], //Actual gauge 4
						meter5: [spr_MeterLuciferGold, spr_MeterLuciferGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemLucifer1st, spr_EmblemLucifer1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemLucifer2nd, spr_EmblemLucifer2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemLucifer3rd, spr_EmblemLucifer3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemLucifer4th, spr_EmblemLucifer4thHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemLuciferRush, spr_EmblemLuciferRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_LuciferTextbox, //Char textbox
					cursor: spr_MCursorLucifer, //Char hand cursor
					charLogo: spr_CharNameLucifer, //Char name logo
					charSelectLogo: spr_CharSelectLuciferIcon, //Char select silhouette
					charQuote: spr_IntroQuoteLucifer, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardLuciferSet, //Idle
							cheer: spr_LevelCardLuciferSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayLuciferSet, //Base (no special interaction with other chars)
							
							pairs: { //This is gon' be some Max & Ruby-type-shit, also Sonic Advance 3
								"lucifer_kappa": { //Lucifer & Kappa
									piece: spr_FreeplayLuciferHead, //Render
									duo: "duo_LK", //Duo Name
								},
								
								"kappa_lucifer": { //Kappa & Lucifer
									piece: spr_FreeplayLuciferSet, //Render
									duo: "duo_KL", //Duo Name
								},
							},
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayLuciferSet, //Idle
						cheer: spr_FreeplayLuciferSet, //Cheer when level is chosen
						mind: spr_FreeplayLuciferHead, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardLuciferSet, //SPEED STAGE
						actionStage: spr_LevelCardLuciferSet, //ACTION STAGE
						mind: spr_LevelCardLuciferHead, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardLuciferSet, //Waiting for rank
						shit: spr_LevelCardLuciferSet, //Shit (F, D-Rank)
						good: spr_LevelCardLuciferSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardLuciferSet, //Sick (S-Rank)
						perfect: spr_LevelCardLuciferSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayLuMvt, //Main
						pause: mus_Waiting, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsLU, //Before ranks
						shit: mus_ResultsLUShit, //Shit (F, D-Rank)
						good: mus_ResultsLUGood, //Good (C, B, A-Rank)
						sick: mus_ResultsLUSick, //Sick (S-Rank)
						perfect: mus_ResultsLUSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincLU, //Invincibility
				},
			},
		
			{ //Sarah
				naming: { //Character Names
					full: "name_Sarah", //Full name
					first: "name_Sar", //First name
					charID: "sarah", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: false, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: true, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutSarah, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [064, 245, 255], //Main RGB colors
					alt: [255, 054, 144], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_SarahSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Heartache (Default)
						locked: false,
						idleSpr: spr_SarahIdleRight,
						name: "cost_Sar1",
						discordIcon: "sarah_icon",
					},
				],
				
				level: { //Stuff used for levels
					checkpoint: spr_CheckpointSarah, //Checkpoints
					goalRingIcon: spr_RingSarahIcon, //GOAL Ring icon
					goalRingHand: spr_RingSarahHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeSarah, //Base
						cheer: spr_LifeSarahCheer, //Cheering
						hurt: spr_LifeSarahHurt, //Taking damage
						low: spr_LifeSarahLow, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeSarahRush, //Starting animation
							loop: spr_LifeSarahRushLoop, //Looping animation
							ending: spr_LifeSarahRushEnd, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterSarahEmpty, spr_MeterSarahEmptyHead], //Actual gauge 1
						meter2: [spr_MeterSarah1st, spr_MeterSarah1stHead], //Actual gauge 2
						meter3: [spr_MeterSarah2nd, spr_MeterSarah2ndHead], //Actual gauge 3
						meter4: [spr_MeterSarah3rd, spr_MeterSarah3rdHead], //Actual gauge 4
						meter5: [spr_MeterSarahGold, spr_MeterSarahGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemSarah1st, spr_EmblemSarah1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemSarah2nd, spr_EmblemSarah2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemSarah3rd, spr_EmblemSarah3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemSarah4th, spr_EmblemSarah4thHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemSarahRush, spr_EmblemSarahRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_SarahTextbox, //Char textbox
					cursor: spr_MCursorSarah, //Char hand cursor
					charLogo: spr_CharNameSarah, //Char name logo
					charSelectLogo: spr_CharSelectSarahIcon, //Char select silhouette
					charQuote: spr_IntroQuoteSarah, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardSarahSet, //Idle
							cheer: spr_LevelCardSarahSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplaySarahSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplaySarahSet, //Idle
						cheer: spr_FreeplaySarahSet, //Cheer when level is chosen
						mind: spr_FreeplaySarahHead //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardSarahSet, //SPEED STAGE
						actionStage: spr_LevelCardSarahSet, //ACTION STAGE
						mind: spr_LevelCardSarahHead, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardSarahSet, //Waiting for rank
						shit: spr_LevelCardSarahSet, //Shit (F, D-Rank)
						good: spr_LevelCardSarahSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardSarahSet, //Sick (S-Rank)
						perfect: spr_LevelCardSarahSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplaySMvt, //Main
						pause: mus_NoRush, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsS, //Before ranks
						shit: mus_ResultsSShit, //Shit (F, D-Rank)
						good: mus_ResultsSGood, //Good (C, B, A-Rank)
						sick: mus_ResultsSSick, //Sick (S-Rank)
						perfect: mus_ResultsSSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincS, //Invincibility
				},
			},
				
			{ //Lone
				naming: { //Character Names
					full: "name_Alone", //Full name
					first: "name_Lone", //First name
					charID: "lone", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: true, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [114, 070, 217], //Main RGB colors
					alt: [114, 070, 217], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_SarahSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Bun-Bun (Default)
						locked: false,
						idleSpr: spr_SarahIdleRight,
						name: "cost_Lon1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingLoneIcon, //GOAL Ring icon
					goalRingHand: spr_RingLoneHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeLoneSet, //Base
						cheer: spr_LifeLoneSet, //Cheering
						hurt: spr_LifeLoneSet, //Taking damage
						low: spr_LifeLoneSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeLoneSet, //Starting animation
							loop: spr_LifeLoneSet, //Looping animation
							ending: spr_LifeLoneSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterLoneEmpty, spr_MeterLoneEmptyHead], //Actual gauge 1
						meter2: [spr_MeterLone1st, spr_MeterLone1stHead], //Actual gauge 2
						meter3: [spr_MeterLone2nd, spr_MeterLone2ndHead], //Actual gauge 3
						meter4: [spr_MeterLone3rd, spr_MeterLone3rdHead], //Actual gauge 4
						meter5: [spr_MeterLoneGold, spr_MeterLoneGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemLone1st, spr_EmblemLone1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemLone2nd, spr_EmblemLone2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemLone3rd, spr_EmblemLone3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemLone4th, spr_EmblemLone4thHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemLoneRush, spr_EmblemLoneRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_LoneTextbox, //Char textbox
					cursor: spr_MCursorLone, //Char hand cursor
					charLogo: spr_CharNameLone, //Char name logo
					charSelectLogo: spr_CharSelectLoneIcon, //Char select silhouette
					charQuote: spr_IntroQuoteLone, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardLoneSet, //Idle
							cheer: spr_LevelCardLoneSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplaySarahSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplaySarahSet, //Idle
						cheer: spr_FreeplaySarahSet, //Cheer when level is chosen
						mind: spr_FreeplaySarahHead //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardLoneSet, //SPEED STAGE
						actionStage: spr_LevelCardLoneSet, //ACTION STAGE
						mind: spr_LevelCardLoneSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardLoneSet, //Waiting for rank
						shit: spr_LevelCardLoneSet, //Shit (F, D-Rank)
						good: spr_LevelCardLoneSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardLoneSet, //Sick (S-Rank)
						perfect: spr_LevelCardLoneSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayLMvt, //Main
						pause: mus_Arpeggio, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsL, //Before ranks
						shit: mus_ResultsLShit, //Shit (F, D-Rank)
						good: mus_ResultsLGood, //Good (C, B, A-Rank)
						sick: mus_ResultsLSick, //Sick (S-Rank)
						perfect: mus_ResultsLSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincL, //Invincibility
				},
			},
				
			{ //Brock
				naming: { //Character Names
					full: "name_Brock", //Full name
					first: "name_Bro", //First name
					charID: "brock", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: true, //Check if character is locked
					girly: false, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [220, 067, 030], //Main RGB colors
					alt: [220, 067, 030], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Ja-Orange (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Bro1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingLoneIcon, //GOAL Ring icon
					goalRingHand: spr_RingLoneHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeBrockSet, //Base
						cheer: spr_LifeBrockSet, //Cheering
						hurt: spr_LifeBrockSet, //Taking damage
						low: spr_LifeBrockSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeBrockSet, //Starting animation
							loop: spr_LifeBrockSet, //Looping animation
							ending: spr_LifeBrockSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter: spr_MeterLone1st, //Actual gauge
						emblem: spr_EmblemLone1st, //Gauge emblem
						rushEmblem: spr_EmblemLoneRush, //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_BrockTextbox, //Char textbox
					cursor: spr_MCursorBrock, //Char hand cursor
					charLogo: spr_CharNameLone, //Char name logo
					charSelectLogo: spr_CharSelectBrockIcon, //Char select silhouette
					charQuote: spr_IntroQuoteBrock, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardBrockSet, //Idle
							cheer: spr_LevelCardBrockSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplaySarahSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplaySarahSet, //Idle
						cheer: spr_FreeplaySarahSet, //Cheer when level is chosen
						mind: spr_FreeplaySarahSet, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardBrockSet, //SPEED STAGE
						actionStage: spr_LevelCardBrockSet, //ACTION STAGE
						mind: spr_LevelCardBrockSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardBrockSet, //Waiting for rank
						shit: spr_LevelCardBrockSet, //Shit (F, D-Rank)
						good: spr_LevelCardBrockSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardBrockSet, //Sick (S-Rank)
						perfect: spr_LevelCardBrockSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayBMvt, //Main
						pause: mus_Hajime, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsL, //Before ranks
						shit: mus_ResultsBShit, //Shit (F, D-Rank)
						good: mus_ResultsLGood, //Good (C, B, A-Rank)
						sick: mus_ResultsBSick, //Sick (S-Rank)
						perfect: mus_ResultsBSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincB, //Invincibility
				},
			},
				
			{ //Neegi
				naming: { //Character Names
					full: "name_Neegi", //Full name
					first: "name_Nee", //First name
					charID: "neegi", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: true, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [114, 000, 255], //Main RGB colors
					alt: [114, 000, 255], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Heartache (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Nee1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingLoneIcon, //GOAL Ring icon
					goalRingHand: spr_RingLoneHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeNeegiSet, //Base
						cheer: spr_LifeNeegiSet, //Cheering
						hurt: spr_LifeNeegiSet, //Taking damage
						low: spr_LifeNeegiSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeNeegiSet, //Starting animation
							loop: spr_LifeNeegiSet, //Looping animation
							ending: spr_LifeNeegiSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter: spr_MeterLone1st, //Actual gauge
						emblem: spr_EmblemLone1st, //Gauge emblem
						rushEmblem: spr_EmblemLoneRush, //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_NeegiTextbox, //Char textbox
					cursor: spr_MCursorNeegi, //Char hand cursor
					charLogo: spr_CharNameLone, //Char name logo
					charSelectLogo: spr_CharSelectNeegiIcon, //Char select silhouette
					charQuote: spr_IntroQuoteNeegi, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardNeegiSet, //Idle
							cheer: spr_LevelCardNeegiSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplaySarahSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplaySarahSet, //Idle
						cheer: spr_FreeplaySarahSet, //Cheer when level is chosen
						mind: spr_FreeplaySarahSet, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardNeegiSet, //SPEED STAGE
						actionStage: spr_LevelCardNeegiSet, //ACTION STAGE
						mind: spr_LevelCardNeegiSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardNeegiSet, //Waiting for rank
						shit: spr_LevelCardNeegiSet, //Shit (F, D-Rank)
						good: spr_LevelCardNeegiSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardNeegiSet, //Sick (S-Rank)
						perfect: spr_LevelCardNeegiSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayNMvt, //Main
						pause: mus_EurobeatCheck, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsL, //Before ranks
						shit: mus_ResultsBShit, //Shit (F, D-Rank)
						good: mus_ResultsLGood, //Good (C, B, A-Rank)
						sick: mus_ResultsNSick, //Sick (S-Rank)
						perfect: mus_ResultsNSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincN, //Invincibility
				},
			},
				
			{ //Cloee
				naming: { //Character Names
					full: "name_Cloee", //Full name
					first: "name_Clo", //First name
					charID: "cloee", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: true, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [255, 132, 025], //Main RGB colors
					alt: [255, 132, 025], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Daisy-Bell (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Clo1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingCloeeIcon, //GOAL Ring icon
					goalRingHand: spr_RingCloeeHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeCloeeSet, //Base
						cheer: spr_LifeCloeeSet, //Cheering
						hurt: spr_LifeCloeeSet, //Taking damage
						low: spr_LifeCloeeSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeCloeeSet, //Starting animation
							loop: spr_LifeCloeeSet, //Looping animation
							ending: spr_LifeCloeeSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterCloeeEmpty, spr_MeterCloeeEmptyHead], //Actual gauge 1
						meter2: [spr_MeterCloee1st, spr_MeterCloee1stHead], //Actual gauge 2
						meter3: [spr_MeterCloee2nd, spr_MeterCloee2ndHead], //Actual gauge 3
						meter4: [spr_MeterCloee3rd, spr_MeterCloee3rdHead], //Actual gauge 4
						meter5: [spr_MeterCloeeGold, spr_MeterCloeeGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemCloee1st, spr_EmblemCloee1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemCloee2nd, spr_EmblemCloee2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemCloee3rd, spr_EmblemCloee3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemCloee4th, spr_EmblemCloee4thHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemCloeeRush, spr_EmblemCloeeRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_CloeeTextbox, //Char textbox
					cursor: spr_MCursorCloee, //Char hand cursor
					charLogo: spr_CharNameLone, //Char name logo
					charSelectLogo: spr_CharSelectCloeeIcon, //Char select silhouette
					charQuote: spr_IntroQuoteCloee, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardCloeeSet, //Idle
							cheer: spr_LevelCardCloeeSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplaySarahSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplaySarahSet, //Idle
						cheer: spr_FreeplaySarahSet, //Cheer when level is chosen
						mind: spr_FreeplaySarahSet, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardCloeeSet, //SPEED STAGE
						actionStage: spr_LevelCardCloeeSet, //ACTION STAGE
						mind: spr_LevelCardCloeeSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardCloeeSet, //Waiting for rank
						shit: spr_LevelCardCloeeSet, //Shit (F, D-Rank)
						good: spr_LevelCardCloeeSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardCloeeSet, //Sick (S-Rank)
						perfect: spr_LevelCardCloeeSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayCMvt, //Main
						pause: mus_StarBright, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsL, //Before ranks
						shit: mus_ResultsCShit, //Shit (F, D-Rank)
						good: mus_ResultsLGood, //Good (C, B, A-Rank)
						sick: mus_ResultsNSick, //Sick (S-Rank)
						perfect: mus_ResultsNSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincC, //Invincibility
				},
			},
				
			{ //Akira
				naming: { //Character Names
					full: "name_Akira", //Full name
					first: "name_AK", //First name
					charID: "akira", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: false, //Check if character is locked
					girly: false, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [143, 000, 000], //Main RGB colors
					alt: [143, 000, 000], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //UZI-Style (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Aki1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingAkiraIcon, //GOAL Ring icon
					goalRingHand: spr_RingAkiraHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeAkiraSet, //Base
						cheer: spr_LifeAkiraSet, //Cheering
						hurt: spr_LifeAkiraSet, //Taking damage
						low: spr_LifeAkiraSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeAkiraSet, //Starting animation
							loop: spr_LifeAkiraSet, //Looping animation
							ending: spr_LifeAkiraSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterAkiraEmpty, spr_MeterAkiraEmptyHead], //Actual gauge 1
						meter2: [spr_MeterAkira1st, spr_MeterAkira1stHead], //Actual gauge 2
						meter3: [spr_MeterAkira2nd, spr_MeterAkira2ndHead], //Actual gauge 3
						meter4: [spr_MeterAkira3rd, spr_MeterAkira3rdHead], //Actual gauge 4
						meter5: [spr_MeterAkiraGold, spr_MeterAkiraGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemAkira1st, spr_EmblemAkira1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemAkira2nd, spr_EmblemAkira2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemAkira3rd, spr_EmblemAkira3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemAkira4th, spr_EmblemAkira4thHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemAkiraRush, spr_EmblemAkiraRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_AkiraTextbox, //Char textbox
					cursor: spr_MCursorAkira, //Char hand cursor
					charLogo: spr_CharNameAkira, //Char name logo
					charSelectLogo: spr_CharSelectAkiraIcon, //Char select silhouette
					charQuote: spr_IntroQuoteAkira, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardAkiraSet, //Idle
							cheer: spr_LevelCardAkiraSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayAkiraSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayAkiraSet, //Idle
						cheer: spr_FreeplayAkiraSet, //Cheer when level is chosen
						mind: spr_FreeplayAkiraSet, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardAkiraSet, //SPEED STAGE
						actionStage: spr_LevelCardAkiraSet, //ACTION STAGE
						mind: spr_LevelCardAkiraSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardAkiraSet, //Waiting for rank
						shit: spr_LevelCardAkiraSet, //Shit (F, D-Rank)
						good: spr_LevelCardAkiraSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardAkiraSet, //Sick (S-Rank)
						perfect: spr_LevelCardAkiraSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayAMvt, //Main
						pause: mus_Flamerunner, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsA, //Before ranks
						shit: mus_ResultsAShit, //Shit (F, D-Rank)
						good: mus_ResultsAGood, //Good (C, B, A-Rank)
						sick: mus_ResultsASick, //Sick (S-Rank)
						perfect: mus_ResultsASick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincA, //Invincibility
				},
			},
				
			{ //Taylor
				naming: { //Character Names
					full: "name_Taylor", //Full name
					first: "name_TJ", //First name
					charID: "taylor", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: true, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: true, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [198, 025, 064], //Main RGB colors
					alt: [198, 025, 064], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //UZI-Style (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Tay1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingAkiraIcon, //GOAL Ring icon
					goalRingHand: spr_RingAkiraHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeTaylorSet, //Base
						cheer: spr_LifeTaylorSet, //Cheering
						hurt: spr_LifeTaylorSet, //Taking damage
						low: spr_LifeTaylorSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeTaylorSet, //Starting animation
							loop: spr_LifeTaylorSet, //Looping animation
							ending: spr_LifeTaylorSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter: spr_MeterAkiraEmpty, //Actual gauge
						emblem: spr_EmblemAkira1st, //Gauge emblem
						rushEmblem: spr_EmblemAkiraRush, //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_TaylorTextbox, //Char textbox
					cursor: spr_MCursorTaylor, //Char hand cursor
					charLogo: spr_CharNameAkira, //Char name logo
					charSelectLogo: spr_CharSelectTaylorIcon, //Char select silhouette
					charQuote: spr_IntroQuoteTaylor, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardTaylorSet, //Idle
							cheer: spr_LevelCardTaylorSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayTaylorSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayTaylorSet, //Idle
						cheer: spr_FreeplayTaylorSet, //Cheer when level is chosen
						mind: spr_FreeplayTaylorSet, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardTaylorSet, //SPEED STAGE
						actionStage: spr_LevelCardTaylorSet, //ACTION STAGE
						mind: spr_LevelCardTaylorSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardTaylorSet, //Waiting for rank
						shit: spr_LevelCardTaylorSet, //Shit (F, D-Rank)
						good: spr_LevelCardTaylorSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardTaylorSet, //Sick (S-Rank)
						perfect: spr_LevelCardTaylorSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayTMvt, //Main
						pause: mus_Knuckleblaster, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsA, //Before ranks
						shit: mus_ResultsAShit, //Shit (F, D-Rank)
						good: mus_ResultsAGood, //Good (C, B, A-Rank)
						sick: mus_ResultsTSick, //Sick (S-Rank)
						perfect: mus_ResultsTSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincT, //Invincibility
				},
			},
				
			{ //Ayana
				naming: { //Character Names
					full: "name_Ayana", //Full name
					first: "name_AA", //First name
					charID: "ayana", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: true, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [207, 046, 087], //Main RGB colors
					alt: [207, 046, 087], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //UZI-Style (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Aya1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingAkiraIcon, //GOAL Ring icon
					goalRingHand: spr_RingAkiraHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeAyanaSet, //Base
						cheer: spr_LifeAyanaSet, //Cheering
						hurt: spr_LifeAyanaSet, //Taking damage
						low: spr_LifeAyanaSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeAyanaSet, //Starting animation
							loop: spr_LifeAyanaSet, //Looping animation
							ending: spr_LifeAyanaSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter: spr_MeterAkiraEmpty, //Actual gauge
						emblem: spr_EmblemAkira1st, //Gauge emblem
						rushEmblem: spr_EmblemAkiraRush, //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_AyanaTextbox, //Char textbox
					cursor: spr_MCursorAyana, //Char hand cursor
					charLogo: spr_CharNameAkira, //Char name logo
					charSelectLogo: spr_CharSelectAyanaIcon, //Char select silhouette
					charQuote: spr_IntroQuoteAyana, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardAyanaSet, //Idle
							cheer: spr_LevelCardAyanaSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayAyanaSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayAyanaSet, //Idle
						cheer: spr_FreeplayAyanaSet, //Cheer when level is chosen
						mind: spr_FreeplayAyanaSet, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardAyanaSet, //SPEED STAGE
						actionStage: spr_LevelCardAyanaSet, //ACTION STAGE
						mind: spr_LevelCardAyanaSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardAyanaSet, //Waiting for rank
						shit: spr_LevelCardAyanaSet, //Shit (F, D-Rank)
						good: spr_LevelCardAyanaSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardAyanaSet, //Sick (S-Rank)
						perfect: spr_LevelCardAyanaSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayAYMvt, //Main
						pause: mus_Sharpshooter, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsA, //Before ranks
						shit: mus_ResultsAShit, //Shit (F, D-Rank)
						good: mus_ResultsAYShit, //Good (C, B, A-Rank)
						sick: mus_ResultsAYSick, //Sick (S-Rank)
						perfect: mus_ResultsAYSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincAY, //Invincibility
				},
			},
				
			{ //Roxxane
				naming: { //Character Names
					full: "name_Roxxane", //Full name
					first: "name_Rocks", //First name
					charID: "roxxane", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: true, //Check if character is locked
					girly: true, //Check if character is a girl (for GIRLY mixes)
					askGirly: false, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
					leftFace: false, //Check if the character uses separate sprites for looking left (this is specifically for character-swapping, since left-facers and non-left-facers use different systems)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutKappa, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [241, 139, 176], //Main RGB colors
					alt: [241, 139, 176], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_KappaSpeed, //Main SPEED STAGE object
						freeFall: obj_SarahFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //UZI-Style (Default)
						locked: false,
						idleSpr: spr_KappaIdle,
						name: "cost_Rox1",
						discordIcon: "kappa_icon",
					},
				],
				
				level: { //Stuff used for levels
					goalRingIcon: spr_RingAkiraIcon, //GOAL Ring icon
					goalRingHand: spr_RingAkiraHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeRoxxaneSet, //Base
						cheer: spr_LifeRoxxaneSet, //Cheering
						hurt: spr_LifeRoxxaneSet, //Taking damage
						low: spr_LifeRoxxaneSet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeRoxxaneSet, //Starting animation
							loop: spr_LifeRoxxaneSet, //Looping animation
							ending: spr_LifeRoxxaneSet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter: spr_MeterAkiraEmpty, //Actual gauge
						emblem: spr_EmblemAkira1st, //Gauge emblem
						rushEmblem: spr_EmblemAkiraRush, //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_RoxxaneTextbox, //Char textbox
					cursor: spr_MCursorRoxxane, //Char hand cursor
					charLogo: spr_CharNameRoxxane, //Char name logo
					charSelectLogo: spr_CharSelectRoxxaneIcon, //Char select silhouette
					charQuote: spr_IntroQuoteRoxxane, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardRoxxaneSet, //Idle
							cheer: spr_LevelCardRoxxaneSet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayAyanaSet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayAyanaSet, //Idle
						cheer: spr_FreeplayAyanaSet, //Cheer when level is chosen
						mind: spr_FreeplayAyanaSet, //MIND Version
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardRoxxaneSet, //SPEED STAGE
						actionStage: spr_LevelCardRoxxaneSet, //ACTION STAGE
						mind: spr_LevelCardRoxxaneSet, //MIND
					},
					
					resultsScreen: {
						pre: spr_LevelCardRoxxaneSet, //Waiting for rank
						shit: spr_LevelCardRoxxaneSet, //Shit (F, D-Rank)
						good: spr_LevelCardRoxxaneSet, //Good (C, B, A-Rank)
						sick: spr_LevelCardRoxxaneSet, //Sick (S-Rank)
						perfect: spr_LevelCardRoxxaneSet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayRXMvt, //Main
						pause: mus_PerraCulo, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsRX, //Before ranks
						shit: mus_ResultsRXShit, //Shit (F, D-Rank)
						good: mus_ResultsAYShit, //Good (C, B, A-Rank)
						sick: mus_ResultsRXSick, //Sick (S-Rank)
						perfect: mus_ResultsRXSick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincRX, //Invincibility
				},
			},
		]
		
		global.ExtraSelection = [
			{ //Ivy
				naming: { //Character Names
					full: "name_Ivy", //Full name
					first: "name_Ivy", //First name
					charID: "ivy", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: false, //Check if character is locked
					girly: false, //Check if character is a girl (for GIRLY mixes)
					askGirly: true, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutIvy, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [255, 189, 000], //Main RGB colors
					alt: [255, 189, 000], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_IvySpeed, //Main SPEED STAGE object
						freeFall: obj_IvyFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Rush-Style (Default)
						locked: false,
						idleSpr: spr_IvyIdle,
						name: "cost_Ivy1",
						discordIcon: "ivy_icon",
					},
				],
				
				level: { //Stuff used for levels
					checkpoint: spr_CheckpointIvy, //Checkpoints
					goalRingIcon: spr_RingIvyIcon, //GOAL Ring icon
					goalRingHand: spr_RingIvyHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeIvySet, //Base
						cheer: spr_LifeIvySet, //Cheering
						hurt: spr_LifeIvySet, //Taking damage
						low: spr_LifeIvySet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeIvySet, //Starting animation
							loop: spr_LifeIvySet, //Looping animation
							ending: spr_LifeIvySet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterIvyEmpty, spr_MeterIvyEmptyHead], //Actual gauge 1
						meter2: [spr_MeterIvy1st, spr_MeterIvy1stHead], //Actual gauge 2
						meter3: [spr_MeterIvy2nd, spr_MeterIvy2ndHead], //Actual gauge 3
						meter4: [spr_MeterIvy3rd, spr_MeterIvy3rdHead], //Actual gauge 4
						meter5: [spr_MeterIvyGold, spr_MeterIvyGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemIvy1st, spr_EmblemIvy1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemIvy2nd, spr_EmblemIvy2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemIvy3rd, spr_EmblemIvy3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemIvy4th, spr_EmblemIvy4thHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemIvyRush, spr_EmblemIvyRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_IvyTextbox, //Char textbox
					cursor: spr_MCursorIvy, //Char hand cursor
					charLogo: spr_CharNameIvy, //Char name logo
					charSelectLogo: spr_CharSelectIvyIcon, //Char select silhouette
					charQuote: spr_IntroQuoteIvy, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardIvySet, //Idle
							cheer: spr_LevelCardIvySet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayIvySet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayIvySet, //Idle
						cheer: spr_FreeplayIvySet, //Cheer when level is chosen
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardIvySet, //SPEED STAGE
						actionStage: spr_LevelCardIvySet, //ACTION STAGE
					},
					
					resultsScreen: {
						pre: spr_LevelCardIvySet, //Waiting for rank
						shit: spr_LevelCardIvySet, //Shit (F, D-Rank)
						good: spr_LevelCardIvySet, //Good (C, B, A-Rank)
						sick: spr_LevelCardIvySet, //Sick (S-Rank)
						perfect: spr_LevelCardIvySet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayIMvt, //Main
						pause: mus_Holster, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsI, //Before ranks
						shit: mus_ResultsIShit, //Shit (F, D-Rank)
						good: mus_ResultsIGood, //Good (C, B, A-Rank)
						sick: mus_ResultsISick, //Sick (S-Rank)
						perfect: mus_ResultsISick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincI, //Invincibility
				},
			},
				
			{ //Ivy
				naming: { //Character Names
					full: "name_Ivy", //Full name
					first: "name_Ivy", //First name
					charID: "ivy", //ID for shit
				},
				
				check: { //Multiple Checks for the character
					playable: true, //Check if character is playable
					locked: false, //Check if character is locked
					girly: false, //Check if character is a girl (for GIRLY mixes)
					askGirly: true, //Check if the character can be asked to have GIRLY mixes or not (overides the "girly" tag)
				},
				
				rooms: { //Character-specific rooms
					tut: rm_CharTutIvy, //Tutorial Room
				},
				
				col: { //RGB color values
					main: [255, 189, 000], //Main RGB colors
					alt: [255, 189, 000], //Alt RGB colors
				},
				
				players: { //Player Objects
					speedStage: { //SPEED STAGE Objects
						main: obj_IvySpeed, //Main SPEED STAGE object
						freeFall: obj_IvyFreeFall, //Free-Fall SPEED STAGE object
					},
					
					actionStage: { //ACTION STAGE Objects
						main: obj_ActionPlayer, //Main ACTION STAGE object
					},
				},
				
				costume: [ //Player Costumes
					{ //Rush-Style (Default)
						locked: false,
						idleSpr: spr_IvyIdle,
						name: "cost_Ivy1",
						discordIcon: "ivy_icon",
					},
				],
				
				level: { //Stuff used for levels
					checkpoint: spr_CheckpointIvy, //Checkpoints
					goalRingIcon: spr_RingIvyIcon, //GOAL Ring icon
					goalRingHand: spr_RingIvyHand, //GOAL Ring Hands
				},
				
				hud: { //General HUD Shit (Usually for STAGES)
					life: { //Extra Life Icon
						normal: spr_LifeIvySet, //Base
						cheer: spr_LifeIvySet, //Cheering
						hurt: spr_LifeIvySet, //Taking damage
						low: spr_LifeIvySet, //Low health (usually less than 3 bars of health)
						
						rush: { //While in RUSH Mode
							start: spr_LifeIvySet, //Starting animation
							loop: spr_LifeIvySet, //Looping animation
							ending: spr_LifeIvySet, //Ending animation
						},
					},
					
					boost: { //TENSION Gauge sprites
						meter1: [spr_MeterIvyEmpty, spr_MeterIvyEmptyHead], //Actual gauge 1
						meter2: [spr_MeterIvy1st, spr_MeterIvy1stHead], //Actual gauge 2
						meter3: [spr_MeterIvy2nd, spr_MeterIvy2ndHead], //Actual gauge 3
						meter4: [spr_MeterIvy3rd, spr_MeterIvy3rdHead], //Actual gauge 4
						meter5: [spr_MeterIvyGold, spr_MeterIvyGoldHead], //Actual gauge 5
						emblem1: [spr_EmblemIvy1st, spr_EmblemIvy1stHead], //Gauge emblem 1
						emblem2: [spr_EmblemIvy2nd, spr_EmblemIvy2ndHead], //Gauge emblem 2
						emblem3: [spr_EmblemIvy3rd, spr_EmblemIvy3rdHead], //Gauge emblem 3
						emblem4: [spr_EmblemIvy4th, spr_EmblemIvy4thHead], //Gauge emblem 3
						rushEmblem: [spr_EmblemIvyRush, spr_EmblemIvyRushHead], //RUSH version of emblem (also used as Trinkets)
					},
				},
				
				ui: { //General UI shit (Usually outside of STAGES)
					box: spr_IvyTextbox, //Char textbox
					cursor: spr_MCursorIvy, //Char hand cursor
					charLogo: spr_CharNameIvy, //Char name logo
					charSelectLogo: spr_CharSelectIvyIcon, //Char select silhouette
					charQuote: spr_IntroQuoteIvy, //STAGE Quote
				},
				
				renders: { //Hand-Drawn renders
					charSelect: { //Character select
						list: { //In the actual running
							idle: spr_LevelCardIvySet, //Idle
							cheer: spr_LevelCardIvySet, //Cheer when chosen
						},
						
						chosen: { //Extra renders when characters are chosen
							base: spr_FreeplayIvySet, //Base (no special interaction with other chars)
						},
					},
					
					freeplay: { //Freeplay
						idle: spr_FreeplayIvySet, //Idle
						cheer: spr_FreeplayIvySet, //Cheer when level is chosen
					},
					
					introCard: { //STAGE intro card
						speedStage: spr_LevelCardIvySet, //SPEED STAGE
						actionStage: spr_LevelCardIvySet, //ACTION STAGE
					},
					
					resultsScreen: {
						pre: spr_LevelCardIvySet, //Waiting for rank
						shit: spr_LevelCardIvySet, //Shit (F, D-Rank)
						good: spr_LevelCardIvySet, //Good (C, B, A-Rank)
						sick: spr_LevelCardIvySet, //Sick (S-Rank)
						perfect: spr_LevelCardIvySet, //Perfect (P-Rank)
					},
				},
				
				music: { //Unique music
					freeplay: { //Freeplay
						main: mus_FreeplayIMvt, //Main
						pause: mus_Holster, //Alt/Pause ver.
					},
					
					results: { //Results Screen
						pre: mus_ResultsI, //Before ranks
						shit: mus_ResultsIShit, //Shit (F, D-Rank)
						good: mus_ResultsIGood, //Good (C, B, A-Rank)
						sick: mus_ResultsISick, //Sick (S-Rank)
						perfect: mus_ResultsISick, //Perfect (P-Rank)
					},
					
					invincibility: mus_InvincI, //Invincibility
				},
			},
		]
	#endregion

	global.SelectedPlayer = 0;
	global.SelectedPartner = 0;
	
	global.SelectedCostume = 0;
	global.SelectedPartCost = 0;

	global.ChooseCostume = false;
	
	global.ExtraChar = false;
	global.ExtraPart = false;
	
	global.SetExtraChar = false;
	global.SetExtraPart = false;
	
	global.PlayerNum = array_length(global.PlayerSelection);
	global.ExtraNum = array_length(global.ExtraSelection);
	
	global.CostumeNum = array_length(global.PlayerSelection[global.PlayerChar].costume);
	global.ExtraCostNum = array_length(global.ExtraSelection[global.PlayerChar].costume);
#endregion

#region ///-----RGB Shit-----///
	scr_CreateRBG();
	
	global.ColorBase = [
		[c_white, "col_White"],
		[c_ltgray, "col_LightGray"],
		[c_gray, "col_Gray"],
		[c_dkgray, "col_DarkGray"],
		[c_black, "col_Black"],
		[c_maroon, "col_Maroon"],
		[c_red, "col_Red"],
		[c_orange, "col_Orange"],
		[c_yellow, "col_Yellow"],
		[c_lime, "col_Lime"],
		[c_olive, "col_Olive"],
		[c_green, "col_Green"],
		[c_aqua, "col_Aqua"],
		[c_teal, "col_Teal"],
		[c_blue, "col_Blue"],
		[c_navy, "col_Navy"],
		[c_purple, "col_Purple"],
		[c_fuchsia, "col_Magenta"],
		[global.Colors.KAPPA, "name_Kap"],
		[global.Colors.LUCIFER, "name_Luci"],
		[global.Colors.SARAH, "name_Sar"],
		[global.Colors.SARAHALT, "name_Sar"],
		[global.Colors.LONE, "name_Lone"],
		[global.Colors.BROCK, "name_Bro"],
		[global.Colors.NEEGI, "name_Nee"],
		[global.Colors.CLOEE, "name_Clo"],
		[global.Colors.AKIRA, "name_AK"],
		[global.Colors.TAYLOR, "name_TJ"],
		[global.Colors.AYANA, "name_AA"],
		[global.Colors.ROXXANE, "name_Rocks"],
		[global.Colors.RUSH, "name_Ru"],
		[global.Colors.EDGE, "name_Ed"],
		[global.Colors.EDGEALT, "name_Ed"],
		[global.Colors.IVY, "name_Ivy"],
	]
#endregion

#region ///-----Dying BS-----///
	global.Health = 1000000;
	global.MaxHealth = 1000000;
	global.PHealth = 1000000;
	global.PMaxHealth = 1000000;

	global.DeathCountdown = 120;
	global.GameOverCountdown = 180;

	//Player extra lives
	global.PlayerExtraLives = 2;
	global.CollectedLives = 0;
	
	global.Death = false;

	global.RespawnX = 0;
	global.RespawnY = 0;
#endregion

#region //Bruh
	x = -10000;
	depth = -1000;
	image_speed = 0.5;
	global.ForceLine = 0;
	langCheck = 0;
	global.BaseX = 0;
	global.BaseScale = 0;
	global.BaseSpikes = 0;
	//show_debug_overlay(true);
#endregion

#region //Extra shit for the sake of initialization
	global.Opacity = 0;
	global.ThunderCountdown = 300;
	
	global.DisableHUD = false;
	global.PermaHideHUD = false;
#endregion

#region ///-----Jukebox-----///
	global.Jukebox = false;
	global.JukeCheck = false;
	
	global.JukeboxLoop = false;
	global.JukeboxShuffle = false;
	global.JukeBoxChoice = 0;
	global.CustomJukeChoice = 0;
	
	global.NormTrack = noone;
	global.CustTrack = noone;
	
	global.CustomID = 0;
	
	global.JukeOptions = [
		{
			loop: false,
			shuffle: false,
		}
	]
	
	global.NewJukes = [
		
	]
	
	global.JukeboxPlaylist = [
		{ //MIND 'N' BODY
			mus: mus_MindnBody,
			name: "mus_MindBody",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 120,
		},
			
		{ //MINDWAVE
			mus: mus_MINDWAVE,
			name: "mus_MINDWAVE",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 90,
		},
			
		{ //MINDWAVE (Allegro)
			mus: mus_MINDWAVE_A,
			name: "mus_MINDWAVEA",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 90,
		},
		
		{ //DISCONNECTED
			mus: mus_DISCONNECTED,
			name: "mus_Dis",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 70,
		},
		
		{ //MIND
			mus: mus_MyMind,
			name: "mus_Mind",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 103,
		},
		
		{ //MIND (Girly Mix)
			mus: mus_MyMindGirly,
			name: "mus_MindG",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 103,
		},
		
		{ //DISTURBIN' THE MIND
			mus: mus_DisturbingMind,
			name: "mus_Dist",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		
		{ //DISTURBIN' THE MIND (Allegro)
			mus: mus_DisturbingMindAllegro,
			name: "mus_DistAllegro",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		
		{ //DISTURBIN' THE MIND (Girly Mix)
			mus: mus_DisturbingMindGirly,
			name: "mus_DistG",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		
		{ //DISTURBIN' THE MIND (Allegro) (Girly Mix)
			mus: mus_DisturbingMindGirlyAllegro,
			name: "mus_DistGAllegro",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		

		{ //C'est La Vie
			mus: mus_CestLaVie,
			name: "mus_Cest",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 140,
		},
		
		{ //Round 'N' Round
			mus: mus_RoundNRound_Full,
			name: "mus_RoundN",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		
		{ //Wrap It Up (K. Mvt.)
			mus: mus_WrapItUpK,
			name: "mus_WrapK",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		
		{ //Wrap It Up (L. Mvt.)
			mus: mus_WrapItUpL,
			name: "mus_WrapL",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		
		{ //Funk 'N' Rush
			mus: mus_FunknRushNew,
			name: "mus_Funk",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 140,
		},
		
		{ //Unwind a Bit, Yeah?
			mus: mus_UnwindaBit,
			name: "mus_Unwind",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 83,
		},
		
		{ //Backstreet Newgrounds
			mus: mus_Backstreet,
			name: "mus_Backstreet",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 90,
		},
		
		
		{ //Waitin' (Freeplay K. Mvt.)
			mus: mus_FreeplayKMvt,
			name: "mus_FreeK",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Waiting (Freeplay LU. Mvt.)
			mus: mus_FreeplayLuMvt,
			name: "mus_FreeLU",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //No Rush (Freeplay S. Mvt.)
			mus: mus_FreeplaySMvt,
			name: "mus_FreeS",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Arpeggio (Freeplay L. Mvt.)
			mus: mus_FreeplayLMvt,
			name: "mus_FreeL",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Fightin' Glove (Freeplay B. Mvt.)
			mus: mus_FreeplayBMvt,
			name: "mus_FreeB",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Slidin' (Freeplay N. Mvt.)
			mus: mus_FreeplayNMvt,
			name: "mus_FreeN",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Star-Bright (Freeplay C. Mvt.)
			mus: mus_FreeplayCMvt,
			name: "mus_FreeC",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Flamerunner (Freeplay A. Mvt.)
			mus: mus_FreeplayAMvt,
			name: "mus_FreeA",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Knuckleblaster (Freeplay T. Mvt.)
			mus: mus_FreeplayTMvt,
			name: "mus_FreeT",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Sharpshooter (Freeplay AY. Mvt.)
			mus: mus_FreeplayAYMvt,
			name: "mus_FreeAY",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Guadaña (Freeplay RX. Mvt.)
			mus: mus_FreeplayRXMvt,
			name: "mus_FreeRX",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Holster (Freeplay I. Mvt.)
			mus: mus_FreeplayIMvt,
			name: "mus_FreeI",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
			
			
		{ //You'll Get 'em Next Time (Results K. SHIT)
			mus: mus_ResultsKShit,
			name: "mus_NextTime",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 120,
		},
		
		{ //Stand Proud (Results K. GOOD)
			mus: mus_ResultsKGood,
			name: "mus_Stand",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Honorary Sonic (Results K. SICK)
			mus: mus_ResultsKSick,
			name: "mus_Sonic",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 165,
		},
		
		
		{ //That Could've Been Better (Results LU. SHIT)
			mus: mus_ResultsLUShit,
			name: "mus_BeenBetter",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 120,
		},
		
		{ //You're Strong (Results LU. GOOD)
			mus: mus_ResultsLUGood,
			name: "mus_YouStrong",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		{ //Honorary Blaze (Results LU. SICK)
			mus: mus_ResultsLUSick,
			name: "mus_Blaze",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 140,
		},
	
	
		{ //You Did Your Best (Results S. SHIT)
			mus: mus_ResultsSShit,
			name: "mus_YourBest",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 120,
		},
		
		{ //I Knew You Had it in You (Results S. GOOD)
			mus: mus_ResultsSGood,
			name: "mus_InYou",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 120,
		},
		
		{ //Hearts All Around (Results S. SICK)
			mus: mus_ResultsSSick,
			name: "mus_Hearts",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
		
		
		{ //Shot Down (Results I. SHIT)
			mus: mus_ResultsIShit,
			name: "mus_ShotDown",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 60,
		},
		
		{ //It's Arright, Pardner (Results I. GOOD)
			mus: mus_ResultsIGood,
			name: "mus_Pardner",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 120,
		},
		
		{ //JUSTICE (Results I. SICK)
			mus: mus_ResultsISick,
			name: "mus_JUSTICE",
			cred: "comp_Nerd",
			album: spr_AlbumPlaceholder,
			albumName: "Place",
			locked: false,
			bpm: 160,
		},
	]
	
	global.CustomJukeboxPlaylist = [];
#endregion

#region ///-----Radio-----///
	global.RadioChoice = 0;
	global.RadioCustChoice = 0;
	global.CustomRadioShow = true;
	
	global.RadioStations = [];
	global.CustomRadios = [];
#endregion

#region ///-----Options BS-----///
	global.optionsData = [
		{ //Audio Options
			master: 1, //Master Volume
			music: 1, //Music Volume
			sfx: 1, //SFX Volume
			txt: 1, //Text Volume
			ambience: 1, //Ambience Volume
			uniquePause: false, //Unique Pause Theme
			footStep: true, //Character Foot Steps
			invincible: 0, //Invincibility Theme
		},
	
		{ //Visual Options
			simpBack: false, //Simple Background
			extCam: true, //Extended Camera
			screenShake: true, //Screen Shake
			simpVFX: false, //Simplify VFX
			part: true, //Particles
			conDis: false, //Controller Display
			outline: true, //Character Outline
			squash: true, //Squash 'n' Stretch
		},
	
		{ //Misc Options
			textSpd: 1, //Text Speed
			lang: 1, //Language
			musTag: true, //Music Tag
			conRum: true, //Controller Rumble
			conType: 0, //Controller Type
			speedrun: false, //Speedrun Timer
			FPS: false, //FPS
		},
		
		{ //Display
			fullscrn: 0, //Fullscreen
			windowSize: 1, //Window Size
			vsync: false, //VSync
		},
		
		{ //Preferences Options
			colorCode: true, //Character Color-Coding
			changeColor: 0, //Change Base Color
			focusLoss: false, //Pause on Focus Loss
			lifeIcon: 0, //Life Icon
		},
		
		{ //Online Options
			discord: true, //Discord Rich Prescence
			ghost: true, //SPEED Stage Ghost Replay
		},
	]

	global.optionsControls = [
		///-----Speed & Menu-----///
		{ //Keyboard
			left: vk_left, //Left Key
			right: vk_right, //Right Key
			up: vk_up, //Up Key
			down: vk_down, //Down Key
	
			jump: "Z", //Jump Key
			act1: "X", //Action 1
			act2: "C", //Action 2
			act3: vk_space, //Action 3
			act4: "V", //Action 4
			act5: vk_lshift, //Action 5
			start: vk_enter, //Start
			select: vk_tab, //Select
		},
	
		{ //Controller
			sDead: 0.5, //Stick Deadzone
			tDead: 0.5, //Trigger Deadzone
	
			left: gp_padl, //Pad Left
			right: gp_padr, //Pad Right
			up: gp_padu, //Pad Up
			down: gp_padd, //Pad Down
	
			jump: gp_face1, //A Button
			act1: gp_face2, //B Button
			act2: gp_face3, //X Button
			act3: gp_shoulderr, //RB Button
			act4: gp_face4, //Y Button
			act5: gp_shoulderl, //LB Button
			start: gp_start, //Start Button
			select: gp_select, //Select Button
		},
		
		
		///-----Action-----///
		{ //Keyboard
			left: vk_left, //Left Key
			right: vk_right, //Right Key
			up: vk_up, //Up Key
			down: vk_down, //Down Key
	
			light: "X", //Light Attack
			medium: "C", //Medium Attack
			heavy: "V", //Heavy Attack
			jump: "Z", //Jump Key
			dash: vk_space, //Dash
			superDash: vk_lshift, //Super-Dash
			parry: "G", //Parry
			charge: "B", //Charge
		},
	
		{ //Controller	
			left: gp_padl, //Pad Left
			right: gp_padr, //Pad Right
			up: gp_padu, //Pad Up
			down: gp_padd, //Pad Down
	
			light: gp_face3, //X Button
			medium: gp_face4, //Y Button
			heavy: gp_face2, //B Button
			jump: gp_face1, //A Button
			dash: gp_shoulderrb, //LB Button
			superDash: gp_shoulderr, //Start Button
			parry: gp_shoulderl, //Select Button
			charge: gp_shoulderlb, //A Button
		},
	]
#endregion

#region ///-----Main Save BS-----///
	global.statData = { //Kinda pullin' an UNDERTALE/DELTARUNE with this one.
		//Player Data
		fileName: "fs_Empty",
		gameTime: 0,
	
		saveX: 0,
		saveY: 0,
		saveRM: "fs_Empty",
	
		playerChar: 0,
		playerCost: 0,
		playerSpr: spr_StageCharNone,
	
		partnerChar: 0,
		partnerCost: 0,
		partnerSpr: spr_StageCharNone,
	
		money: 0,
			
		difficulty: 2,
		
		mind: true,
	}
#endregion

#region ///-----Stickers-----///
	global.Stickers = [
		
	]
#endregion

#region //Achievements
	global.Achievements = [
		
	]
#endregion

#region //Rank System (Speed)
	global.MIND = false;
	
	global.PRank = true;
	global.Rank = 0;
	global.RankTime = 0;
	global.RankScore = 0;
	global.RankRings = 0;
	global.RankEnemies = 0;
	
	global.LevelForced = false;
	global.FreeFall = false;
	
	global.countUp = false;
	global.seconds = 0;
	global.minutes = 0;
	
	global.GameTime = 0;
	global.GameScore = 0;
	global.ScoreMult = 1;
	global.Rings = 0;
	global.EnemyCount = 0;
	global.EnemyCountCheck = 0;
	
	global.CustomMus = false
	global.CustomMusic = noone;
	
	global.Secrets = 0;
	global.MusicSecret = false;

	global.SpeedSelected = 1;
	global.S_StageSelected = 0;

	global.speedStageData = 
	[
		[ //Mind Levels (I keep switchin' between "Mind" and "Head." I don't know why.)
			{stageIcon: spr_LevelIconMind, stageName: spr_LevelMindHead, locked: false},
		
			{ //MIND Level 1
				//Level Name & Number
				stage_Name: "level_MIND",
				stage_Type: "freeplay_Level",
				stage_Desc: "freeplay_DescMind",
				level_Num: 1, 
				
				//Level Sprites
				level_Icon: spr_LevelIconMind,
				stage_Sprite: spr_LevelMindHead,
				level_Sprite: spr_Level1Head,
				
				//Room & Checks
				stage_RM: rm_HeadSpeed1,
				levelForced: false,
				locked: false,
				complete: true,
				mind: true,
				
				//Rank Requirements
				rankS_Time: 100,
				rankS_Score: 125000,
				rankS_Ring: 260,
				rankS_Enemy: 28,
				
				//Music Tracks
				musicTrack: mus_MyMind,
				musicTrackGirly: mus_MyMindGirly,
				
				//Requirements & Files
				requirement: "condit_StoryMode",
				record_File: "mind1_Ghost",
				folder_Name: "/mind1/",
				
				//Level ID & Room Amount
				levelID: "Mind1",
				ghostRooms: 1,
				
				//Secrets
				jsrSecrets: [true, true, true, true, true],
				musicSecret: true,
				
				//Player & Partner Checks
					//Overall Rank
					player_Char: -1, partner_Char: -1,
					player_Sprite: spr_LifeKappaSet, partner_Sprite: spr_LifeLuciferSet,
					player_Costume: 0, partner_Costume: 0,
					
					//Time Rank
					player_CharTime: -1, partner_CharTime: -1,
					player_SpriteTime: spr_LifeKappaSet, partner_SpriteTime: spr_LifeLuciferSet,
					player_CostumeTime: 0, partner_CostumeTime: 0,
					
					//Score Rank
					player_CharScore: -1, partner_CharScore: -1,
					player_SpriteScore: spr_LifeKappaSet, partner_SpriteScore: spr_LifeLuciferSet,
					player_CostumeScore: 0, partner_CostumeScore: 0,
					
					//Rings Rank
					player_CharRings: -1, partner_CharRings: -1,
					player_SpriteRings: spr_LifeLuciferSet, partner_SpriteRings: spr_LifeKappaSet,
					player_CostumeRings: 0, partner_CostumeRings: 0,
					
					//Enemy Rank
					player_CharEnemy: -1, partner_CharEnemy: -1,
					player_SpriteEnemy: spr_LifeLuciferSet, partner_SpriteEnemy: spr_LifeKappaSet,
					player_CostumeEnemy: 0, partner_CostumeEnemy: 0,
				
				//Game Counters
				totalTime: 99999,
				gameTime: 600,
				gameScore: 0000000,
				rings: 0,
				enemies: 0,
				
				//Actual Ranks
				rank: 6,
				rankTime: 5,
				rankScore: 5,
				rings_Rank: 5,
				enemy_Rank: 5,
			},
	
			{ //MIND Level 2
				//Level Name & Number
				stage_Name: "level_MIND",
				stage_Type: "freeplay_Level",
				stage_Desc: "freeplay_DescMind",
				level_Num: 2,
				
				//Level Sprites
				level_Icon: spr_LevelIconMind,
				stage_Sprite: spr_LevelMindHead,
				level_Sprite: spr_Level2Head,
				
				//Room & Checks
				stage_RM: rm_HeadSpeed2,
				levelForced: false,
				locked: false,
				complete: false,
				mind: true,
				
				//Rank Requirements
				rankS_Time: 205,
				rankS_Score: 175000,
				rankS_Ring: 275,
				rankS_Enemy: 45,
				
				//Music Tracks
				musicTrack: mus_MyMind,
				musicTrackGirly: mus_MyMindGirly,
				
				//Requirements & Files
				requirement: "condit_StoryMode",
				record_File: "mind2_Ghost",
				folder_Name: "/mind2/",
				
				//Level ID & Room Amount
				levelID: "Mind2",
				ghostRooms: 1,
				
				//Secrets
				jsrSecrets: [false, false, false, false, false],
				musicSecret: false,
				
				//Player & Partner Checks
					//Overall Rank
					player_Char: -1, partner_Char: -1,
					player_Sprite: spr_StageCharNone, partner_Sprite: spr_StageCharNone,
					player_Costume: 0, partner_Costume: 0,
					
					//Time Rank
					player_CharTime: -1, partner_CharTime: -1,
					player_SpriteTime: spr_StageCharNone, partner_SpriteTime: spr_StageCharNone,
					player_CostumeTime: 0, partner_CostumeTime: 0,
					
					//Score Rank
					player_CharScore: -1, partner_CharScore: -1,
					player_SpriteScore: spr_StageCharNone, partner_SpriteScore: spr_StageCharNone,
					player_CostumeScore: 0, partner_CostumeScore: 0,
					
					//Rings Rank
					player_CharRings: -1, partner_CharRings: -1,
					player_SpriteRings: spr_StageCharNone, partner_SpriteRings: spr_StageCharNone,
					player_CostumeRings: 0, partner_CostumeRings: 0,
					
					//Enemy Rank
					player_CharEnemy: -1, partner_CharEnemy: -1,
					player_SpriteEnemy: spr_StageCharNone, partner_SpriteEnemy: spr_StageCharNone,
					player_CostumeEnemy: 0, partner_CostumeEnemy: 0,
				
				//Game Counters
				totalTime: 99999,
				gameTime: 600,
				gameScore: 0000000,
				rings: 0,
				enemies: 0,
				
				//Actual Ranks
				rank: 0,
				rankTime: 0,
				rankScore: 0,
				rings_Rank: 0,
				enemy_Rank: 0,
			},
		
			{ //MIND Level 3
				//Level Name & Number
				stage_Name: "level_MIND",
				stage_Type: "freeplay_Level",
				stage_Desc: "freeplay_DescMind",
				level_Num: 3,
				
				//Level Sprites
				level_Icon: spr_LevelIconMind,
				stage_Sprite: spr_LevelMindHead,
				level_Sprite: spr_Level3Head,
				
				//Room & Checks
				stage_RM: rm_HeadSpeed3,
				levelForced: false,
				locked: false,
				complete: false,
				mind: true,
				
				//Rank Requirements
				rankS_Time: 145,
				rankS_Score: 80000,
				rankS_Ring: 450,
				rankS_Enemy: 25,
				
				//Music Tracks
				musicTrack: mus_MyMind,
				musicTrackGirly: mus_MyMindGirly,
				
				//Requirement & Files
				requirement: "condit_StoryMode",
				record_File: "mind3_Ghost",
				folder_Name: "/mind3/",
				
				//Level ID & Room Amount
				levelID: "Mind3",
				ghostRooms: 1,
				
				//Secrets
				jsrSecrets: [false, false, false, false, false],
				musicSecret: false,
				
				//Player & Partner Checks
					//Overall Rank
					player_Char: -1, partner_Char: -1,
					player_Sprite: spr_StageCharNone, partner_Sprite: spr_StageCharNone,
					player_Costume: 0, partner_Costume: 0,
					
					//Time Rank
					player_CharTime: -1, partner_CharTime: -1,
					player_SpriteTime: spr_StageCharNone, partner_SpriteTime: spr_StageCharNone,
					player_CostumeTime: 0, partner_CostumeTime: 0,
					
					//Score Rank
					player_CharScore: -1, partner_CharScore: -1,
					player_SpriteScore: spr_StageCharNone, partner_SpriteScore: spr_StageCharNone,
					player_CostumeScore: 0, partner_CostumeScore: 0,
					
					//Rings Rank
					player_CharRings: -1, partner_CharRings: -1,
					player_SpriteRings: spr_StageCharNone, partner_SpriteRings: spr_StageCharNone,
					player_CostumeRings: 0, partner_CostumeRings: 0,
					
					//Enemy Rank
					player_CharEnemy: -1, partner_CharEnemy: -1,
					player_SpriteEnemy: spr_StageCharNone, partner_SpriteEnemy: spr_StageCharNone,
					player_CostumeEnemy: 0, partner_CostumeEnemy: 0,
				
				//Game Counters
				totalTime: 99999,
				gameTime: 600,
				gameScore: 0000000,
				rings: 0,
				enemies: 0,
				
				//Actual Ranks
				rank: 0,
				rankTime: 0,
				rankScore: 0,
				rings_Rank: 0,
				enemy_Rank: 0,
			},
		
			{ //MIND Level Boss
				//Level Name & Number
				stage_Name: "level_MIND",
				stage_Type: "freeplay_Level",
				stage_Desc: "freeplay_DescMindBoss",
				level_Num: "freeplay_Boss",
				
				//Level Sprites
				level_Icon: spr_LevelIconMind,
				stage_Sprite: spr_LevelMindHead,
				level_Sprite: spr_LevelBossHead,
				
				//Room & Checks
				stage_RM: rm_HeadSpeedBoss,
				levelForced: true,
				locked: false,
				complete: false,
				mind: true,
				
				//Rank Requirements
				rankS_Time: 330,
				rankS_Score: 225000,
				rankS_Ring: 375,
				rankS_Enemy: 75,
				
				//Music Tracks
				musicTrack: mus_DisturbingMind,
				musicTrackGirly: mus_DisturbingMindGirly, 
				
				//Requirement & Files
				requirement: "condit_StoryMode",
				record_File: "mindBoss_Ghost",
				folder_Name: "/mind_boss/",
				
				//Level ID
				levelID: "MindBoss",
				ghostRooms: 2,
				
				//Secrets
				jsrSecrets: [false, false, false, false, false],
				musicSecret: false,
				
				//Player & Partner Checks
					//Overall Rank
					player_Char: -1, partner_Char: -1,
					player_Sprite: spr_StageCharNone, partner_Sprite: spr_StageCharNone,
					player_Costume: 0, partner_Costume: 0,
					
					//Time Rank
					player_CharTime: -1, partner_CharTime: -1,
					player_SpriteTime: spr_StageCharNone, partner_SpriteTime: spr_StageCharNone,
					player_CostumeTime: 0, partner_CostumeTime: 0,
					
					//Score Rank
					player_CharScore: -1, partner_CharScore: -1,
					player_SpriteScore: spr_StageCharNone, partner_SpriteScore: spr_StageCharNone,
					player_CostumeScore: 0, partner_CostumeScore: 0,
					
					//Rings Rank
					player_CharRings: -1, partner_CharRings: -1,
					player_SpriteRings: spr_StageCharNone, partner_SpriteRings: spr_StageCharNone,
					player_CostumeRings: 0, partner_CostumeRings: 0,
					
					//Enemy Rank
					player_CharEnemy: -1, partner_CharEnemy: -1,
					player_SpriteEnemy: spr_StageCharNone, partner_SpriteEnemy: spr_StageCharNone,
					player_CostumeEnemy: 0, partner_CostumeEnemy: 0,
				
				//Game Counters
				totalTime: 99999,
				gameTime: 348,
				gameScore: 0000000,
				rings: 0,
				enemies: 0,
				
				//Actual Ranks
				rank: 0,
				rankTime: 0,
				rankScore: 0,
				rings_Rank: 0,
				enemy_Rank: 0,
			},
		],
		
		[ //Hometown Levels
			{stageIcon: spr_LevelIconOTD, stageName: spr_LevelOthertownDay, locked: false},
			
			{ //OTHERTOWN (Day) Level 1
				//Level Name & Number
				stage_Name: "level_OTD",
				stage_Type: "freeplay_Level",
				stage_Desc: "freeplay_DescMind",
				level_Num: 1, 
				
				//Level Sprites
				level_Icon: spr_LevelIconOTD,
				stage_Sprite: spr_LevelOthertownDay,
				level_Sprite: spr_Level1Norm,
				
				//Room & Checks
				stage_RM: rm_HometownDSpeed1,
				levelForced: false,
				locked: false,
				complete: false,
				mind: false,
				
				//Rank Requirements
				rankS_Time: 140,
				rankS_Score: 125000,
				rankS_Ring: 260,
				rankS_Enemy: 28,
				
				//Music Tracks
				musicTrack: mus_Sunlight,
				musicTrackGirly: mus_SunlightGirly,
				
				//Requirements & Files
				requirement: "condit_StoryMode",
				record_File: "othertownD1_Ghost",
				folder_Name: "/othertownD1/",
				
				//Level ID & Room Amount
				levelID: "OthertownD1",
				ghostRooms: 1,
				
				//Secrets
				jsrSecrets: [false, false, false, false, false],
				musicSecret: false,
				
				//Player & Partner Checks
					//Overall Rank
					player_Char: -1, partner_Char: -1,
					player_Sprite: spr_StageCharNone, partner_Sprite: spr_StageCharNone,
					player_Costume: 0, partner_Costume: 0,
					
					//Time Rank
					player_CharTime: -1, partner_CharTime: -1,
					player_SpriteTime: spr_StageCharNone, partner_SpriteTime: spr_StageCharNone,
					player_CostumeTime: 0, partner_CostumeTime: 0,
					
					//Score Rank
					player_CharScore: -1, partner_CharScore: -1,
					player_SpriteScore: spr_StageCharNone, partner_SpriteScore: spr_StageCharNone,
					player_CostumeScore: 0, partner_CostumeScore: 0,
					
					//Rings Rank
					player_CharRings: -1, partner_CharRings: -1,
					player_SpriteRings: spr_StageCharNone, partner_SpriteRings: spr_StageCharNone,
					player_CostumeRings: 0, partner_CostumeRings: 0,
					
					//Enemy Rank
					player_CharEnemy: -1, partner_CharEnemy: -1,
					player_SpriteEnemy: spr_StageCharNone, partner_SpriteEnemy: spr_StageCharNone,
					player_CostumeEnemy: 0, partner_CostumeEnemy: 0,
				
				//Game Counters
				gameTime: 600,
				gameScore: 0,
				rings: 0,
				enemies: 0,
				
				//Actual Ranks
				rank: 0,
				rankTime: 0,
				rankScore: 0,
				rings_Rank: 0,
				enemy_Rank: 0,
			},
		],
		
		[ //Mind Levels (I keep switchin' between "Mind" and "Head." I don't know why.)
			{stageIcon: spr_LevelIconOTN, stageName: spr_LevelOthertownNight, locked: false},
			
			{ //OTHERTOWN (Night) Level 1
				//Level Name & Number
				stage_Name: "level_OTN",
				stage_Type: "freeplay_Level",
				stage_Desc: "freeplay_DescMind",
				level_Num: 1, 
				
				//Level Sprites
				level_Icon: spr_LevelIconOTN,
				stage_Sprite: spr_LevelOthertownNight,
				level_Sprite: spr_Level1Norm,
				
				//Room & Checks
				stage_RM: rm_HometownNSpeed1,
				levelForced: false,
				locked: false,
				complete: false,
				mind: false,
				
				//Rank Requirements
				rankS_Time: 100,
				rankS_Score: 125000,
				rankS_Ring: 260,
				rankS_Enemy: 28,
				
				//Music Tracks
				musicTrack: mus_Moonlight,
				musicTrackGirly: mus_MoonlightGirly,
				
				//Requirements & Files
				requirement: "condit_StoryMode",
				record_File: "othertownN1_Ghost",
				folder_Name: "/othertownN1/",
				
				//Level ID & Room Amount
				levelID: "OthertownN1",
				ghostRooms: 1,
				
				//Secrets
				jsrSecrets: [true, true, true, true, true],
				musicSecret: true,
				
				//Player & Partner Checks
					//Overall Rank
					player_Char: -1, partner_Char: -1,
					player_Sprite: spr_StageCharNone, partner_Sprite: spr_StageCharNone,
					player_Costume: 0, partner_Costume: 0,
					
					//Time Rank
					player_CharTime: -1, partner_CharTime: -1,
					player_SpriteTime: spr_StageCharNone, partner_SpriteTime: spr_StageCharNone,
					player_CostumeTime: 0, partner_CostumeTime: 0,
					
					//Score Rank
					player_CharScore: -1, partner_CharScore: -1,
					player_SpriteScore: spr_StageCharNone, partner_SpriteScore: spr_StageCharNone,
					player_CostumeScore: 0, partner_CostumeScore: 0,
					
					//Rings Rank
					player_CharRings: -1, partner_CharRings: -1,
					player_SpriteRings: spr_StageCharNone, partner_SpriteRings: spr_StageCharNone,
					player_CostumeRings: 0, partner_CostumeRings: 0,
					
					//Enemy Rank
					player_CharEnemy: -1, partner_CharEnemy: -1,
					player_SpriteEnemy: spr_StageCharNone, partner_SpriteEnemy: spr_StageCharNone,
					player_CostumeEnemy: 0, partner_CostumeEnemy: 0,
				
				//Game Counters
				gameTime: 600,
				gameScore: 0,
				rings: 0,
				enemies: 0,
				
				//Actual Ranks
				rank: 6,
				rankTime: 0,
				rankScore: 0,
				rings_Rank: 0,
				enemy_Rank: 0,
			},
				
			{ //MIND Level 1
				//Level Name & Number
				stage_Name: "level_MIND",
				stage_Type: "freeplay_Level",
				stage_Desc: "freeplay_DescMind",
				level_Num: 1, 
				
				//Level Sprites
				level_Icon: spr_LevelIconMind,
				stage_Sprite: spr_LevelMindHead,
				level_Sprite: spr_Level1Head,
				
				//Room & Checks
				stage_RM: rm_HeadSpeed1,
				levelForced: false,
				locked: true,
				complete: false,
				mind: true,
				
				//Rank Requirements
				rankS_Time: 140,
				rankS_Score: 125000,
				rankS_Ring: 260,
				rankS_Enemy: 28,
				
				//Music Tracks
				musicTrack: mus_MyMind,
				musicTrackGirly: mus_MyMindGirly,
				
				//Requirements & Files
				requirement: "condit_StoryMode",
				record_File: "mind1_Ghost",
				folder_Name: "/mind1/",
				
				//Level ID & Room Amount
				levelID: "Mind1",
				ghostRooms: 1,
				
				//Secrets
				jsrSecrets: [false, false, false, false, false],
				musicSecret: false,
				
				//Player & Partner Checks
					//Overall Rank
					player_Char: -1, partner_Char: -1,
					player_Sprite: spr_StageCharNone, partner_Sprite: spr_StageCharNone,
					player_Costume: 0, partner_Costume: 0,
					
					//Time Rank
					player_CharTime: -1, partner_CharTime: -1,
					player_SpriteTime: spr_StageCharNone, partner_SpriteTime: spr_StageCharNone,
					player_CostumeTime: 0, partner_CostumeTime: 0,
					
					//Score Rank
					player_CharScore: -1, partner_CharScore: -1,
					player_SpriteScore: spr_StageCharNone, partner_SpriteScore: spr_StageCharNone,
					player_CostumeScore: 0, partner_CostumeScore: 0,
					
					//Rings Rank
					player_CharRings: -1, partner_CharRings: -1,
					player_SpriteRings: spr_StageCharNone, partner_SpriteRings: spr_StageCharNone,
					player_CostumeRings: 0, partner_CostumeRings: 0,
					
					//Enemy Rank
					player_CharEnemy: -1, partner_CharEnemy: -1,
					player_SpriteEnemy: spr_StageCharNone, partner_SpriteEnemy: spr_StageCharNone,
					player_CostumeEnemy: 0, partner_CostumeEnemy: 0,
				
				//Game Counters
				totalTime: 99999,
				minutes: 99,
				seconds: 59.99,
				gameScore: 0000000,
				rings: 0,
				enemies: 0,
				
				//Actual Ranks
				rank: 0,
				rankTime: 0,
				rankScore: 0,
				rings_Rank: 0,
				enemy_Rank: 0,
			},
		]
	]
#endregion

#region //Rank System (Action)
	global.ActionPlayer = obj_ActionPlayer;
	global.ActionEnemy = obj_ActionPlayer;
	
	global.ActionSelected = 1;
	global.A_StageSelected = 0;
	
	global.actionStageData = 
	[
		{ //VS. Roxxane
			stage_Name: "VS. ",
			stage_Type: "ROXXANE",
			stage_Desc: "freeplay_DescOTD1", 
			
			stage_RM: rm_HeadSpeed1, levelForced: false,
		
			rankS_Time: 115,
			
			rankS_Score: 400000,
			
			player_Char: -1, player_Sprite: spr_StageCharNone, player_Costume: 0,
			
			player_CharTime: -1, player_SpriteTime: spr_StageCharNone, player_CostumeTime: 0,
			
			player_CharScore: -1, player_SpriteScore: spr_StageCharNone, player_CostumeScore: 0,
		
			rank: 0, rankTime: 0, totalTime: 99999, rankScore: 0, minutes: 99, seconds: 59.99, gameScore: 0000000,
		
			locked: false, complete: false, mind: true, stage_Sprite: spr_LevelMindHead, level_Sprite: spr_Level1Head, 
			
			musicTrack: mus_Pendejo, musicTrackGirly: mus_Pendejo,
		
			requirement: "condit_Unavailable", 
		},
	]
#endregion

#region //Camera Zoom
	global.CamWidth = 768;
	global.CamHeight = 432;
	
	global.CamSafeArea = 1050;
#endregion


//Rank System (Test)
global.stageData = {
	//Test Levels
    test_Level : { stage_Name: 0, stage_Type: 0, level_Num: 1, player_Char : -1, rank: 0, minutes: 99, seconds: 59 },
	test_Level2 : { stage_Name: 0, stage_Type: 0, level_Num: 2, player_Char : -1, rank: 0, minutes: 99, seconds: 59 },
}