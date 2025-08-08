function get_sets()
-- Array tables:
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC","MaxACC"}
	WeaponIndex = 1 	
--	WeaponArray = {"Masamune","Amanomurakumo","Yoichi","Doji","Kogarasumaru","Polearm","Soboro","Norifusa","Fusen"}
	WeaponArray = {"Masamune","Polearm","Yoichi"}	
--	WeaponArray = {"Masamune","Norifusa"}
	IdleIndex = 2
	IdleArray = {"Movement","Regen","Fishing"}
	TypeIndex = 1
-- Armor Modes:	
	Armor = 'None'
	Twilight = 'None'
	MEVA = 'OFF' 
	SubtleBlow = 'OFF' 
-- Other Modes:	
	Seigan = 'ON'
	Third_Eye = 'ON'		
	Attack = 'OFF' 
	Samurai_Roll = 'ON'  	
	Auto_AM = 'Disabled' 
	AutoRAMode = 'OFF' 
	SkillchainMode = 'OFF' 
	Terror_Mode = 'OFF' 	
-- Setup variables:	
	ammo_warning_limit = 20 -- Set Ammo Limit Check Here --
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --
	warning = false	
	set_lockstyle()	

	Elemental_WS_List = S{
			'Tachi: Jinpu', 'Tachi: Kagero', 'Tachi: Koki', 'Tachi: Goten'}	
	
--WIP UI introduction:

	options = { 
        HUD = { x = 16, y = 2143, visible = true }
			}
	
	build_HUD()
	
	define_user_functions()	
	
-- SAMPLE KEYBIND --
-- The following binds Ctrl+B to Blade Bash
-- send_command('bind ^b input /ja "Blade Bash" <t>')
-- The following binds F9 to your accuracy toggle (from the TOGGLE INDEX)
-- send_command('bind f9 gs c acc')
	
--||||||||||||||||||||||||||||||||||--
--********** CUSTOM BINDS **********--
--||||||||||||||||||||||||||||||||||--	

	-- Custom Windower4 init:
	send_command('wait 1; exec akkarinn_settings.txt')	
	send_command('wait 1; exec command_aliases.txt')	

	--Non-Job Keybinds:
	send_command('bind pageup fillmode') -- Fillmode 
	send_command('bind f12 gs c weap') -- Weapon Toggle	
	send_command('bind f9 gs c acc') -- ACC toggle
	send_command('bind ^f12 gs c idle') -- Idle Toggle		
	send_command('bind f10 gs c autoam') -- Auto-AM Toggle
	send_command('bind ^` gs c stylelock') -- Lockstyle Update, calls: set_lockstyle() 	

	-- WS --
	send_command('bind ^o input /ws "Tachi: Ageha" <t>')
	
	-- JAs: Main --
--	send_command('bind ^b input /ja "Blade Bash" <t>')
	send_command('bind ^b input //sat youattack shypar; wait 0.1; input //sat youattack bleupup' )
--	send_command('bind ^b input //sat youattack trickflo' )
--	send_command('bind ^b input //sat youattack shypar' )	
--	send_command('bind ^b input //sat youattack bleublood' )
--	send_command('bind ^y input /equip main Masamune; wait 0.1;input /equip sub "Utu Grip";wait 0.1; send bleupup input /equip main "Naegling";wait 1.5; send bleupup input /equip sub "Ternion Dagger \+1";wait 0.1; send trickflo input /equip main "Naegling"; wait 1.5; send trickflo input /equip sub "Blurred Knife \+1"' )	
	send_command('bind ^= input /ja "Meikyo Shisui" <me>')
	send_command('bind ^- cancel Meikyo Shisui')
	
	-- JAs: Sub --
	send_command('bind ^k input /ja "Spectral Jig" <me>')	

--|||||||||||||||||||||||||||||||||||||||||--
--********** ELEMENTAL MISC BITS **********--
--|||||||||||||||||||||||||||||||||||||||||--		
	
	-- Gavialis Helm --
	elements = {}
	
	elements.equip = {} --head="Gavialis Helm"
	
	elements["Tachi: Shoha"] = S{"Lightning","Dark","Wind"}
	elements["Tachi: Fudo"] = S{"Light","Ice","Water","Wind","Fire","Lightning"}
	elements["Tachi: Kaiten"] = S{"Light","Wind","Fire","Lightning"}
	elements["Tachi: Rana"] = S{"Dark","Earth","Ice"}
	elements["Tachi: Ageha"] = S{"Dark","Earth"}
	elements["Tachi: Kasha"] = S{"Fire","Light","Dark"}
	elements["Tachi: Gekko"] = S{"Water","Ice"}
	
	-- Elemental Obi --
	sets.Obi = {waist="Hachirin-no-obi"}
	sets.Obi.Lightning = {waist="Hachirin-no-obi"}
	sets.Obi.Water = {waist="Hachirin-no-obi"}
	sets.Obi.Fire = {waist="Hachirin-no-obi"}
	sets.Obi.Ice = {waist="Hachirin-no-obi"}
	sets.Obi.Wind = {waist="Hachirin-no-obi"}
	sets.Obi.Earth = {waist="Hachirin-no-obi"}
	sets.Obi.Light = {waist="Hachirin-no-obi"}
	sets.Obi.Dark = {waist="Hachirin-no-obi"}	
	
	-- Skillchain Mode Gear --
	sets.skillchain = {}
	
	sets.skillchain.equip = {
		--hands={ name="Valorous Mitts", augments={'Accuracy+24 Attack+24','Weapon skill damage +3%','STR+14','Attack+8',}},
		--legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}}
			}	

	sets.skillchain.equip.light = {}			

--|||||||||||||||||||||||||||||||--
--********** IDLE SETS **********--
--|||||||||||||||||||||||||||||||--	
	
	sets.Idle = {
		head="Wakido Kabuto +3",
		body="Makora Meikogai",	
		hands="Nyame Gauntlets",	
		legs="Nyame Flanchard",
		feet="Danzo Sune-Ate",			
		neck="Loricate Torque +1",
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Phys. dmg. taken-10%',}},
		waist="Flume Belt +1",			
		ear1="Sanare Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		ring1="Defending Ring",
		ring2="Karieyh Ring"
			}
						
	-- Idle/Town Sets --
	sets.Idle.Movement = set_combine(sets.Idle,{})	
	
	sets.Idle.Regen = set_combine(sets.Idle,{
		head={ name="Rao Kabuto +1", augments={'Accuracy+12','Attack+12','Evasion+20',}},
		body="Sacro Breastplate",
		hands={ name="Rao Kote +1", augments={'Accuracy+12','Attack+12','Evasion+20',}},
		legs={ name="Rao Haidate +1", augments={'Accuracy+12','Attack+12','Evasion+20',}},
		neck="Elite Royal Collar",
		left_ear="Infused Earring",
		right_ear="Dawn Earring",		
		left_ring="Sheltered Ring",
		right_ring="Chirich Ring +1",
			})
			
	sets.Idle.Fishing = set_combine(sets.Idle,{
		range="Ebisu Fishing Rod",
		head="Chef's Hat",
		body="Fisherman's Smock",
		hands="Angler's Gloves",
		legs="Angler's Hose",
		feet="Waders",
		neck="Fisher's Torque",
		waist="Fisher's Rope",
		left_ring="Puffin Ring",
		right_ring="Noddy Ring"
			})			

	sets.Idle.Movement.Amanomurakumo = set_combine(sets.Idle.Movement,{
		main="Amanomurakumo",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})
				
	sets.Idle.Movement.Yoichi = set_combine(sets.Idle.Movement,{
		main={ name="Kustawi +1", augments={'Path: A',}},
		sub="Kaidate",	
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"
--		main={ name="Ichigohitofuri", augments={'AGI+20','Rng.Acc.+25','"Recycle"+15',}},
--		sub="Utu Grip",
--		range={ name="Yoichinoyumi", augments={'Path: A',}},
--		ammo="Yoichi's Arrow",	
			})

	sets.Idle.Movement.Doji = set_combine(sets.Idle.Movement,{
		main="Dojikiri Yasutsuna",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})				
				
	sets.Idle.Movement.Kogarasumaru = set_combine(sets.Idle.Movement,{
		main="Kogarasumaru",
		sub="Utu Grip",
		ammo="Staunch Tathlum +1"	
			})
	
	sets.Idle.Movement.Masamune = set_combine(sets.Idle.Movement,{
		main="Masamune",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"	
			})
			
	sets.Idle.Movement.Polearm = set_combine(sets.Idle.Movement,{
		main="Shining One",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"	
			})			
		
	sets.Idle.Movement.Soboro = set_combine(sets.Idle.Movement,{
		main="Soboro Sukehiro",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"	
			})	
			
	sets.Idle.Movement.Norifusa = set_combine(sets.Idle.Movement,{
		main="Norifusa +1",
		sub="Utu Grip",	
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"
			})				
			
	sets.Idle.Movement.Fusen = set_combine(sets.Idle.Movement,{
		main="Fusenaikyo",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})		
	
	sets.Idle.Regen.Amanomurakumo = set_combine(sets.Idle.Regen,{
		main="Amanomurakumo",
		sub="Utu Grip",
		ammo="Staunch Tathlum +1"
			})					

	sets.Idle.Regen.Yoichi = set_combine(sets.Idle.Regen,{
		main={ name="Kustawi +1", augments={'Path: A',}},
		sub="Kaidate",	
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"
--		main={ name="Ichigohitofuri", augments={'AGI+20','Rng.Acc.+25','"Recycle"+15',}},
--		sub="Utu Grip",
--		range={ name="Yoichinoyumi", augments={'Path: A',}},
--		ammo="Yoichi's Arrow",		
			})

	sets.Idle.Regen.Doji = set_combine(sets.Idle.Regen,{
		main="Dojikiri Yasutsuna",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})					
				
	sets.Idle.Regen.Kogarasumaru = set_combine(sets.Idle.Regen,{
		main="Kogarasumaru",
		sub="Utu Grip",
		ammo="Staunch Tathlum +1"
			})		
	
	sets.Idle.Regen.Masamune = set_combine(sets.Idle.Regen,{
		main="Masamune",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})
			
	sets.Idle.Regen.Polearm = set_combine(sets.Idle.Regen,{
		main="Shining One",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})			
			
	sets.Idle.Regen.Soboro = set_combine(sets.Idle.Regen,{
		main="Soboro Sukehiro",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})		

	sets.Idle.Regen.Norifusa = set_combine(sets.Idle.Regen,{
		main="Norifusa +1",
		sub="Utu Grip",	
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"	
			})	

	sets.Idle.Regen.Fusen = set_combine(sets.Idle.Regen,{
		main="Fusenaikyo",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"	
			})	

	sets.Idle.Fishing.Amanomurakumo = set_combine(sets.Idle.Fishing,{
		main="Amanomurakumo",
		sub="Utu Grip",
		ammo="Staunch Tathlum +1"
			})					

	sets.Idle.Fishing.Yoichi = set_combine(sets.Idle.Fishing,{
		main={ name="Kustawi +1", augments={'Path: A',}},
		sub="Kaidate",	
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"
--		main={ name="Ichigohitofuri", augments={'AGI+20','Rng.Acc.+25','"Recycle"+15',}},
--		sub="Utu Grip",
--		range={ name="Yoichinoyumi", augments={'Path: A',}},
--		ammo="Yoichi's Arrow",	
			})

	sets.Idle.Fishing.Doji = set_combine(sets.Idle.Fishing,{
		main="Dojikiri Yasutsuna",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})					
				
	sets.Idle.Fishing.Kogarasumaru = set_combine(sets.Idle.Fishing,{
		main="Kogarasumaru",
		sub="Utu Grip",
		ammo="Staunch Tathlum +1"
			})		
	
	sets.Idle.Fishing.Masamune = set_combine(sets.Idle.Fishing,{
		main="Masamune",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})
			
	sets.Idle.Fishing.Polearm = set_combine(sets.Idle.Fishing,{
		main="Shining One",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})			
			
	sets.Idle.Fishing.Soboro = set_combine(sets.Idle.Fishing,{
		main="Soboro Sukehiro",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})		

	sets.Idle.Fishing.Norifusa = set_combine(sets.Idle.Fishing,{
		main="Soboro Sukehiro",
		sub="Utu Grip",	
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"	
			})	

	sets.Idle.Fishing.Fusen = set_combine(sets.Idle.Fishing,{
		main="Fusenaikyo",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"	
			})				
	
	sets.Twilight = {head="Twilight Helm",body="Twilight Mail"}

--|||||||||||||||||||||||||||||||||--
--********** RANGED SETS **********--
--|||||||||||||||||||||||||||||||||--	
	
	-- Preshot Set --
	sets.Preshot = {
		ammo="Yoichi's Arrow",		
		head={ name="Acro Helm", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		body={ name="Acro Surcoat", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		hands={ name="Acro Gauntlets", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		legs={ name="Acro Breeches", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		feet={ name="Acro Leggings", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Snapshot"+10','Phys. dmg. taken-10%',}},
		right_ring="Crepuscular Ring",
		waist="Yemaya Belt"
			}

	-- Midshot Sets --
	sets.Midshot = {
		ammo="Yoichi's Arrow",	
		head={ name="Sakonji Kabuto +3", augments={'Enhances "Ikishoten" effect',}},
		body="Kyujutsugi",
		hands="Volte Mittens",
		legs="Wakido Haidate +3",
		feet="Volte Spats",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Yemaya Belt",
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Ilabrat Ring",
		right_ring="Crepuscular Ring",
		back={ name="Smertrios's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Phys. dmg. taken-10%',}},
			}
						
	sets.Midshot.LowACC = set_combine(sets.Midshot,{})	
	
	sets.Midshot.MidACC = set_combine(sets.Midshot.LowACC,{})
			
	sets.Midshot.HighACC = set_combine(sets.Midshot.MidACC,{})
			
	sets.Midshot.MaxACC = set_combine(sets.Midshot.HighACC,{})
	
	-- Midshot Sets --
	sets.Midshot.STP = {
		ammo="Yoichi's Arrow",
		head="Ken. Jinpachi +1",
		body="Ken. Samue +1",
		hands="Ken. Tekko +1",
		legs="Ken. Hakama +1",
		feet="Ken. Sune-Ate +1",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Yemaya Belt",
		left_ear="Telos Earring",
		right_ear="Enervating Earring",
		left_ring="Regal Ring",
		right_ring="Crepuscular Ring",
		back={ name="Smertrios's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			}
						
	sets.Midshot.LowACC.STP = set_combine(sets.Midshot.STP,{})	
	
	sets.Midshot.MidACC.STP = set_combine(sets.Midshot.LowACC.STP,{})
			
	sets.Midshot.HighACC.STP = set_combine(sets.Midshot.MidACC.STP,{})
			
	sets.Midshot.MaxACC.STP = set_combine(sets.Midshot.HighACC.STP,{})	

--|||||||||||||||||||||||||||||--
--********** TP SETS **********--
--|||||||||||||||||||||||||||||--				
			
	-- TP Base Set --
	sets.TP = {}
	
--||||||||||||||||||||||||||||||||||||||--
--********** MASAMUNE TP SETS **********--
--||||||||||||||||||||||||||||||||||||||--	

	sets.TP.Masamune = {}
	
--ACC baseline: 1220
--ACC w/ Shypar Normal: 
--ACC w/ Shypar Acc: 
--Notes:
--3 hit w/ +7 (Lucky/11), +8 (Lucky/11). True Hassozanshin 2/hit w/ +7/8 Lucky
	sets.TP.Masamune.LowACC = set_combine(sets.TP.Masamune,{
		main="Masamune",
		sub="Utu Grip",		
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})						
	
--ACC baseline: 1283
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:
	sets.TP.Masamune.MidACC = set_combine(sets.TP.Masamune.LowACC,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Tatena. Harama. +1", augments={'Path: A',}},
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})

--ACC baseline: 1320
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:			
	sets.TP.Masamune.HighACC = set_combine(sets.TP.Masamune.MidACC,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Regal Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
	
--ACC baseline: 1353
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:	
	sets.TP.Masamune.MaxACC = set_combine(sets.TP.Masamune.HighACC,{
		ammo="Aurgelmir Orb +1",
		head="Wakido Kabuto +3",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet="Wakido Sune. +3",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Digni. Earring",
		left_ring="Regal Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}	
			})

	-- Masamune(SAM Roll) TP Sets --
	sets.TP.Masamune.STP = set_combine(sets.TP.Masamune,{})
	
	sets.TP.Masamune.LowACC.STP = set_combine(sets.TP.Masamune.LowACC,{
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		neck="Moonlight Nodowa"		
			})
	
	sets.TP.Masamune.MidACC.STP = set_combine(sets.TP.Masamune.MidACC,{})
	
	sets.TP.Masamune.HighACC.STP = set_combine(sets.TP.Masamune.HighACC,{})
	
	sets.TP.Masamune.MaxACC.STP = set_combine(sets.TP.Masamune.MaxACC,{})	
	
--||||||||||||||||||||||||||||||||||||--
--******* MASAMUNE /DRG TP SETS ******--
--||||||||||||||||||||||||||||||||||||--	

	sets.TP.Masamune.DRG = {}
	
--ACC baseline: 1220
--ACC w/ Shypar Normal: 
--ACC w/ Shypar Acc: 
--Notes:
--3 hit w/ +7 (Lucky/11), +8 (Lucky/11). True Hassozanshin 2/hit w/ +7/8 Lucky
	sets.TP.Masamune.DRG.LowACC = set_combine(sets.TP.Masamune.DRG,{
		main="Masamune",
		sub="Utu Grip",		
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})						
	
--ACC baseline: 1283
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:
	sets.TP.Masamune.DRG.MidACC = set_combine(sets.TP.Masamune.DRG.LowACC,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Tatena. Harama. +1", augments={'Path: A',}},
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})

--ACC baseline: 1320
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:			
	sets.TP.Masamune.DRG.HighACC = set_combine(sets.TP.Masamune.DRG.MidACC,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Regal Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
	
--ACC baseline: 1353
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:	
	sets.TP.Masamune.DRG.MaxACC = set_combine(sets.TP.Masamune.DRG.HighACC,{
		ammo="Aurgelmir Orb +1",
		head="Wakido Kabuto +3",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet="Wakido Sune. +3",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Digni. Earring",
		left_ring="Regal Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})

	-- Masamune(SAM Roll) TP Sets --
	sets.TP.Masamune.DRG.STP = set_combine(sets.TP.Masamune.DRG,{})
	
	sets.TP.Masamune.DRG.LowACC.STP = set_combine(sets.TP.Masamune.DRG.LowACC,{
		ammo="Paeapua",
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Haste"+10','Phys. dmg. taken-10%',}},	
		neck="Moonlight Nodowa",
		waist="Windbuffet Belt +1",
		left_ear="Crep. Earring",		
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"
			})
	
	sets.TP.Masamune.DRG.MidACC.STP = set_combine(sets.TP.Masamune.DRG.MidACC,{})
	
	sets.TP.Masamune.DRG.HighACC.STP = set_combine(sets.TP.Masamune.DRG.HighACC,{})
	
	sets.TP.Masamune.DRG.MaxACC.STP = set_combine(sets.TP.Masamune.DRG.MaxACC,{})		

--|||||||||||||||||||||||||||||||||||--
--********** AMANO TP SETS **********--
--|||||||||||||||||||||||||||||||||||--	
	
	-- Amanomurakumo(AM Down) TP Sets --
	
	sets.TP.Amanomurakumo = {}		
	
--ACC baseline: 1288
--ACC w/ Shypar Normal: 
--ACC w/ Shypar Acc: 
--Notes:		
	sets.TP.Amanomurakumo.LowACC = set_combine(sets.TP.Amanomurakumo,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})	
	
	sets.TP.Amanomurakumo.MidACC = set_combine(sets.TP.Amanomurakumo.LowACC,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
				
	sets.TP.Amanomurakumo.HighACC = set_combine(sets.TP.Amanomurakumo.MidACC,{
		ammo="Aurgelmir Orb +1",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
				
	sets.TP.Amanomurakumo.MaxACC = set_combine(sets.TP.Amanomurakumo.HighACC,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}	
			})

	-- Amanomurakumo(AM Up) TP Sets --

	sets.TP.Amanomurakumo.AM = set_combine(sets.TP.Amanomurakumo,{})

--ACC baseline: 1331
--ACC w/ Shypar Normal: 
--ACC w/ Shypar Acc: 
--Notes:		
	sets.TP.Amanomurakumo.LowACC.AM = set_combine(sets.TP.Amanomurakumo.LowACC,{
--		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
--		neck="Moonlight Nodowa",
--		right_ear="Balder Earring +1",
--		right_ring="Hetairoi Ring"
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Haste"+10','Phys. dmg. taken-10%',}},	
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Crep. Earring",		
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"		
			})
			
	sets.TP.Amanomurakumo.MidACC.AM = set_combine(sets.TP.Amanomurakumo.MidACC,{
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck="Moonlight Nodowa",
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"	
			})
			
	sets.TP.Amanomurakumo.HighACC.AM = set_combine(sets.TP.Amanomurakumo.HighACC,{
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck="Moonlight Nodowa",
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"
			})
			
	sets.TP.Amanomurakumo.MaxACC.AM = set_combine(sets.TP.Amanomurakumo.MaxACC,{
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck="Moonlight Nodowa",
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"		
			})

	-- Amanomurakumo(AM Down: SAM Roll) TP Sets --
	sets.TP.Amanomurakumo.STP = set_combine(sets.TP.Amanomurakumo,{})
	
	sets.TP.Amanomurakumo.LowACC.STP = set_combine(sets.TP.Amanomurakumo.LowACC,{})
	
	sets.TP.Amanomurakumo.MidACC.STP = set_combine(sets.TP.Amanomurakumo.MidACC,{})
	
	sets.TP.Amanomurakumo.HighACC.STP = set_combine(sets.TP.Amanomurakumo.HighACC,{})
	
	sets.TP.Amanomurakumo.MaxACC.STP = set_combine(sets.TP.Amanomurakumo.MaxACC,{})

	-- Amanomurakumo(AM Up: SAM Roll) TP Sets --
	sets.TP.Amanomurakumo.AM.STP = set_combine(sets.TP.Amanomurakumo,{
--		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
--		neck="Moonlight Nodowa",
--		right_ear="Balder Earring +1",
--		right_ring="Hetairoi Ring"
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Haste"+10','Phys. dmg. taken-10%',}},	
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Crep. Earring",		
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"		
			})
	
	sets.TP.Amanomurakumo.LowACC.AM.STP = set_combine(sets.TP.Amanomurakumo.LowACC,{
--		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
--		neck="Moonlight Nodowa",
--		right_ear="Balder Earring +1",
--		right_ring="Hetairoi Ring"
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Haste"+10','Phys. dmg. taken-10%',}},	
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Crep. Earring",		
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"	
			})
	
	sets.TP.Amanomurakumo.MidACC.AM.STP = set_combine(sets.TP.Amanomurakumo.MidACC,{
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck="Moonlight Nodowa",
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"
			})
	
	sets.TP.Amanomurakumo.HighACC.AM.STP = set_combine(sets.TP.Amanomurakumo.HighACC,{
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck="Moonlight Nodowa",
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"
			})
	
	sets.TP.Amanomurakumo.MaxACC.AM.STP = set_combine(sets.TP.Amanomurakumo.MaxACC,{
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck="Moonlight Nodowa",
		right_ear="Balder Earring +1",
		right_ring="Hetairoi Ring"
			})
	
--||||||||||||||||||||||||||||||||||||||||--
--********** FUSENAIKYO TP SETS **********--
--||||||||||||||||||||||||||||||||||||||||--	
	
	-- Fusenaikyo(Auspice Down) TP Sets --
	sets.TP.Fusen = {
		ammo="Aurgelmir Orb +1",
		head="Ken. Jinpachi +1",
		body="Dagon Breast.",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},	
			}		
		
	sets.TP.Fusen.LowACC = set_combine(sets.TP.Fusen,{})	
	
	sets.TP.Fusen.MidACC = set_combine(sets.TP.Fusen.LowACC,{})
				
	sets.TP.Fusen.HighACC = set_combine(sets.TP.Fusen.MidACC,{})
				
	sets.TP.Fusen.MaxACC = set_combine(sets.TP.Fusen.HighACC,{})

	-- Fusenaikyo(Auspice Up) TP Sets --

	sets.TP.Fusen.Auspice = set_combine(sets.TP.Fusen,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
	
	sets.TP.Fusen.LowACC.Auspice = set_combine(sets.TP.Fusen.Auspice,{})
			
	sets.TP.Fusen.MidACC.Auspice = set_combine(sets.TP.Fusen.Auspice,{})
			
	sets.TP.Fusen.HighACC.Auspice = set_combine(sets.TP.Fusen.Auspice,{})
			
	sets.TP.Fusen.MaxACC.Auspice = set_combine(sets.TP.Fusen.Auspice,{})

	-- Fusenaikyo(Auspice Down: SAM Roll) TP Sets --
	sets.TP.Fusen.STP = set_combine(sets.TP.Fusen,{})
	
	sets.TP.Fusen.LowACC.STP = set_combine(sets.TP.Fusen.LowACC,{})
	
	sets.TP.Fusen.MidACC.STP = set_combine(sets.TP.Fusen.MidACC,{})
	
	sets.TP.Fusen.HighACC.STP = set_combine(sets.TP.Fusen.HighACC,{legs="Wakido Haidate +3"})
	
	sets.TP.Fusen.MaxACC.STP = set_combine(sets.TP.Fusen.MaxACC,{})

	-- Fusenaikyo(Auspice Up: SAM Roll) TP Sets --
	sets.TP.Fusen.Auspice.STP = set_combine(sets.TP.Fusen,{})
	
	sets.TP.Fusen.LowACC.Auspice.STP = set_combine(sets.TP.Fusen.LowACC,{})
	
	sets.TP.Fusen.MidACC.Auspice.STP = set_combine(sets.TP.Fusen.MidACC,{})
	
	sets.TP.Fusen.HighACC.Auspice.STP = set_combine(sets.TP.Fusen.HighACC,{legs="Wakido Haidate +3"})
	
	sets.TP.Fusen.MaxACC.Auspice.STP = set_combine(sets.TP.Fusen.MaxACC,{})	

--||||||||||||||||||||||||||||||||||||||||||--
--********** KOGARASUMARU TP SETS **********--
--||||||||||||||||||||||||||||||||||||||||||--		
	
	-- Kogarasumaru(AM3 Down) TP Sets --
	sets.TP.Kogarasumaru = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Ken. Samue +1",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet="Flam. Gambieras +2",	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		right_ear="Balder Earring +1",
		ring1="Niqmaddu Ring",
		ring2="Petrov Ring"
			}
				
	sets.TP.Kogarasumaru.LowACC = set_combine(sets.TP.Kogarasumaru,{})	
	
	sets.TP.Kogarasumaru.MidACC = set_combine(sets.TP.Kogarasumaru.LowACC,{})
	
	sets.TP.Kogarasumaru.HighACC = set_combine(sets.TP.Kogarasumaru.MidACC,{})
	
	sets.TP.Kogarasumaru.MaxACC = set_combine(sets.TP.Kogarasumaru.HighACC,{})
			
	-- Kogarasumaru(AM3 Up) TP Sets --
	sets.TP.Kogarasumaru.AM3 = set_combine(sets.TP.Kogarasumaru,{feet="Wakido Sune. +3"})
	
	sets.TP.Kogarasumaru.LowACC.AM3 = set_combine(sets.TP.Kogarasumaru.LowACC,{feet="Wakido Sune. +3"})
	
	sets.TP.Kogarasumaru.MidACC.AM3 = set_combine(sets.TP.Kogarasumaru.MidACC,{})
	
	sets.TP.Kogarasumaru.HighACC.AM3 = set_combine(sets.TP.Kogarasumaru.HighACC,{})
	
	sets.TP.Kogarasumaru.MaxACC.AM3 = set_combine(sets.TP.Kogarasumaru.MaxACC,{})

	-- Kogarasumaru(AM3 Down: SAM Roll) TP Sets --
	sets.TP.Kogarasumaru.STP = set_combine(sets.TP.Kogarasumaru,{})
	
	sets.TP.Kogarasumaru.LowACC.STP = set_combine(sets.TP.Kogarasumaru.LowACC,{})
	
	sets.TP.Kogarasumaru.MidACC.STP = set_combine(sets.TP.Kogarasumaru.MidACC,{})
	
	sets.TP.Kogarasumaru.HighACC.STP = set_combine(sets.TP.Kogarasumaru.HighACC,{})
	
	sets.TP.Kogarasumaru.MaxACC.STP = set_combine(sets.TP.Kogarasumaru.MaxACC,{})

	-- Kogarasumaru(AM3 Up: SAM Roll) TP Sets --
	sets.TP.Kogarasumaru.AM3.STP = set_combine(sets.TP.Kogarasumaru.AM3,{})
	
	sets.TP.Kogarasumaru.LowACC.AM3.STP = set_combine(sets.TP.Kogarasumaru.LowACC.AM3,{})
	
	sets.TP.Kogarasumaru.MidACC.AM3.STP = set_combine(sets.TP.Kogarasumaru.MidACC.AM3,{})
	
	sets.TP.Kogarasumaru.HighACC.AM3.STP = set_combine(sets.TP.Kogarasumaru.HighACC.AM3,{})
	
	sets.TP.Kogarasumaru.MaxACC.AM3.STP = set_combine(sets.TP.Kogarasumaru.MaxACC.AM3,{})	
	
--||||||||||||||||||||||||||||||||||||--
--********** YOICHI TP SETS **********--
--||||||||||||||||||||||||||||||||||||--		
	
	-- Yoichi TP Sets --
	sets.TP.Yoichi = {
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		right_ear="Balder Earring +1",
		ring1="Niqmaddu Ring",
		ring2="Petrov Ring"
			}
	
	sets.TP.Yoichi.LowACC = set_combine(sets.TP.Yoichi,{})
	
	sets.TP.Yoichi.MidACC = set_combine(sets.TP.Yoichi.LowACC,{})
	
	sets.TP.Yoichi.HighACC = set_combine(sets.TP.Yoichi.MidACC,{})
	
	sets.TP.Yoichi.MaxACC = set_combine(sets.TP.Yoichi.HighACC,{})
	

	-- Yoichi(SAM Roll) TP Sets --
	sets.TP.Yoichi.STP = set_combine(sets.TP.Yoichi,{})
	
	sets.TP.Yoichi.LowACC.STP = set_combine(sets.TP.Yoichi.LowACC,{})
	
	sets.TP.Yoichi.MidACC.STP = set_combine(sets.TP.Yoichi.MidACC,{})
	
	sets.TP.Yoichi.HighACC.STP = set_combine(sets.TP.Yoichi.HighACC,{})
	
	sets.TP.Yoichi.MaxACC.STP = set_combine(sets.TP.Yoichi.MaxACC,{})

--||||||||||||||||||||||||||||||||||--
--********** DOJI TP SETS **********--
--||||||||||||||||||||||||||||||||||--	
	
	-- Doji TP Sets --
	sets.TP.Doji = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Ken. Samue +1",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet="Flam. Gambieras +2",	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		right_ear="Balder Earring +1",
		ring1="Niqmaddu Ring",
		ring2="Petrov Ring"
			}	
			
	sets.TP.Doji.LowACC = set_combine(sets.TP.Doji,{})	
	
	sets.TP.Doji.MidACC = set_combine(sets.TP.Doji.LowACC,{})
	
	sets.TP.Doji.HighACC = set_combine(sets.TP.Doji.MidACC,{})
	
	sets.TP.Doji.MaxACC = set_combine(sets.TP.Doji.HighACC,{})
	
			
	-- Doji(SAM Roll) TP Sets --
	sets.TP.Doji.STP = set_combine(sets.TP.Doji,{})
	
	sets.TP.Doji.LowACC.STP = set_combine(sets.TP.Doji.LowACC,{})
	
	sets.TP.Doji.MidACC.STP = set_combine(sets.TP.Doji.MidACC,{})
	
	sets.TP.Doji.HighACC.STP = set_combine(sets.TP.Doji.HighACC,{})
	
	sets.TP.Doji.MaxACC.STP = set_combine(sets.TP.Doji.MaxACC,{})

--|||||||||||||||||||||||||||||||||||||--
--********** POLEARM TP SETS **********--
--|||||||||||||||||||||||||||||||||||||--	
	
	-- Polearm TP Sets --
	
--ACC baseline: 1211
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:		
	sets.TP.Polearm = {
		main="Shining One",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Tatena. Harama. +1", augments={'Path: A',}},
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},
		neck="Moonlight Nodowa",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Balder Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Hetairoi Ring",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}		
		
	sets.TP.Polearm.LowACC = set_combine(sets.TP.Polearm,{})	
	
	sets.TP.Polearm.MidACC = set_combine(sets.TP.Polearm.LowACC,{})
				
	sets.TP.Polearm.HighACC = set_combine(sets.TP.Polearm.MidACC,{})
				
	sets.TP.Polearm.MaxACC = set_combine(sets.TP.Polearm.HighACC,{})

	-- Polearm(SAM Roll) TP Sets --
	sets.TP.Polearm.STP = set_combine(sets.TP.Polearm,{})
	
	sets.TP.Polearm.LowACC.STP = set_combine(sets.TP.Polearm.LowACC,{})
	
	sets.TP.Polearm.MidACC.STP = set_combine(sets.TP.Polearm.MidACC,{})
	
	sets.TP.Polearm.HighACC.STP = set_combine(sets.TP.Polearm.HighACC,{})
	
	sets.TP.Polearm.MaxACC.STP = set_combine(sets.TP.Polearm.MaxACC,{})		
	
--||||||||||||||||||||||||||||||||||||--
--********** SOBORO TP SETS **********--
--||||||||||||||||||||||||||||||||||||--	
	
	-- Soboro TP Sets --
	sets.TP.Soboro = {
		main="Soboro Sukehiro",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Digni. Earring",
		left_ring="Regal Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}		
		
	sets.TP.Soboro.LowACC = set_combine(sets.TP.Soboro,{})	
	
	sets.TP.Soboro.MidACC = set_combine(sets.TP.Soboro.LowACC,{})
				
	sets.TP.Soboro.HighACC = set_combine(sets.TP.Soboro.MidACC,{})
				
	sets.TP.Soboro.MaxACC = set_combine(sets.TP.Soboro.HighACC,{})

	-- Soboro(SAM Roll) TP Sets --
	sets.TP.Soboro.STP = set_combine(sets.TP.Soboro,{})
	
	sets.TP.Soboro.LowACC.STP = set_combine(sets.TP.Soboro.LowACC,{})
	
	sets.TP.Soboro.MidACC.STP = set_combine(sets.TP.Soboro.MidACC,{})
	
	sets.TP.Soboro.HighACC.STP = set_combine(sets.TP.Soboro.HighACC,{legs="Wakido Haidate +3"})
	
	sets.TP.Soboro.MaxACC.STP = set_combine(sets.TP.Soboro.MaxACC,{})
	
--||||||||||||||||||||||||||||||||||||||--
--********** NORIFUSA TP SETS **********--
--||||||||||||||||||||||||||||||||||||||--	
	
	-- Norifusa TP Sets --
	sets.TP.Norifusa = {
		head="Blistering Sallet +1", --10
		body="Ken. Samue +1", --9
		hands="Flam. Manopolas +2", --8
		legs="Ken. Hakama +1", --7
		feet="Ken. Sune-Ate +1", --5
		neck="Nefarious Collar +1", --3
		waist="Gerdr Belt", --3
		left_ear="Telos Earring", --0
		right_ear="Balder Earring +1", --0
		left_ring="Niqmaddu Ring", --0
		right_ring="Hetairoi Ring", --1
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10','Phys. dmg. taken-10%',}} --10
			}		
		
	sets.TP.Norifusa.LowACC = set_combine(sets.TP.Norifusa,{})	
	
	sets.TP.Norifusa.MidACC = set_combine(sets.TP.Norifusa.LowACC,{})
				
	sets.TP.Norifusa.HighACC = set_combine(sets.TP.Norifusa.MidACC,{})
				
	sets.TP.Norifusa.MaxACC = set_combine(sets.TP.Norifusa.HighACC,{})	
	
	-- Norifusa(SAM Roll) TP Sets --
	sets.TP.Norifusa.STP = set_combine(sets.TP.Norifusa,{})
	
	sets.TP.Norifusa.LowACC.STP = set_combine(sets.TP.Norifusa.LowACC,{})
	
	sets.TP.Norifusa.MidACC.STP = set_combine(sets.TP.Norifusa.MidACC,{})
	
	sets.TP.Norifusa.HighACC.STP = set_combine(sets.TP.Norifusa.HighACC,{legs="Wakido Haidate +3"})
	
	sets.TP.Norifusa.MaxACC.STP = set_combine(sets.TP.Norifusa.MaxACC,{})
	
--||||||||||||||||||||||||||||||||||||||||--
--********** ALTERNATE TP  SETS **********--
--||||||||||||||||||||||||||||||||||||||||--	

--ACC baseline: 1247
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:
--PDT: 16%
--MDT: 0%
--DT: 18%	
	-- Hybrid Sets --
	sets.TP.Hybrid = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Kasuga Domaru +3",
		hands="Wakido Kote +3",
		legs="Kasuga Haidate +3",
--		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet="Mpaca's Boots",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Defending Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
	
	sets.TP.Hybrid.LowACC = set_combine(sets.TP.Hybrid,{})
	
	sets.TP.Hybrid.MidACC = set_combine(sets.TP.Hybrid.LowACC,{})
	
	sets.TP.Hybrid.HighACC = set_combine(sets.TP.Hybrid.MidACC,{})
	
	sets.TP.Hybrid.MaxACC = set_combine(sets.TP.Hybrid.HighACC,{})	
	
--ACC baseline: 1289
--ACC w/ Shypar Normal:  
--ACC w/ Shypar Acc: 
--Notes:
--PDT: 
--MDT: 
--DT: 
-- Using higher acc tiers for more DT/PDT/MDT variants		
	-- MEVA Sets --
	sets.TP.MEVA = {
		ammo="Staunch Tathlum +1",
		head="Ken. Jinpachi +1",
		body="Ken. Samue +1",
		hands="Ken. Tekko +1",
		legs="Ken. Hakama +1",
		feet="Ken. Sune-Ate +1",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Eabani Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Mag. Evasion+15',}}
			}
	
	sets.TP.MEVA.LowACC = set_combine(sets.TP.MEVA,{})
	
	sets.TP.MEVA.MidACC = set_combine(sets.TP.MEVA.LowACC,{
		ammo="Staunch Tathlum +1",
		head="Ken. Jinpachi +1",
		body="Ken. Samue +1",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet="Ken. Sune-Ate +1",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Defending Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Mag. Evasion+15',}}
			})
	
	sets.TP.MEVA.HighACC = set_combine(sets.TP.MEVA.MidACC,{})
	
	sets.TP.MEVA.MaxACC = set_combine(sets.TP.MEVA.HighACC,{})		
	
	-- Subtle Blow Sets --
	sets.TP.SB = {
		ammo="Aurgelmir Orb +1",
		head="Ken. Jinpachi +1",
		body="Dagon Breast.",
		hands="Ken. Tekko +1",
		legs="Mpaca's Hose",
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ninurta's Sash",
		left_ear="Telos Earring",
		right_ear="Digni. Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
	
	sets.TP.SB.LowACC = set_combine(sets.TP.SB,{})
	
	sets.TP.SB.MidACC = set_combine(sets.TP.SB.LowACC,{feet="Ken. Sune-ate +1"})
	
	sets.TP.SB.HighACC = set_combine(sets.TP.SB.MidACC,{})
	
	sets.TP.SB.MaxACC = set_combine(sets.TP.SB.HighACC,{})	
	
	-- Subtle Blow Sets w/ Auspice (assumes SB+25[AF3 Feet+1] because cmon now...) --
	sets.TP.SB.Auspice = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','"Store TP"+5','"Subtle Blow"+8',}},
		neck="Sam. Nodowa +2",
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
	
	sets.TP.SB.Auspice.LowACC = set_combine(sets.TP.SB.Auspice,{})
	
	sets.TP.SB.Auspice.MidACC = set_combine(sets.TP.SB.Auspice.LowACC,{feet="Ken. Sune-ate +1"})
	
	sets.TP.SB.Auspice.HighACC = set_combine(sets.TP.SB.Auspice.MidACC,{})
	
	sets.TP.SB.Auspice.MaxACC = set_combine(sets.TP.SB.Auspice.HighACC,{})	
	
	-- Seigan TP Set --
	sets.TP.Seigan = {
		ammo="Aurgelmir Orb +1",
		head="Kasuga Kabuto +3",
		body="Mpaca's Doublet",
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck="Moonlight Nodowa",
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}}
			}

	-- Third Eye TP Set --
	sets.TP['Third Eye'] = {
		ammo="Aurgelmir Orb +1",	
		head="Kasuga Kabuto +3",
		body="Wakido Domaru +3",
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},
		legs={ name="Sakonji Haidate +3", augments={'Enhances "Shikikoyo" effect',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck="Moonlight Nodowa",
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}}
			}
			
	sets.TP['Third Eye'].Koga = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},
		legs={ name="Sakonji Haidate +3", augments={'Enhances "Shikikoyo" effect',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Defending Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}	
			}			

--|||||||||||||||||||||||||||||||||||||||||--
--********** UTILITY / MISC SETS **********--
--|||||||||||||||||||||||||||||||||||||||||--

	sets.PDT = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Mpaca's Gloves",
		legs="Mpaca's Hose",
		feet="Mpaca's Boots",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Defending Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}},
			}			

	sets.PDT.Hasso = set_combine(sets.PDT,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs="Mpaca's Hose",
		feet="Mpaca's Boots",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}},
			})
			
	sets.PDT.Seigan = set_combine(sets.PDT,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Mpaca's Doublet",
		hands="Mpaca's Gloves",
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet="Mpaca's Boots",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}},
			})			

	sets.MDT = {
		ammo="Staunch Tathlum +1",
		head={ name="Loess Barbuta +1", augments={'Path: A',}},
		body="Wakido Domaru +3",
		hands="Ken. Tekko +1",
		legs="Ken. Hakama +1",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist="Carrier's Sash",
		left_ear="Sanare Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Defending Ring",
		right_ring="Shadow Ring",
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Phys. dmg. taken-10%',}},
			}
			
	sets.MDT.ShellraV = {
		ammo="Staunch Tathlum +1",
		head="Nyame Helm",
		body="Sacro Breastplate",
		hands="Nyame Gauntlets",
		legs="Ken. Hakama +1",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist="Flume Belt +1",
		left_ear="Sanare Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Defending Ring",
		right_ring="Shadow Ring",
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Phys. dmg. taken-10%',}},
			}
			
	sets.HP = {
		ammo="Staunch Tathlum +1",
		head={ name="Loess Barbuta +1", augments={'Path: A',}},
		body="Sacro Breastplate",
		hands="Regal Cpt. Gloves",
		legs="Ken. Hakama +1",
		feet={ name="Amm Greaves", augments={'HP+50','VIT+10','Accuracy+15','Damage taken-2%',}},
		neck={ name="Unmoving Collar +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Tuisto Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Eihwaz Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back="Moonlight Cape",
			}	

	sets.HP.Hasso = set_combine(sets.HP,{
		ammo="Staunch Tathlum +1",
		head={ name="Loess Barbuta +1", augments={'Path: A',}},
		body="Sacro Breastplate",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet={ name="Amm Greaves", augments={'HP+50','VIT+10','Accuracy+15','Damage taken-2%',}},
		neck={ name="Unmoving Collar +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Tuisto Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Eihwaz Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back="Moonlight Cape",
			})		

	sets.HP.Seigan = set_combine(sets.PDT,{
		ammo="Staunch Tathlum +1",
		head={ name="Loess Barbuta +1", augments={'Path: A',}},
		body="Sacro Breastplate",
		hands="Regal Cpt. Gloves",
		legs="Ken. Hakama +1",
		feet={ name="Amm Greaves", augments={'HP+50','VIT+10','Accuracy+15','Damage taken-2%',}},
		neck={ name="Unmoving Collar +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Tuisto Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Eihwaz Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back="Moonlight Cape",
			})	

	sets.Cursna = {
		ammo="Staunch Tathlum +1",
		head={ name="Loess Barbuta +1", augments={'Path: A',}},
		body="Wakido Domaru +3",
		hands="Mpaca's Gloves",
		legs="Mpaca's Hose",
		feet="Ken. Sune-Ate +1",
		neck="Nicander's Necklace",
		waist="Gishdubar Sash",
		left_ear="Telos Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Eshmun's Ring",
		right_ring="Eshmun's Ring",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Terror = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Ken. Samue +1",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet={ name="Founder's Greaves", augments={'VIT+8','Accuracy+13','"Mag.Atk.Bns."+14','Mag. Evasion+14',}},	
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Kasuga Earring +1",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}	
			}

--||||||||||||||||||||||||||||||||||||||--
--********** WEAPONSKILL SETS **********--
--||||||||||||||||||||||||||||||||||||||--			
			
	-- WS Base Set --
	sets.WS = {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Karieyh Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}

--**|| TACHI: FUDO ||**--			

	sets.WS["Tachi: Fudo"] = {
		ammo="Knobkierrie",
		head="Mpaca's Cap",
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
--		left_ring="Epaminondas's Ring",
		left_ring="Cornelia's Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}
	
	sets.WS["Tachi: Fudo"].LowACC = set_combine(sets.WS["Tachi: Fudo"],{})
	
	sets.WS["Tachi: Fudo"].MidACC = set_combine(sets.WS["Tachi: Fudo"].LowACC,{})	
	
	sets.WS["Tachi: Fudo"].HighACC = set_combine(sets.WS["Tachi: Fudo"].MidACC,{
		ammo="Knobkierrie",
		head="Mpaca's Cap",
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},	
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
		left_ring="Regal Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			})
	
	sets.WS["Tachi: Fudo"].MaxACC = set_combine(sets.WS["Tachi: Fudo"].HighACC,{})	

	-- Tachi: Fudo(SAM Roll) Sets --
	sets.WS["Tachi: Fudo"].STP = set_combine(sets.WS["Tachi: Fudo"],{})
	
	sets.WS["Tachi: Fudo"].LowACC.STP = set_combine(sets.WS["Tachi: Fudo"].LowACC,{})
	
	sets.WS["Tachi: Fudo"].MidACC.STP = set_combine(sets.WS["Tachi: Fudo"].MidACC,{})
	
	sets.WS["Tachi: Fudo"].HighACC.STP = set_combine(sets.WS["Tachi: Fudo"].HighACC,{})
	
	sets.WS["Tachi: Fudo"].MaxACC.STP = set_combine(sets.WS["Tachi: Fudo"].MaxACC,{})

	-- Tachi: Fudo(Attack) Set --
	sets.WS["Tachi: Fudo"].ATT = set_combine(sets.WS["Tachi: Fudo"],{})	
	
--**|| TACHI: KAITEN ||**--

	sets.WS["Tachi: Kaiten"] = {
		ammo="Knobkierrie",
		head="Nyame Helm",			
		body="Sakonji Domaru +3",
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},		
		ear1="Lugra Earring +1",
		ear2="Thrud Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"
			}
	
	sets.WS["Tachi: Kaiten"].LowACC = set_combine(sets.WS["Tachi: Kaiten"],{})
	
	sets.WS["Tachi: Kaiten"].MidACC = set_combine(sets.WS["Tachi: Kaiten"].LowACC,{})
	
	sets.WS["Tachi: Kaiten"].HighACC = set_combine(sets.WS["Tachi: Kaiten"].MidACC,{
		ammo="Knobkierrie",
		head="Nyame Helm",		
		body="Sakonji Domaru +3",
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Fotia Belt",			
		ear1="Ishvara Earring",
		ear2="Cessance Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"	
			})
	
	sets.WS["Tachi: Kaiten"].MaxACC = set_combine(sets.WS["Tachi: Kaiten"].HighACC,{
		ammo="Knobkierrie",
		head="Nyame Helm",			
		body="Sakonji Domaru +3",
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Fotia Belt",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"
			})

	-- Tachi: Kaiten(SAM Roll) Sets --
	sets.WS["Tachi: Kaiten"].STP = set_combine(sets.WS["Tachi: Kaiten"],{})
	sets.WS["Tachi: Kaiten"].LowACC.STP = set_combine(sets.WS["Tachi: Kaiten"].LowACC,{})
	sets.WS["Tachi: Kaiten"].MidACC.STP = set_combine(sets.WS["Tachi: Kaiten"].MidACC,{})
	sets.WS["Tachi: Kaiten"].HighACC.STP = set_combine(sets.WS["Tachi: Kaiten"].HighACC,{})
	sets.WS["Tachi: Kaiten"].MaxACC.STP = set_combine(sets.WS["Tachi: Kaiten"].MaxACC,{})

	-- Tachi: Kaiten(Attack) Set --
	sets.WS["Tachi: Kaiten"].ATT = set_combine(sets.WS["Tachi: Kaiten"],{})		
	
--**|| TACHI: SHOHA ||**--		
		
	sets.WS["Tachi: Shoha"] = {
		ammo="Knobkierrie",
		head="Mpaca's Cap",			
		body="Sakonji Domaru +3",
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},				
		ear1="Moonshade Earring",
		ear2="Thrud Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"	
			}
	
	sets.WS["Tachi: Shoha"].LowACC = set_combine(sets.WS["Tachi: Shoha"],{})
	
	sets.WS["Tachi: Shoha"].MidACC = set_combine(sets.WS["Tachi: Shoha"].LowACC,{})
	
	sets.WS["Tachi: Shoha"].HighACC = set_combine(sets.WS["Tachi: Shoha"].MidACC,{})
	
	sets.WS["Tachi: Shoha"].MaxACC = set_combine(sets.WS["Tachi: Shoha"].HighACC,{})

	-- Tachi: Shoha(SAM Roll) Sets --
	sets.WS["Tachi: Shoha"].STP = set_combine(sets.WS["Tachi: Shoha"],{})
	sets.WS["Tachi: Shoha"].LowACC.STP = set_combine(sets.WS["Tachi: Shoha"].LowACC,{})
	sets.WS["Tachi: Shoha"].MidACC.STP = set_combine(sets.WS["Tachi: Shoha"].MidACC,{})
	sets.WS["Tachi: Shoha"].HighACC.STP = set_combine(sets.WS["Tachi: Shoha"].HighACC,{})
	sets.WS["Tachi: Shoha"].MaxACC.STP = set_combine(sets.WS["Tachi: Shoha"].MaxACC,{})
	
	-- Tachi: Shoha(Attack) Set --
	sets.WS["Tachi: Shoha"].ATT = set_combine(sets.WS["Tachi: Shoha"],{})	
		
--**|| TACHI: JINPU ||**--			

	sets.WS["Tachi: Jinpu"] = {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},		
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Orpheus's Sash",			
		ear1="Moonshade Earring",
		ear2="Friomisi Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"
			}
	
	sets.WS["Tachi: Jinpu"].LowACC = set_combine(sets.WS["Tachi: Jinpu"],{})
	
	sets.WS["Tachi: Jinpu"].MidACC = set_combine(sets.WS["Tachi: Jinpu"].LowACC,{})
	
	sets.WS["Tachi: Jinpu"].HighACC = set_combine(sets.WS["Tachi: Jinpu"].MidACC,{})
	
	sets.WS["Tachi: Jinpu"].MaxACC = set_combine(sets.WS["Tachi: Jinpu"].HighACC,{})
	
--**|| TACHI: KAGERO ||**--			

	sets.WS["Tachi: Kagero"] = {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},		
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Orpheus's Sash",			
		ear1="Moonshade Earring",
		ear2="Friomisi Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"
			}
	
	sets.WS["Tachi: Kagero"].LowACC = set_combine(sets.WS["Tachi: Kagero"],{})
	
	sets.WS["Tachi: Kagero"].MidACC = set_combine(sets.WS["Tachi: Kagero"].LowACC,{})
	
	sets.WS["Tachi: Kagero"].HighACC = set_combine(sets.WS["Tachi: Kagero"].MidACC,{})
	
	sets.WS["Tachi: Kagero"].MaxACC = set_combine(sets.WS["Tachi: Kagero"].HighACC,{})	
	
--**|| TACHI: KOKI ||**--			

	sets.WS["Tachi: Koki"] = {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},		
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Orpheus's Sash",			
		ear1="Moonshade Earring",
		ear2="Friomisi Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"
			}
	
	sets.WS["Tachi: Koki"].LowACC = set_combine(sets.WS["Tachi: Koki"],{})
	
	sets.WS["Tachi: Koki"].MidACC = set_combine(sets.WS["Tachi: Koki"].LowACC,{})
	
	sets.WS["Tachi: Koki"].HighACC = set_combine(sets.WS["Tachi: Koki"].MidACC,{})
	
	sets.WS["Tachi: Koki"].MaxACC = set_combine(sets.WS["Tachi: Koki"].HighACC,{})	

--**|| TACHI: RANA ||**--		

	sets.WS["Tachi: Rana"] = {
		ammo="Knobkierrie",
		head="Nyame Helm",			
		body="Sakonji Domaru +3",
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Fotia Belt",				
		ear1="Telos Earring",
		ear2="Thrud Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring"
			}

	sets.WS["Tachi: Rana"].LowACC = set_combine(sets.WS["Tachi: Rana"],{})				
	
	sets.WS["Tachi: Rana"].MidACC = set_combine(sets.WS["Tachi: Rana"].LowACC,{})
	
	sets.WS["Tachi: Rana"].HighACC = set_combine(sets.WS["Tachi: Rana"].MidACC,{})
	
	sets.WS["Tachi: Rana"].MaxACC = set_combine(sets.WS["Tachi: Rana"].HighACC,{})

	-- Tachi: Rana(SAM Roll) Sets --
	sets.WS["Tachi: Rana"].STP = set_combine(sets.WS["Tachi: Rana"],{})
	sets.WS["Tachi: Rana"].LowACC.STP = set_combine(sets.WS["Tachi: Rana"].LowACC,{})
	sets.WS["Tachi: Rana"].MidACC.STP = set_combine(sets.WS["Tachi: Rana"].MidACC,{})
	sets.WS["Tachi: Rana"].HighACC.STP = set_combine(sets.WS["Tachi: Rana"].HighACC,{})
	sets.WS["Tachi: Rana"].MaxACC.STP = set_combine(sets.WS["Tachi: Rana"].MaxACC,{})
	
	-- Tachi: Rana(Attack) Set --
	sets.WS["Tachi: Rana"].ATT = set_combine(sets.WS["Tachi: Rana"],{})

--**|| TACHI: AHEGA ||**--	
	
	sets.WS["Tachi: Ageha"] = {
		ammo="Pemphredo Tathlum",
		head="Kasuga Kabuto +3",
		body="Kasuga Domaru +3",
		hands="Kasuga Kote +3",
		legs="Kasuga Haidate +3",
		feet="Kas. Sune-Ate +3",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Eschan Stone",
		left_ear="Crep. Earring",
		right_ear="Digni. Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}			
	
	sets.WS["Tachi: Ageha"].LowACC = set_combine(sets.WS["Tachi: Ageha"],{})
	
	sets.WS["Tachi: Ageha"].MidACC = set_combine(sets.WS["Tachi: Ageha"].LowACC,{})
	
	sets.WS["Tachi: Ageha"].HighACC = set_combine(sets.WS["Tachi: Ageha"].MidACC,{})
	
	sets.WS["Tachi: Ageha"].MaxACC = set_combine(sets.WS["Tachi: Ageha"].HighACC,{})

--**|| TACHI: GEKKO ||**--	
	
	sets.WS["Tachi: Gekko"] = {
		ammo="Pemphredo Tathlum",
		head="Kasuga Kabuto +3",
		body="Kasuga Domaru +3",
		hands="Kasuga Kote +3",
		legs="Kasuga Haidate +3",
		feet="Kas. Sune-Ate +3",
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Eschan Stone",
		left_ear="Crep. Earring",
		right_ear="Digni. Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}			
	
	sets.WS["Tachi: Gekko"].LowACC = set_combine(sets.WS["Tachi: Gekko"],{})
	
	sets.WS["Tachi: Gekko"].MidACC = set_combine(sets.WS["Tachi: Gekko"].LowACC,{})
	
	sets.WS["Tachi: Gekko"].HighACC = set_combine(sets.WS["Tachi: Gekko"].MidACC,{})
	
	sets.WS["Tachi: Gekko"].MaxACC = set_combine(sets.WS["Tachi: Gekko"].HighACC,{})
		
--**|| TACHI: ENPI ||**--

	sets.WS["Tachi: Enpi"] = {
		ammo="Knobkierrie",
		head="Mpaca's Cap",
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Nyame Gauntlets",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}			
	
	sets.WS["Tachi: Enpi"].LowACC = set_combine(sets.WS["Tachi: Enpi"],{})
	
	sets.WS["Tachi: Enpi"].MidACC = set_combine(sets.WS["Tachi: Enpi"].LowACC,{})
	
	sets.WS["Tachi: Enpi"].HighACC = set_combine(sets.WS["Tachi: Enpi"].MidACC,{})
	
	sets.WS["Tachi: Enpi"].MaxACC = set_combine(sets.WS["Tachi: Enpi"].HighACC,{})

--**|| NAMAS ARROW ||**--

	sets.WS["Namas Arrow"] = {
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Kasuga Kote +3",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Telos Earring",
		right_ear="Thrud Earring",
		left_ring="Regal Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Rng.Acc.+20 Rng.Atk.+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}

	sets.WS["Namas Arrow"].LowACC = set_combine(sets.WS["Namas Arrow"],{})				
	
	sets.WS["Namas Arrow"].MidACC = set_combine(sets.WS["Namas Arrow"].LowACC,{})
	
	sets.WS["Namas Arrow"].HighACC = set_combine(sets.WS["Namas Arrow"].MidACC,{})
	
	sets.WS["Namas Arrow"].MaxACC = set_combine(sets.WS["Namas Arrow"].HighACC,{})

--**|| APEX ARROW ||**--

	sets.WS["Apex Arrow"] = {
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Kasuga Kote +3",
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Telos Earring",
		right_ear="Thrud Earring",
		left_ring="Regal Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Rng.Acc.+20 Rng.Atk.+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},	
			}
	
	sets.WS["Apex Arrow"].LowACC = set_combine(sets.WS["Apex Arrow"],{})
	
	sets.WS["Apex Arrow"].MidACC = set_combine(sets.WS["Apex Arrow"].LowACC,{})
	
	sets.WS["Apex Arrow"].HighACC = set_combine(sets.WS["Apex Arrow"].MidACC,{})
	
	sets.WS["Apex Arrow"].MaxACC = set_combine(sets.WS["Apex Arrow"].HighACC,{})

--**|| IMPULSE DRIVE ||**--	

	sets.WS["Impulse Drive"] = {
		ammo="Knobkierrie",
		head="Mpaca's Cap",
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Kasuga Kote +3",
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}
	
	sets.WS["Impulse Drive"].LowACC = set_combine(sets.WS["Impulse Drive"],{})
	
	sets.WS["Impulse Drive"].MidACC = set_combine(sets.WS["Impulse Drive"].LowACC,{})
	
	sets.WS["Impulse Drive"].HighACC = set_combine(sets.WS["Impulse Drive"].MidACC,{})
	
	sets.WS["Impulse Drive"].MaxACC = set_combine(sets.WS["Impulse Drive"].HighACC,{})	
	
--**|| STARDIVER ||**--

	sets.WS["Stardiver"] = {
		ammo="Knobkierrie",
		head="Mpaca's Cap",
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands={ name="Ryuo Tekko +1", augments={'STR+12','DEX+12','Accuracy+20',}},
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
		left_ring="Regal Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
	
	sets.WS["Stardiver"].LowACC = set_combine(sets.WS["Stardiver"],{})
	
	sets.WS["Stardiver"].MidACC = set_combine(sets.WS["Stardiver"].LowACC,{})
	
	sets.WS["Stardiver"].HighACC = set_combine(sets.WS["Stardiver"].MidACC,{})
	
	sets.WS["Stardiver"].MaxACC = set_combine(sets.WS["Stardiver"].HighACC,{})	
	
--**|| SONIC THRUST ||**--

	sets.WS["Sonic Thrust"] = {
		ammo="Knobkierrie",
		head={ name="Blistering Sallet +1", augments={'Path: A',}},
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands={ name="Ryuo Tekko +1", augments={'STR+12','DEX+12','Accuracy+20',}},
		legs="Wakido Haidate +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Sroda Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}
	
	sets.WS["Sonic Thrust"].LowACC = set_combine(sets.WS["Sonic Thrust"],{})
	
	sets.WS["Sonic Thrust"].MidACC = set_combine(sets.WS["Sonic Thrust"].LowACC,{})
	
	sets.WS["Sonic Thrust"].HighACC = set_combine(sets.WS["Sonic Thrust"].MidACC,{})
	
	sets.WS["Sonic Thrust"].MaxACC = set_combine(sets.WS["Sonic Thrust"].HighACC,{})	
	
--||||||||||||||||||||||||||||||||||||||||||--
--********** JOB ABILITY SETS ETC **********--
--||||||||||||||||||||||||||||||||||||||||||--	
	
	sets.Enmity = {
		ammo="Sapience Orb",
		head="Loess Barbuta +1",
		body="Emet Harness +1",
		hands={ name="Acro Gauntlets", augments={'Mag. Evasion+14','Enmity+10','HP+44',}},
		legs={ name="Acro Breeches", augments={'Mag. Evasion+20','Enmity+10','HP+48',}},
		feet={ name="Acro Leggings", augments={'Mag. Evasion+14','Enmity+10','HP+49',}},
		neck="Unmoving Collar +1",
		waist="Trance Belt",
		left_ear="Trux Earring",
		right_ear="Cryptic Earring",
		left_ring="Eihwaz Ring",
		right_ring="Supershear Ring",
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Phys. dmg. taken-10%',}}
			}
			
	sets.JA = {}
			
	sets.JA.Meditate = set_combine(sets.Enmity,{
		head="Wakido Kabuto +3",
		hands="Sakonji Kote +3",
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}}
			})
	
	sets.JA["Warding Circle"] = set_combine(sets.Enmity,{head="Wakido Kabuto +3"})
	
	sets.JA["Blade Bash"] = set_combine(sets.Enmity,{hands="Sakonji Kote +3"})
	
	sets.JA.Shikikoyo = set_combine(sets.Enmity,{legs={ name="Sakonji Haidate +3", augments={'Enhances "Shikikoyo" effect',}}})	
	
	sets.JA["Provoke"] = set_combine(sets.Enmity,{})
	
	sets.JA["Jump"] = set_combine(sets.Enmity,{
		ammo="Paeapua",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Lugra Earring +1",
		right_ear="Balder Earring +1",
		left_ring="Niqmaddu Ring",		
		right_ring="Hetairoi Ring"
			})	
	
	sets.JA["High Jump"] = set_combine(sets.Enmity,{
		ammo="Paeapua",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Lugra Earring +1",
		right_ear="Balder Earring +1",
		left_ring="Niqmaddu Ring",		
		right_ring="Hetairoi Ring"
			})	

	sets.JA["Super Jump"] = set_combine(sets.Enmity,{
		ammo="Paeapua",
		head="Flam. Zucchetto +2",
		body="Tatena. Harama. +1",
		hands={ name="Tatena. Gote +1", augments={'Path: A',}},	
		legs={ name="Tatena. Haidate +1", augments={'Path: A',}},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',}},
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		neck={ name="Sam. Nodowa +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Lugra Earring +1",
		right_ear="Balder Earring +1",
		left_ring="Niqmaddu Ring",		
		right_ring="Hetairoi Ring"
			})				
	
	-- Waltz Set --
	sets.Waltz = {}

	sets.Precast = {}
	
	-- Fastcast Set --
	sets.Precast.FastCast = set_combine(sets.PDT,{
		ammo="Sapience Orb",
		head={ name="Acro Helm", augments={'Mag. Evasion+19','"Fast Cast"+3','HP+39',}},
		body="Sacro Breastplate",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs="Arjuna Breeches",
		feet={ name="Acro Leggings", augments={'Mag. Evasion+18','"Fast Cast"+3','HP+40',}},
		neck="Voltsurge Torque",
		waist="Flume Belt +1",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Prolix Ring",
		right_ring="Rahab Ring",
		back={ name="Smertrios's Mantle", augments={'"Fast Cast"+10',}}
			})

	sets.Midcast = {}
	
	-- Magic Haste Set --
	sets.Midcast.Haste = set_combine(sets.PDT,{})
	
	sets.Midcast.Flash = set_combine(sets.Enmity,{waist="Ioskeha Belt +1"})

	sets.Midcast.Foil = set_combine(sets.Enmity,{waist="Ioskeha Belt +1"})	

end
	
function pretarget(spell,action)
	if buffactive['Stun'] or buffactive['Petrify'] or buffactive['Sleep'] or buffactive['Terror'] then
		cancel_spell()
        return
		add_to_chat(28, 'Action Cancelled: [Enfeebled]')
	end
	if buffactive['Amnesia'] and spell.type == 'WeaponSkill' then
		cancel_spell()
        return
		add_to_chat(28, 'Weaponskill Cancelled: [Amnesia]')
	end
	if buffactive['Amnesia'] and spell.type == "JobAbility" then
		cancel_spell()
        return
		add_to_chat(28, 'Job Ability Cancelled: [Amnesia]')
	end	
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
    elseif spell.name ~= 'Ranged' and spell.type ~= 'WeaponSkill' then
        if spell.action_type == 'Ability' then
            if spell and (windower.ffxi.get_ability_recasts()[spell.recast_id] >= 1) then
				if spell.english == "Berserk" and buffactive.Berserk and buffactive.Aggressor then -- Change Aggressor To Warcry If Berserk & Aggressor are On --
					cancel_spell()
					send_command('input /ja "Warcry" <me>')
				elseif spell.english == "Berserk" and buffactive.Berserk then -- Change Berserk To Aggressor If Berserk Is On --
					cancel_spell()
					send_command('input /ja "Aggressor" <me>')					
				elseif spell.english == "Seigan" and buffactive.Seigan then -- Change Seigan To Third Eye If Seigan Is On --
					cancel_spell()
					send_command('input /ja "Third Eye" <me>')					
				elseif spell.english == "Hasso" and buffactive.Hasso then -- Change Hasso To Third Eye If Hasso Is On --
					cancel_spell()
					send_command('input /ja "Third Eye" <me>')		
				elseif spell.english == "Sekkanoki" and buffactive.Sekkanoki then -- Change Sekkanoki To Sengikori If Sekkanoki Is On --
					cancel_spell()
					send_command('input /ja "Sengikori" <me>') 
				else
					cancel_spell()
					add_to_chat(123, spell.name..' Canceled: [ On timer! ]')
					return
				end
            end
        elseif spell.action_type == 'Magic' then
            if spell and (windower.ffxi.get_spell_recasts()[spell.recast_id] >= 1) then
                cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [ On timer! ]')
                return
            end
        end					
	elseif spell.action_type == ' Ranged Attack' and spell.target.distance > 24.9 then
		cancel_spell()
		add_to_chat(123, spell.name..' Canceled: [Out of Range]')
		return
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' then
		if spell.skill == 'Archery' then
			if spell.target.distance > 16+target_distance then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [Out of Range]')
				return
			end	
-- Relic Auto-AM controls
		elseif WeaponArray[WeaponIndex] == "Amanomurakumo" then
			if spell.english ~="Tachi: Kaiten" and not buffactive["Aftermath"] and Auto_AM == 'Enabled' and player.tp >999 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Tachi: Kaiten]')
				send_command('input /ws "Tachi: Kaiten" <t>')
				return
			end
-- Mythic Auto-AM controls
		elseif WeaponArray[WeaponIndex] == "Kogarasumaru" then
			if spell.english ~="Tachi: Rana" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp >999 then
				if player.tp <3000 then
					cancel_spell()
					add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')
					return
				elseif player.tp > 2999 then
					cancel_spell()
					add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Tachi: Rana]')
					send_command('input /ws "Tachi: Rana" <t>')				
					return
				end
			elseif spell.english == "Tachi: Rana" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp < 3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
				return
			end		
-- Empyrean Auto-AM controls
		elseif WeaponArray[WeaponIndex] == "Masamune" then
			if spell.english ~="Tachi: Fudo" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp >999 then
				if player.tp <3000 then
					cancel_spell()
					add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')
					return
				elseif player.tp > 2999 then
					cancel_spell()
					add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Tachi: Fudo]')
					send_command('input /ws "Tachi: Fudo" <t>')				
					return
				end
			elseif spell.english == "Tachi: Fudo" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp < 3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
				return
			end					
		end
	end
end

function precast(spell,action)
	local check_ammo
	local check_ammo_count = 1	
	if spell.action_type == 'Ranged Attack' then
		check_ammo = player.equipment.ammo
		if player.equipment.ammo == 'empty' or player.inventory[check_ammo].count <= check_ammo_count then
			add_to_chat(123, spell.name..' Canceled: [Out of Ammo]')
			cancel_spell()
			return
		else
			equip(sets.Preshot)
			if player.inventory[check_ammo].count <= ammo_warning_limit and player.inventory[check_ammo].count > 1 and not warning then
				add_to_chat(8, '***** [Low Ammo Warning!] *****')
				warning = true
			elseif player.inventory[check_ammo].count > ammo_warning_limit and warning then
				warning = false
			end
		end		
	elseif spell.type == "WeaponSkill" then
		if player.status ~= 'Engaged' and spell.name ~= "Namas Arrow" then -- Cancel WS If You Are Not Engaged. Can Delete It If You Don't Need It --
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Disengaged]')
			return				
		elseif player.tp <1000 then
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Not enough TP...]')
			return		
		else
			equipSet = sets.WS
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end
			if Attack == 'ON' then
				equipSet = equipSet["ATT"]
			end
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
			if buffactive["Samurai Roll"] and equipSet["STP"] and Samurai_Roll == 'ON' then
				equipSet = equipSet["STP"]
			end
			if elements[spell.name] and elements[spell.name]:contains(world.day_element) then
				equipSet = set_combine(equipSet,elements.equip)
			end
			if buffactive.Sekkanoki then -- Equip Kasuga Kote +1 When Sekkanoki Is On --
				equipSet = set_combine(equipSet,{hands="Kasuga Kote +3"})
			end
			if buffactive.Sengikori then -- Equip Kas. Sune-Ate +1 When Sengikori Is On --
				equipSet = set_combine(equipSet,{feet="Kas. Sune-Ate +3"})
			end
			if buffactive['Reive Mark'] then -- Equip Adoulin Neck During Reive --
				equipSet = set_combine(equipSet,{})
			end
			if SkillchainMode == 'ON' then
				if spell.english == "Tachi: Kaiten" or spell.english == "Tachi: Fudo" then
					equipSet = set_combine(equipSet,sets.skillchain.equip.light)
				else
					equipSet = set_combine(equipSet,sets.skillchain.equip)
				end
			end		
			if TypeIndex == 1 and Elemental_WS_List:contains(spell.english) then
				if world.day_element == spell.element or world.weather_element == spell.element then
--				if world.weather_element == spell.element then				
					equipSet = set_combine(equipSet,sets.Obi[spell.element])
				end
			end			
			if TypeIndex == 1 and (spell.english == "Tachi: Fudo" or spell.english == "Impulse Drive") then 
				if player.tp > 1999 or buffactive.Sekkanoki or (player.tp > 1000 and buffactive.Hagakure) then		
					if world.time <= (7*60) or world.time >= (17*60) then
						if buffactive["Aftermath: Lv.3"] then
							equipSet = set_combine(equipSet,{head="Nyame Helm",ear1="Lugra Earring +1"}) 
						else
							equipSet = set_combine(equipSet,{head="Nyame Helm",ear1="Lugra Earring +1"}) 
						end
					else
						equipSet = set_combine(equipSet,{head="Nyame Helm",ear1="Lugra Earring +1"}) 
					end
				elseif buffactive["Aftermath: Lv.3"] and WeaponArray[WeaponIndex] == "Kogarasumaru" then
					if world.time <= (7*60) or world.time >= (17*60) then
						equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"}) 
					else
						equipSet = set_combine(equipSet,{}) 
					end
				end
			end
			if TypeIndex == 1 and (spell.english == "Tachi: Shoha" or spell.english == "Tachi: Kasha" or spell.english == "Tachi: Kaiten") and (player.tp > 2999 or buffactive.Sekkanoki or (player.tp > 1999 and buffactive.Hagakure)) then
				if world.time <= (7*60) or world.time >= (17*60) then
					equipSet = set_combine(equipSet,{head="Nyame Helm",ear1="Lugra Earring +1"}) -- 3000 TP or Sekkanoki or Hagakure(2000+ TP) - Equip Lugra Earring +1 From Dusk To Dawn --
				else
					equipSet = set_combine(equipSet,{head="Nyame Helm",ear1="Lugra Earring +1"}) -- 3000 TP or Sekkanoki or Hagakure(2000+ TP) - Equip Vulcan's Pearl / WSD earring(s)--
				end
			end
			if TypeIndex == 1 and spell.english == "Tachi: Rana" and (world.time <= (7*60) or world.time >= (17*60)) then -- Equip Lugra Earring +1 From Dusk To Dawn --
				equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"})
			end	
			if buffactive["Meikyo Shisui"] then
					equipSet = set_combine(equipSet,{feet="Sak. Sune-ate +3"}) -- Lock and combine in Relic+3 feet w/ Meiko active		
			end
			equip(equipSet)
		end
	elseif spell.type == "JobAbility" then
		if spell.english == "Meditate" and player.tp > 2200 then -- Cancel Meditate If TP Is Above 2200 --
			cancel_spell()
			add_to_chat(123, spell.name .. ' Canceled: ['..player.tp..' TP]')	
		elseif sets.JA[spell.english] then
			equip(sets.JA[spell.english])
		else
			equip(sets.Enmity)
		end
	elseif spell.action_type == 'Magic' then
		if spell.english == 'Utsusemi: Ni' then
			if buffactive['Copy Image (3)'] then
				cancel_spell()
				add_to_chat(123, spell.name .. ' Canceled: [3 Images]')
				return
			else
				equip(sets.Precast.FastCast)
			end
		else
			equip(sets.Precast.FastCast)
		end
	elseif spell.type == "Waltz" then
		equip(sets.Waltz)
	elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
	end
	if Twilight == 'Twilight' then
		equip(sets.Twilight)
	end
	set_priorities(gearswap.equip_list,gearswap.equip_list_history,'hp')
end

function midcast(spell,action)
	if spell.action_type == 'Ranged Attack' then
		equipSet = sets.Midshot
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if buffactive["Samurai Roll"] and equipSet["STP"] and Samurai_Roll == 'ON' then
			equipSet = equipSet["STP"]	
		end	
		equip(equipSet)
	elseif spell.action_type == 'Magic' then
		if spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then -- Cancel Copy Image 1, 2 & 3 For Utsusemi: Ichi --
				send_command('@wait 1.7;cancel Copy Image*')
			end
			equip(sets.Midcast.Haste)
		elseif spell.english == 'Monomi: Ichi' then
			if buffactive['Sneak'] then
				send_command('@wait 1.7;cancel sneak')
			end
			equip(sets.Midcast.Haste)
		elseif spell.english == 'Flash' then
			equip(sets.Midcast.Flash)	
		elseif spell.english == 'Foil' then
			equip(sets.Midcast.Foil)				
		else
			equip(sets.Midcast.Haste)
		end
	end
	set_priorities(gearswap.equip_list,gearswap.equip_list_history,'hp')
end

function aftercast(spell,action)
	if not spell.interrupted then
		if spell.english == "Tachi: Ageha" then-- Ageha Debuff Timer --
			send_command('input /party Tachi: Ageha [DEF Down (25%) - ON]')
			send_command('wait 150;input /echo Ageha Effect: [WEARING OFF IN 30 SEC.];wait 20;input /echo Ageha Effect: [WEARING OFF IN 10 SEC.];wait 10;input /echo Ageha Effect: [OFF]')
			send_command('timers create "Ageha Debuff" 180 down')	
		elseif spell.type == "WeaponSkill" then
			send_command('wait 0.2;gs c TP')
		elseif spell.english == "Warding Circle" then -- Warding Circle Countdown --
			send_command('wait 260;input /echo '..spell.name..': [WEARING OFF IN 10 SEC.];wait 10;input /echo '..spell.name..': [OFF]')
		end
	end
	status_change(player.status)
end

function status_change(new,old)
	check_equip_lock()	
	if Armor == 'HP' then	
		if buffactive["Hasso"] then
			equip(sets.HP.Hasso)
		elseif buffactive.Seigan then
			equip(sets.HP.Seigan)
		else
			equip(sets.HP)
		end
	elseif Armor == 'PDT' then
		if buffactive["Hasso"] then
			equip(sets.PDT.Hasso)
		elseif buffactive.Seigan then
			equip(sets.PDT.Seigan)
		else
			equip(sets.PDT)
		end
	elseif Armor == 'MDT' then
		if buffactive["Shell"] then
			equip(sets.MDT.ShellraV)
		else
			equip(sets.MDT)
		end
	elseif new == 'Engaged' then
		equipSet = sets.TP
		if Armor == 'Hybrid' and equipSet["Hybrid"] then
			equipSet = equipSet["Hybrid"]
		end
		if MEVA == 'ON' and equipSet["MEVA"] then
			equipSet = equipSet["MEVA"]
		end	
		if SubtleBlow == 'ON' and equipSet["SB"] then
			if buffactive.Auspice then
				equipSet = equipSet["SB"].Auspice
			else				
				equipSet = equipSet["SB"]
			end
		end			
		if equipSet[WeaponArray[WeaponIndex]] then
			equipSet = equipSet[WeaponArray[WeaponIndex]]
		end
		if equipSet[player.sub_job] then
			equipSet = equipSet[player.sub_job]
		end		
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if buffactive["Aftermath"] and equipSet["AM"] then
			equipSet = equipSet["AM"]
		end	
		if buffactive.Auspice and equipSet["Auspice"] then
			equipSet = equipSet["Auspice"]
		end				
		if buffactive["Aftermath: Lv.3"] and equipSet["AM3"] then
			equipSet = equipSet["AM3"]
		end
		if buffactive["Samurai Roll"] and equipSet["STP"] and Samurai_Roll == 'ON' then
			equipSet = equipSet["STP"]
		end
		if buffactive.Seigan and Seigan == 'ON' then -- Use Seigan Toggle For Seigan TP Set --
			equipSet = set_combine(equipSet,sets.TP.Seigan)
			if buffactive["Third Eye"] and Third_Eye == 'ON' then -- Use Third Eye Toggle For Third Eye TP Set --
				if WeaponArray[WeaponIndex] == "Kogarasumaru" then
					equipSet = set_combine(equipSet,sets.TP["Third Eye"].Koga)
				else
					equipSet = set_combine(equipSet,sets.TP["Third Eye"])
				end
			end
		end
		equip(equipSet)
	else
		equipSet = sets.Idle
		if equipSet[IdleArray[IdleIndex]] then
			equipSet = equipSet[IdleArray[IdleIndex]]
		end
		if equipSet[WeaponArray[WeaponIndex]] then
			equipSet = equipSet[WeaponArray[WeaponIndex]]
		end
		if buffactive['Reive Mark'] then -- Equip Adoulin Neck During Reive --
			equipSet = set_combine(equipSet,{})
		end
		if world.area:endswith('Adoulin') then
			equipSet = set_combine(equipSet,{})
		end
		if player.hpp <= 76 then
			equipSet = set_combine(equipSet,sets.Idle.Regen)
		end				
		equip(equipSet)
	end
	if buffactive["Doom"] then 
		equip(sets.Cursna)
	end	
	if Twilight == 'Twilight' then
		equip(sets.Twilight)
	end
	if Terror_Mode == 'ON' then
		equip(sets.Terror)
	end		
	set_priorities(gearswap.equip_list,gearswap.equip_list_history,'hp')
end

function buff_change(buff,gain)
	buff = string.lower(buff)
	if buff == "aftermath: lv.3" then -- AM3 Timer/Countdown --
		if gain then
			send_command('timers create "Aftermath: Lv.3" 180 down;wait 150;input /echo Aftermath: Lv.3 [WEARING OFF IN 30 SEC.];wait 15;input /echo Aftermath: Lv.3 [WEARING OFF IN 15 SEC.];wait 5;input /echo Aftermath: Lv.3 [WEARING OFF IN 10 SEC.]')
		else
			send_command('timers delete "Aftermath: Lv.3"')
			add_to_chat(123,'AM3: [OFF]')
		end
	elseif buff == "aftermath" then -- Relic AM Timer --
		if gain then
			send_command('timers create "Relic AM" 180 down;wait 150;input /echo Aftermath: [WEARING OFF IN 30 SEC.];wait 15;input /echo Aftermath: [WEARING OFF IN 15 SEC.];wait 5;input /echo Aftermath: [WEARING OFF IN 10 SEC.]')
		else
			send_command('timers delete "Relic AM"')
			add_to_chat(123,'Relic AM: [OFF]')
		end		
	elseif buff == "perfect defense" then -- PD Timer --
		if gain then
			send_command('timers create "Perfect Defense" 57 down')
		else
			send_command('timers delete "Perfect Defense"')
			add_to_chat(123,'PD: [OFF]')
		end
	elseif buff == "yaegasumi" then -- Yaegasumi Timer --
		if gain then
			send_command('timers create "Yaegasumi" 45 down')
		else
			send_command('timers delete "Yaegasumi"')
			add_to_chat(123,'Yaegasumi: [OFF]')
		end
	elseif buff == 'weakness' then -- Weakness Timer --
		if gain then
			send_command('timers create "Weakness" 300 up')
		else
			send_command('timers delete "Weakness"')
		end
	end
	if buff == 'doom' then -- Doom notifications --
		if gain then
			send_command('input /p [X Doomed X]')
		else
			send_command('input /p [ Doom off! ]')
		end		
	end
	if buff == "sleep" and gain and player.hp > 200 and player.status == "Engaged" then -- Equip Berserker's Torque When You Are Asleep & Have 200+ HP --
		equip({neck="Berserker's Torque"})
	else
		if not midaction() then
			status_change(player.status)
		end
	end
	define_user_functions()	
end

-- ## COMMAND INDEX FOR KEYBINDS: READ THIS RYAN ## --
-- How to create/use keybinds for toggles: --
-- In Game: //gs c (command), Macro: /console gs c (command), Bind: gs c (command) --
-- Keybinds are defined right at the top for LUA in the init, there's a sample --
-- there you can use as a template. Simply copy/paste the keybind, change the key and --
-- change the command as per in the index below --

-- ## TOGGLE INDEX ## --
-- Idle Toggle (idle): Cycles through known idles in {{ IdleArray }}
-- Weapon Toggle (weap): Cycles through known weapons in {{ WeaponArray }}
-- Accuracy Toggle (acc): Cycles through known accuracy modes in {{ AccuracyArray }}
-- Attack Toggle (att): Mainly used for capped attack situations.
-- Hybrid Toggle (hybrid): Toggles Hybrid sets based on current accuracy mode in {{ AccuracyArray }}
-- PDT Toggle (pdt): Go figure...
-- MDT Toggle (mdt): Go figure...
-- Seigan (seigan): Controls the use of SeiganTP set_combine function for all TP sets when active.
-- Third Eye (third): Controls the use of SeiganTP set_combine function for all TP sets when active.
-- Auto Aftermath Toggle (autoam): Automatically cancels and remaps current WS if enabled and AM is inactive; Relic is 1000TP, Empy/Mythic are 3000TP by default
-- SAM Roll Toggle (samroll): Controls TP set_combine actions for when COR roll is active, drop lots of store TP or do nothing for potential 3-hit based on current sets.
-- Skillchain Mode Toggle (chain): Enables Skillchain Damage set for WS, 50% pretty easy on SAM.
-- Twilight Mode Toggle (twilight): Locks in twilight helm/body for zombie-ing shit.
-- Target Distance reset (distance): USE WITH CAUTION. Sets allowed target distance for WS, can cause you to lose TP if you don't know what you're doing. Useful for "big size" mobs.
-- ## END TOGGLE INDEX ## --

function self_command(command)
-- Default/global functions:
	if command == 'updategear' then
		status_change(player.status)
		add_to_chat(158,'Auto Update: [Gear]')
	elseif command == 'stylelock' then
		set_lockstyle()
		add_to_chat(158,'Auto Update: [Lockstyle]')
-- Mode/Array toggle funtions:
	elseif command == 'idle' then -- Idle Toggle --
		IdleIndex = (IdleIndex % #IdleArray) + 1
		add_to_chat(158,'Idle Set: '..IdleArray[IdleIndex])
		status_change(player.status)		
	elseif command == 'weap' then -- Weapon Toggle --
		WeaponIndex = (WeaponIndex % #WeaponArray) + 1
		add_to_chat(158,'Main Weapon: '..WeaponArray[WeaponIndex])
		status_change(player.status)
	elseif command == 'acc' then -- Accuracy Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		add_to_chat(158,'Accuracy Level: '..AccArray[AccIndex])
		status_change(player.status)
	elseif command == 'attmode' then -- Attack Toggle --
		if Attack == 'ON' then
			Attack = 'OFF'
			add_to_chat(123,'Attack: [OFF]')
		else
			Attack = 'ON'
			add_to_chat(158,'Attack: [ON]')
		end
		status_change(player.status)		
	elseif command == 'hybrid' then -- Hybrid Toggle --
		if Armor == 'Hybrid' then
			Armor = 'None'
			add_to_chat(123,'Hybrid Mode: [Disabled]')
		else
			Armor = 'Hybrid'
			add_to_chat(158,'Hybrid Set: '..AccArray[AccIndex])
		end
		status_change(player.status)
	elseif command == 'pdt' then -- PDT Toggle --
		if Armor == 'PDT' then
			Armor = 'None'
			add_to_chat(123,'PDT Set: [Unlocked]')
		else
			Armor = 'PDT'
			add_to_chat(158,'PDT Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'mdt' then -- MDT Toggle --
		if Armor == 'MDT' then
			Armor = 'None'
			add_to_chat(123,'MDT Set: [Unlocked]')
		else
			Armor = 'MDT'
			add_to_chat(158,'MDT Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'terror' then -- Terror Toggle --
		if Terror_Mode == 'ON' then
			Terror_Mode = 'OFF'
			add_to_chat(123,'Terror Set: [Unlocked]')
		else
			Terror_Mode = 'ON'
			add_to_chat(158,'Terror Set: [Locked]')
		end
		status_change(player.status)		
	elseif command == 'seigan' then -- Seigan Toggle --
		if Seigan == 'ON' then
			Seigan = 'OFF'
			add_to_chat(123,'Seigan Set: [Unlocked]')
		else
			Seigan = 'ON'
			add_to_chat(158,'Seigan Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'third' then -- Third Eye Toggle --
		if Third_Eye == 'ON' then
			Third_Eye = 'OFF'
			add_to_chat(123,'Third Eye Set: [Unlocked]')
		else
			Third_Eye = 'ON'
			add_to_chat(158,'Third Eye Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'hp' then -- HP Toggle --
		if Armor == 'HP' then
			Armor = 'None'
			add_to_chat(123,'HP Set: [Unlocked]')
		else
			Armor = 'HP'
			add_to_chat(158,'HP Set: [Locked]')
		end
		status_change(player.status)	
	elseif command == 'meva' then -- MEVA Toggle --
		if MEVA == 'ON' then
			MEVA = 'OFF'
			add_to_chat(123,'MEVA Mode: [Disabled]')
		else
			MEVA = 'ON'
			add_to_chat(158,'MEVA Mode: '..AccArray[AccIndex])
		end
		status_change(player.status)		
	elseif command == 'autoam' then -- Auto-aftermath Toggle --
		if Auto_AM == 'Enabled' then
			Auto_AM = 'Disabled'
			add_to_chat(123,'Auto-aftermath: [Disabled]')
		else
			Auto_AM = 'Enabled'
			add_to_chat(158,'Auto-aftermath: [Enabled]')
		end
		status_change(player.status)		
	elseif command == 'samroll' then -- SAM Roll Toggle --
		if Samurai_Roll == 'ON' then
			Samurai_Roll = 'OFF'
			add_to_chat(123,'SAM Roll: [OFF]')
		else
			Samurai_Roll = 'ON'
			add_to_chat(158,'SAM Roll: [ON]')
		end
		status_change(player.status)
	elseif command == 'subtle' then -- SAM Roll Toggle --
		if SubtleBlow == 'ON' then
			SubtleBlow = 'OFF'
			add_to_chat(123,'Subtle Blow: [OFF]')
		else
			SubtleBlow = 'ON'
			add_to_chat(158,'Subtle Blow: [ON]')
		end
		status_change(player.status)		
	elseif command == 'chains' then -- SkillchainMode Toggle --
		if SkillchainMode == 'ON' then
			SkillchainMode = 'OFF'
			add_to_chat(123,'Skillchain Mode: [OFF]')
		else
			SkillchainMode = 'ON'
			add_to_chat(158,'Skillchain Mode: [ON]')
		end
		status_change(player.status)		

	elseif command == 'twilight' then -- Twilight Toggle --
		if Twilight == 'Twilight' then
			Twilight = 'None'
			add_to_chat(123,'Twilight Set: [Unlocked]')
		else
			Twilight = 'Twilight'
			add_to_chat(158,'Twilight Set: [locked]')
		end
		status_change(player.status)
	elseif command == 'distance' then -- Distance Toggle --
		if player.target.distance then
			target_distance = math.floor(player.target.distance*10)/10
			add_to_chat(158,'Distance: '..target_distance)
		else
			add_to_chat(123,'No Target Selected')
		end
	elseif command == 'TP' then
		add_to_chat(158,'TP Return: ['..tostring(player.tp)..']')
	elseif command:match('^SC%d$') then
		send_command('//'..sc_map[command])
	end
	define_user_functions()
end

function set_lockstyle()
	if WeaponArray[WeaponIndex] == "Amanomurakumo" then
		send_command('wait 6;input /lockstyleset 1')
	elseif WeaponArray[WeaponIndex] == "Yoichi" then
		send_command('wait 6;input /lockstyleset 2')
	elseif WeaponArray[WeaponIndex] == "Doji" then
		send_command('wait 6;input /lockstyleset 3')
	elseif WeaponArray[WeaponIndex] == "Kogarasumaru" then
		send_command('wait 6;input /lockstyleset 4')
	elseif WeaponArray[WeaponIndex] == "Masamune" then
		send_command('wait 6;input /lockstyleset 5')
	end
end

function check_equip_lock() -- Lock Equipment Here --
	if player.equipment.left_ring == "Warp Ring" or player.equipment.left_ring == "Capacity Ring" or player.equipment.right_ring == "Warp Ring" or player.equipment.right_ring == "Capacity Ring" then
		disable('ring1','ring2')
	elseif player.equipment.back == "Mecisto. Mantle" or player.equipment.back == "Aptitude Mantle +1" or player.equipment.back == "Aptitude Mantle" then
		disable('back')		
	else
		enable('ring1','ring2','back')
	end
end

function find_player_in_alliance(name)
	for i,v in ipairs(alliance) do
		for k,p in ipairs(v) do
			if p.name == name then
				return p
			end
		end
	end
end

function sub_job_change(newSubjob, oldSubjob)
	select_default_macro_book()
	set_lockstyle()
end

function set_macro_page(set,book)
	if not tonumber(set) then
		add_to_chat(123,'Error setting macro page: Set is not a valid number ('..tostring(set)..').')
		return
	end
	if set < 1 or set > 10 then
		add_to_chat(123,'Error setting macro page: Macro set ('..tostring(set)..') must be between 1 and 10.')
		return
	end

	if book then
		if not tonumber(book) then
			add_to_chat(123,'Error setting macro page: book is not a valid number ('..tostring(book)..').')
			return
		end
		if book < 1 or book > 20 then
			add_to_chat(123,'Error setting macro page: Macro book ('..tostring(book)..') must be between 1 and 20.')
			return
		end
		send_command('@input /macro book '..tostring(book)..';wait .1;input /macro set '..tostring(set))
	else
		send_command('@input /macro set '..tostring(set))
	end
end

function set_priorities(future,current,key)
    function get_val(piece)
        if piece and type(piece)=='table' and piece[key] and type(piece[key])=='number' then
            return piece[key]
        end
        return 0
    end
    local diff = {}
    for i,v in pairs(future) do
        if type(v) == 'table' then
            future[i].priority = get_val(future[i]) - get_val(current[i])
        else
            future[i] = {name=v,priority=get_val(v) - get_val(current[i])}
        end
    end
end

function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WAR' then
		set_macro_page(2, 1)
	elseif player.sub_job == 'NIN' then
		set_macro_page(3, 1)		
	elseif player.sub_job == 'DNC' then
		set_macro_page(4, 1)
	elseif player.sub_job == 'RNG' then
		set_macro_page(5, 1)
	elseif player.sub_job == 'DRK' then
		set_macro_page(6, 1)
	else
		set_macro_page(2, 1)
	end
end

-- New Stuff, work in progress:

function define_user_functions()
	
	windower.text.set_text(rtWeaponValue, WeaponArray[WeaponIndex])
	
	windower.text.set_text(rtACCValue, AccArray[AccIndex])
	
	windower.text.set_text(rtArmorValue, Armor)	
	
	windower.text.set_text(rtAutoAMValue, Auto_AM)		
	
	if Armor == 'None' then
		windower.text.set_color(rtArmorValue, 255, 255, 0, 0)
	else
		windower.text.set_color(rtArmorValue, 255, 51, 255, 51)
	end	
	
	if Auto_AM == 'Disabled' then
		windower.text.set_color(rtAutoAMValue, 255, 255, 0, 0)
	else
		windower.text.set_color(rtAutoAMValue, 255, 51, 255, 51)
	end		
	
	if buffactive.Hasso then
		windower.text.set_text(rtStanceValue, 'Hasso')
	elseif buffactive.Seigan then
		windower.text.set_text(rtStanceValue, 'Seigan')
	else
		windower.text.set_text(rtStanceValue, '--')
	end	
end
  
function build_HUD()
  
-- Only thing you should need to change here are set_positions and set_locations, just the X and Y
-- values until happy with positioning. Will eventually move this to global configs.
  
-- Box, background, borders    
  
        hudBord = 'sam_hud_border'
        
        windower.prim.create(hudBord)
        windower.prim.set_color(hudBord, 200, 32, 32, 32)
        windower.prim.set_position(hudBord, options.HUD.x+2, options.HUD.y)
        windower.prim.set_size(hudBord, 1728, 18)
        windower.prim.set_visibility(hudBord, true)
        
        hudBG = 'sam_hud_background'
        
        windower.prim.create(hudBG)
        windower.prim.set_color(hudBG, 100, 0, 0, 0)
        windower.prim.set_position(hudBG, options.HUD.x, options.HUD.y-2)
        windower.prim.set_size(hudBG, 1725, 22)
        windower.prim.set_visibility(hudBG, true) 
	
--Labels & Value mappings
	
		rtWeaponLabel = 'sam_realtime_weapon_label'
		
        windower.text.create(rtWeaponLabel)
		windower.text.set_location(rtWeaponLabel, options.HUD.x+4, options.HUD.y)
		windower.text.set_bg_color(rtWeaponLabel, 0, 0, 0, 0)
		windower.text.set_color(rtWeaponLabel, 255, 255, 255, 255)
		windower.text.set_font(rtWeaponLabel, 'Arial')
		windower.text.set_font_size(rtWeaponLabel, 11)
		windower.text.set_bold(rtWeaponLabel, true)
		windower.text.set_italic(rtWeaponLabel, false)
		windower.text.set_text(rtWeaponLabel, 'Weapon:')
		windower.text.set_bg_visibility(rtWeaponLabel, options.HUD.visible)
        windower.text.set_visibility(rtWeaponLabel, options.HUD.visible)	
		
		rtWeaponValue = 'sam_realtime_weapon_value'
		
        windower.text.create(rtWeaponValue)
		windower.text.set_location(rtWeaponValue, options.HUD.x+72, options.HUD.y)
		windower.text.set_bg_color(rtWeaponValue, 0, 0, 0, 0)
		windower.text.set_color(rtWeaponValue, 255, 102, 178, 255)
		windower.text.set_font(rtWeaponValue, 'Arial')
		windower.text.set_font_size(rtWeaponValue, 11)
		windower.text.set_bold(rtWeaponValue, false)
		windower.text.set_italic(rtWeaponValue, true)
		windower.text.set_text(rtWeaponValue, WeaponArray[WeaponIndex])
		windower.text.set_bg_visibility(rtWeaponValue, options.HUD.visible)
        windower.text.set_visibility(rtWeaponValue, options.HUD.visible)		
	
		rtStanceLabel = 'sam_realtime_stance_label'
		
        windower.text.create(rtStanceLabel)
		windower.text.set_location(rtStanceLabel, options.HUD.x+210, options.HUD.y)
		windower.text.set_bg_color(rtStanceLabel, 0, 0, 0, 0)
		windower.text.set_color(rtStanceLabel, 255, 255, 255, 255)
		windower.text.set_font(rtStanceLabel, 'Arial')
		windower.text.set_font_size(rtStanceLabel, 11)
		windower.text.set_bold(rtStanceLabel, true)
		windower.text.set_italic(rtStanceLabel, false)
		windower.text.set_text(rtStanceLabel, 'Stance:')
		windower.text.set_bg_visibility(rtStanceLabel, options.HUD.visible)
        windower.text.set_visibility(rtStanceLabel, options.HUD.visible)	
		
		rtStanceValue = 'sam_realtime_stance_value'
		
        windower.text.create(rtStanceValue)
		windower.text.set_location(rtStanceValue, options.HUD.x+270, options.HUD.y)
		windower.text.set_bg_color(rtStanceValue, 0, 0, 0, 0)
		windower.text.set_color(rtStanceValue, 255, 102, 178, 255)
		windower.text.set_font(rtStanceValue, 'Arial')
		windower.text.set_font_size(rtStanceValue, 11)
		windower.text.set_bold(rtStanceValue, false)
		windower.text.set_italic(rtStanceValue, true)
		windower.text.set_text(rtStanceValue, '--')
		windower.text.set_bg_visibility(rtStanceValue, options.HUD.visible)
        windower.text.set_visibility(rtStanceValue, options.HUD.visible)		

		rtACCLabel = 'sam_realtime_acc_label'
		
        windower.text.create(rtACCLabel)
		windower.text.set_location(rtACCLabel, options.HUD.x+330, options.HUD.y)
		windower.text.set_bg_color(rtACCLabel, 0, 0, 0, 0)
		windower.text.set_color(rtACCLabel, 255, 255, 255, 255)
		windower.text.set_font(rtACCLabel, 'Arial')
		windower.text.set_font_size(rtACCLabel, 11)
		windower.text.set_bold(rtACCLabel, true)
		windower.text.set_italic(rtACCLabel, false)
		windower.text.set_text(rtACCLabel, 'Acc. Level:')
		windower.text.set_bg_visibility(rtACCLabel, options.HUD.visible)
        windower.text.set_visibility(rtACCLabel, options.HUD.visible)

		rtACCValue = 'sam_realtime_acc_value'		
		
        windower.text.create(rtACCValue)
		windower.text.set_location(rtACCValue, options.HUD.x+415, options.HUD.y)
		windower.text.set_bg_color(rtACCValue, 0, 0, 0, 0)
		windower.text.set_color(rtACCValue, 255, 102, 178, 255)
		windower.text.set_font(rtACCValue, 'Arial')
		windower.text.set_font_size(rtACCValue, 11)
		windower.text.set_bold(rtACCValue, false)
		windower.text.set_italic(rtACCValue, true)
		windower.text.set_text(rtACCValue, '--')
		windower.text.set_bg_visibility(rtACCValue, options.HUD.visible)
        windower.text.set_visibility(rtACCValue, options.HUD.visible)			

		rtArmorLabel = 'sam_realtime_armor_label'
		
        windower.text.create(rtArmorLabel)
		windower.text.set_location(rtArmorLabel, options.HUD.x+1530, options.HUD.y)
		windower.text.set_bg_color(rtArmorLabel, 0, 0, 0, 0)
		windower.text.set_color(rtArmorLabel, 255, 255, 255, 255)
		windower.text.set_font(rtArmorLabel, 'Arial')
		windower.text.set_font_size(rtArmorLabel, 11)
		windower.text.set_bold(rtArmorLabel, true)
		windower.text.set_italic(rtArmorLabel, false)
		windower.text.set_text(rtArmorLabel, 'Defense Mode:')
		windower.text.set_bg_visibility(rtArmorLabel, options.HUD.visible)
        windower.text.set_visibility(rtArmorLabel, options.HUD.visible)	

		rtArmorValue = 'sam_realtime_armor_value'		
		
        windower.text.create(rtArmorValue)
		windower.text.set_location(rtArmorValue, options.HUD.x+1642, options.HUD.y)
		windower.text.set_bg_color(rtArmorValue, 0, 0, 0, 0)
		windower.text.set_color(rtArmorValue, 255, 51, 255, 51)
		windower.text.set_font(rtArmorValue, 'Arial')
		windower.text.set_font_size(rtArmorValue, 11)
		windower.text.set_bold(rtArmorValue, false)
		windower.text.set_italic(rtArmorValue, true)
		windower.text.set_text(rtArmorValue, '--')
		windower.text.set_bg_visibility(rtArmorValue, options.HUD.visible)
        windower.text.set_visibility(rtArmorValue, options.HUD.visible)		
		
		rtAutoAMLabel = 'sam_realtime_autoam_label'
		
        windower.text.create(rtAutoAMLabel)
		windower.text.set_location(rtAutoAMLabel, options.HUD.x+1330, options.HUD.y)
		windower.text.set_bg_color(rtAutoAMLabel, 0, 0, 0, 0)
		windower.text.set_color(rtAutoAMLabel, 255, 255, 255, 255)
		windower.text.set_font(rtAutoAMLabel, 'Arial')
		windower.text.set_font_size(rtAutoAMLabel, 11)
		windower.text.set_bold(rtAutoAMLabel, true)
		windower.text.set_italic(rtAutoAMLabel, false)
		windower.text.set_text(rtAutoAMLabel, 'Auto-Aftermath:')
		windower.text.set_bg_visibility(rtAutoAMLabel, options.HUD.visible)
        windower.text.set_visibility(rtAutoAMLabel, options.HUD.visible)	

		rtAutoAMValue = 'sam_realtime_autoam_value'		
		
        windower.text.create(rtAutoAMValue)
		windower.text.set_location(rtAutoAMValue, options.HUD.x+1450, options.HUD.y)
		windower.text.set_bg_color(rtAutoAMValue, 0, 0, 0, 0)
		windower.text.set_color(rtAutoAMValue, 255, 51, 255, 51)
		windower.text.set_font(rtAutoAMValue, 'Arial')
		windower.text.set_font_size(rtAutoAMValue, 11)
		windower.text.set_bold(rtAutoAMValue, false)
		windower.text.set_italic(rtAutoAMValue, true)
		windower.text.set_text(rtAutoAMValue, '--')
		windower.text.set_bg_visibility(rtAutoAMValue, options.HUD.visible)
        windower.text.set_visibility(rtAutoAMValue, options.HUD.visible)			
		
end

-- Cleanup HUD on unload
  
function file_unload()
	windower.prim.delete(hudBord or "")
	windower.prim.delete(hudBG or "")
	windower.text.delete(rtStanceLabel or "")
	windower.text.delete(rtStanceValue or "")	
	windower.text.delete(rtArmorLabel or "")
	windower.text.delete(rtArmorValue or "")	
	windower.text.delete(rtACCVLabel or "")
	windower.text.delete(rtACCValue or "")
	windower.text.delete(rtAutoAMLabel or "")
	windower.text.delete(rtAutoAMValue or "")	
	windower.text.delete(rtWeaponLabel or "")
	windower.text.delete(rtWeaponValue or "")		
end
  
 
  