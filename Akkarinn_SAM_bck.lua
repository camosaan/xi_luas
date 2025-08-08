function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC","MaxACC"} -- 4 Levels Of Accuracy Sets For TP/WS/Hybrid. First Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below. Most of These Sets Are Empty So You Need To Edit Them On Your Own. Remember To Check What The Combined Set Is For Each Sets. Can Delete Lentus If You Don't Need It. --
	WeaponIndex = 1 	
	WeaponArray = {"Amanomurakumo","Yoichi","Doji","Kogarasumaru","Masamune","Polearm","Soboro"} -- Default TP Set Is Kogarasumaru. Can Delete Any Weapons/Sets That You Don't Need Or Replace/Add The New Weapons That You Want To Use. --
	IdleIndex = 1
	IdleArray = {"Movement","Regen","Cooking","Fishing"} -- Default Idle Set Is Movement --
	TypeIndex = 1
	Armor = 'None'
	Twilight = 'None'
	warning = false
	Attack = 'OFF' -- Set Default WS Attack Set ON or OFF Here --
	Seigan = 'ON' -- Set Default Seigan Set ON or OFF Here --
	Third_Eye = 'ON' -- Set Default Third Eye Set ON or OFF Here --
	HP = 'OFF' -- Set Default HP Set ON or OFF Here --
	MEVA = 'OFF' -- Set Default MEVA mode ON or OFF Here --	
	Samurai_Roll = 'OFF' -- Set Default SAM Roll ON or OFF Here --
	SubtleBlow = 'OFF' -- Set Default SubtleBlow ON or OFF Here --	
	Auto_AM = 'OFF' -- Set Default for Auto-AM control --
	AutoRAMode = 'OFF' -- Control AutoRA mode to fire automatically --
	SkillchainMode = 'OFF' -- Control SkillchainMode activation (50% SCD on all WS)
	ammo_warning_limit = 20 -- Set Ammo Limit Check Here --
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --
	set_lockstyle()

	-- SAMPLE KEYBIND --
	-- The following binds Ctrl+B to Blade Bash
	-- send_command('bind ^b input /ja "Blade Bash" <t>')
	-- The following binds F9 to your accuracy toggle (from the TOGGLE INDEX)
	-- send_command('bind f9 gs c acc')
	
	-- Custom Keybinds --
	-- LockStyle by Weapon --

	-- JAs --
	send_command('bind ^b input /ja "Blade Bash" <t>')
	send_command('bind ^k input /ja "Spectral Jig" <me>')
	send_command('bind ^= input /ja "Meikyo Shisui" <me>')
	send_command('bind ^- cancel Meikyo Shisui')
	-- Keybind Swaps --
	send_command('bind f9 gs c acc') -- ACC toggle
	send_command('bind f10 gs c autoam') -- Auto-AM Toggle
	send_command('bind f12 gs c weap') -- Weapon Toggle
	send_command('bind ^` gs c stylelock') -- Auto Lockstyle Update 	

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
	
	-- Skillchain Mode Gear --
	sets.skillchain = {}
	sets.skillchain.equip = {
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Acro Leggings", augments={'Accuracy+19 Attack+19','"Dbl.Atk."+3','Sklchn.dmg.+5%',}},
		ring2="Mujin Band"
			}	

	sets.skillchain.equip.light = {
		ring2="Mujin Band"
			}			

	sc_map = {SC1="TachiFudo", SC2="TachiRana", SC3="NamasArrow"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {
		head="Wakido Kabuto +3",
		body="Makora Meikogai",	
		hands="Sakonji Kote +3",	
		legs={ name="Sakonji Haidate +3", augments={'Enhances "Shikikoyo" effect',}},
		feet="Danzo Sune-Ate",			
		neck="Loricate Torque +1",
		back="Moonlight Cape",
		waist="Flume Belt +1",			
		ear1="Sanare Earring",
		ear2="Genmei Earring",
		ring1="Defending Ring",
		ring2="Karieyh Ring"
			}
				
	-- Idle/Town Sets --
	sets.Idle.Movement = set_combine(sets.Idle,{})	
	
	sets.Idle.Regen = set_combine(sets.Idle,{
		body="Hiza. Haramaki +2", 
		ring2="Sheltered Ring"
			})
	
	sets.Idle.Cooking = set_combine(sets.Idle,{
		range="Lu Shang's fishing rod",
		head="Chef's Hat",
		body="Culinarian's Smock",	
		hands="Culinarian's Cuffs",				
		neck="Culinarian's Torque",
		ring1="Craftmaster's Ring",
		ring2="Artificer's Ring"		
			})
	
	sets.Idle.Fishing = set_combine(sets.Idle,{
		range="Lu Shang's fishing rod",
		ammo="Frog Lure",
		body="Fisherman's Smock",
		hands="Angler's Gloves",
		legs="Angler's Hose",
		feet="Waders",
		neck="Fisher's Torque",
		waist="Fisher's Rope",
		ring1="Noddy Ring",
		ring2="Puffin Ring"
			})

	sets.Idle.Movement.Amanomurakumo = set_combine(sets.Idle.Movement,{
		main="Amanomurakumo",
		sub="Utu Grip",	
		ammo="Staunch Tathlum +1"
			})
				
	sets.Idle.Movement.Yoichi = set_combine(sets.Idle.Movement,{
		main={ name="Ichigohitofuri", augments={'AGI+20','Rng.Acc.+25','"Recycle"+15',}},
		sub="Utu Grip",		
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"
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
			
	sets.Idle.Regen.Amanomurakumo = set_combine(sets.Idle.Regen,{
		main="Amanomurakumo",
		sub="Utu Grip",
		ammo="Staunch Tathlum +1"
			})					

	sets.Idle.Regen.Yoichi = set_combine(sets.Idle.Regen,{
		main={ name="Ichigohitofuri", augments={'AGI+20','Rng.Acc.+25','"Recycle"+15',}},
		sub="Utu Grip",	
		ranged="Yoichinoyumi",
		ammo="Yoichi's Arrow"	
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
	
	sets.Twilight = {head="Twilight Helm",body="Twilight Mail"}

	-- Preshot Set --
	sets.Preshot = {
		head={ name="Acro Helm", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		body={ name="Acro Surcoat", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		hands={ name="Acro Gauntlets", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		legs={ name="Acro Breeches", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		feet={ name="Acro Leggings", augments={'"Rapid Shot"+5','"Snapshot"+5',}},
		back={ name="Smertrios's Mantle", augments={'"Snapshot"+10',}},
		waist="Yemaya Belt"
			}

	-- Midshot Sets --
	sets.Midshot = {
		head="Sakonji Kabuto +3",
		body="Ken. Samue +1",	
		hands="Kobo Kote",	
		legs="Ken. Hakama +1",
		feet="Wakido Sune. +3",			
		neck="Marked Gorget",
		back={ name="Smertrios's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Rng.Acc.+10','"Store TP"+10',}},
		waist="Eschan Stone",			
		ear1="Telos Earring",
		ear2="Enervating Earring",
		ring1="Regal Ring",
		ring2="Hajduk Ring +1"
			}
						
	sets.Midshot.LowACC = set_combine(sets.Midshot,{})						
	sets.Midshot.MidACC = set_combine(sets.Midshot.LowACC,{})
	sets.Midshot.HighACC = set_combine(sets.Midshot.MidACC,{})
	sets.Midshot.MaxACC = set_combine(sets.Midshot.HighACC,{})

	-- TP Base Set --
	sets.TP = {}

	-- Amanomurakumo(AM Down) TP Sets --
	sets.TP.Amanomurakumo = {
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Kasuga Domaru +1",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Petrov Ring"
			}		
		
	sets.TP.Amanomurakumo.LowACC = set_combine(sets.TP.Amanomurakumo,{
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Kasuga Domaru +1",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Petrov Ring"	
			})	
	
	sets.TP.Amanomurakumo.MidACC = set_combine(sets.TP.Amanomurakumo.LowACC,{
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Ryuo Sune-Ate +1", augments={'HP+65','Accuracy+20','Attack+20',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Chirich Ring +1"
			})
				
	sets.TP.Amanomurakumo.HighACC = set_combine(sets.TP.Amanomurakumo.MidACC,{
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet="Ken. Sune-ate +1",	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Chirich Ring +1"
			})
				
	sets.TP.Amanomurakumo.MaxACC = set_combine(sets.TP.Amanomurakumo.HighACC,{
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs="Wakido Haidate +3",
		feet="Wakido Sune. +3",	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Regal Ring",
		ring2="Chirich Ring +1"		
			})

	-- Amanomurakumo(AM Up) TP Sets --

	sets.TP.Amanomurakumo.AM = set_combine(sets.TP.Amanomurakumo,{
		legs="Ken. Hakama +1"
			})
	
	sets.TP.Amanomurakumo.LowACC.AM = set_combine(sets.TP.Amanomurakumo.LowACC,{
		legs="Ken. Hakama +1"
			})
			
	sets.TP.Amanomurakumo.MidACC.AM = set_combine(sets.TP.Amanomurakumo.MidACC,{
		legs="Ken. Hakama +1",
		neck="Moonlight Nodowa"		
			})
			
	sets.TP.Amanomurakumo.HighACC.AM = set_combine(sets.TP.Amanomurakumo.HighACC,{
		legs="Ken. Hakama +1"
			})
			
	sets.TP.Amanomurakumo.MaxACC.AM = set_combine(sets.TP.Amanomurakumo.MaxACC,{
		ammo="Amar Cluster",
		head="Wakido Kabuto +3",	
		neck="Moonlight Nodowa",
		ear2="Digni. Earring",
		ring1="Niqmaddu Ring"		
			})

	-- Amanomurakumo(AM Down: Ionis) TP Sets --
	sets.TP.Amanomurakumo.Ionis = set_combine(sets.TP.Amanomurakumo,{})
	sets.TP.Amanomurakumo.LowACC.Ionis =  set_combine(sets.TP.Amanomurakumo.LowACC,{})
	sets.TP.Amanomurakumo.MidACC.Ionis = set_combine(sets.TP.Amanomurakumo.MidACC,{})
	sets.TP.Amanomurakumo.HighACC.Ionis = set_combine(sets.TP.Amanomurakumo.HighACC,{})
	sets.TP.Amanomurakumo.MaxACC.Ionis = set_combine(sets.TP.Amanomurakumo.MaxACC,{})

	-- Amanomurakumo(AM Up: Ionis) TP Sets --
	sets.TP.Amanomurakumo.AM.Ionis =  set_combine(sets.TP.Amanomurakumo,{})
	sets.TP.Amanomurakumo.LowACC.AM.Ionis =  set_combine(sets.TP.Amanomurakumo.LowACC,{})
	sets.TP.Amanomurakumo.MidACC.AM.Ionis = set_combine(sets.TP.Amanomurakumo.MidACC,{})
	sets.TP.Amanomurakumo.HighACC.AM.Ionis = set_combine(sets.TP.Amanomurakumo.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Amanomurakumo.MaxACC.AM.Ionis = set_combine(sets.TP.Amanomurakumo.MaxACC,{})

	-- Amanomurakumo(AM Down: SAM Roll) TP Sets --
	sets.TP.Amanomurakumo.STP = set_combine(sets.TP.Amanomurakumo,{})
	sets.TP.Amanomurakumo.LowACC.STP = set_combine(sets.TP.Amanomurakumo.LowACC,{})
	sets.TP.Amanomurakumo.MidACC.STP = set_combine(sets.TP.Amanomurakumo.MidACC,{})
	sets.TP.Amanomurakumo.HighACC.STP = set_combine(sets.TP.Amanomurakumo.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Amanomurakumo.MaxACC.STP = set_combine(sets.TP.Amanomurakumo.MaxACC,{})

	-- Amanomurakumo(AM Up: SAM Roll) TP Sets --
	sets.TP.Amanomurakumo.AM.STP = set_combine(sets.TP.Amanomurakumo,{})
	sets.TP.Amanomurakumo.LowACC.AM.STP = set_combine(sets.TP.Amanomurakumo.LowACC,{})
	sets.TP.Amanomurakumo.MidACC.AM.STP = set_combine(sets.TP.Amanomurakumo.MidACC,{})
	sets.TP.Amanomurakumo.HighACC.AM.STP = set_combine(sets.TP.Amanomurakumo.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Amanomurakumo.MaxACC.AM.STP = set_combine(sets.TP.Amanomurakumo.MaxACC,{})

	-- Amanomurakumo(AM Down: Ionis + SAM Roll) TP Sets --
	sets.TP.Amanomurakumo.Ionis.STP = set_combine(sets.TP.Amanomurakumo,{})
	sets.TP.Amanomurakumo.LowACC.Ionis.STP = set_combine(sets.TP.Amanomurakumo.LowACC,{})
	sets.TP.Amanomurakumo.MidACC.Ionis.STP = set_combine(sets.TP.Amanomurakumo.MidACC,{})
	sets.TP.Amanomurakumo.HighACC.Ionis.STP = set_combine(sets.TP.Amanomurakumo.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Amanomurakumo.MaxACC.Ionis.STP = set_combine(sets.TP.Amanomurakumo.MaxACC,{})

	-- Amanomurakumo(AM Up: Ionis + SAM Roll) TP Sets --
	sets.TP.Amanomurakumo.AM.Ionis.STP = set_combine(sets.TP.Amanomurakumo,{})
	sets.TP.Amanomurakumo.LowACC.AM.Ionis.STP = set_combine(sets.TP.Amanomurakumo.LowACC,{})
	sets.TP.Amanomurakumo.MidACC.AM.Ionis.STP = set_combine(sets.TP.Amanomurakumo.MidACC,{})
	sets.TP.Amanomurakumo.HighACC.AM.Ionis.STP = set_combine(sets.TP.Amanomurakumo.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Amanomurakumo.MaxACC.AM.Ionis.STP = set_combine(sets.TP.Amanomurakumo.MaxACC,{})
	
	-- Yoichi TP Sets --
	sets.TP.Yoichi = {
		head="Flam. Zucchetto +2",
		body="Kasuga Domaru +1",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet="Flam. Gambieras +2",			
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Flamma Ring",
		ring2="Petrov Ring"	
			}
	
	sets.TP.Yoichi.LowACC = set_combine(sets.TP.Yoichi,{})
	sets.TP.Yoichi.MidACC = set_combine(sets.TP.Yoichi.LowACC,{})
	sets.TP.Yoichi.HighACC = set_combine(sets.TP.Yoichi.MidACC,{})
	sets.TP.Yoichi.MaxACC = set_combine(sets.TP.Yoichi.HighACC,{})

	-- Yoichi(Ionis) TP Sets --
	sets.TP.Yoichi.Ionis = set_combine(sets.TP.Yoichi,{})
	sets.TP.Yoichi.LowACC.Ionis = set_combine(sets.TP.Yoichi.LowACC,{})
	sets.TP.Yoichi.MidACC.Ionis = set_combine(sets.TP.Yoichi.MidACC,{})
	sets.TP.Yoichi.HighACC.Ionis = set_combine(sets.TP.Yoichi.HighACC,{})
	sets.TP.Yoichi.MaxACC.Ionis = set_combine(sets.TP.Yoichi.MaxACC,{})

	-- Yoichi(SAM Roll) TP Sets --
	sets.TP.Yoichi.STP = set_combine(sets.TP.Yoichi,{})
	sets.TP.Yoichi.LowACC.STP = set_combine(sets.TP.Yoichi.LowACC,{})
	sets.TP.Yoichi.MidACC.STP = set_combine(sets.TP.Yoichi.MidACC,{})
	sets.TP.Yoichi.HighACC.STP = set_combine(sets.TP.Yoichi.HighACC,{})
	sets.TP.Yoichi.MaxACC.STP = set_combine(sets.TP.Yoichi.MaxACC,{})

	-- Yoichi(Ionis + SAM Roll) TP Sets --
	sets.TP.Yoichi.Ionis.STP = set_combine(sets.TP.Yoichi,{})
	sets.TP.Yoichi.LowACC.Ionis.STP = set_combine(sets.TP.Yoichi.LowACC,{})
	sets.TP.Yoichi.MidACC.Ionis.STP = set_combine(sets.TP.Yoichi.MidACC,{})
	sets.TP.Yoichi.HighACC.Ionis.STP = set_combine(sets.TP.Yoichi.HighACC,{})
	sets.TP.Yoichi.MaxACC.Ionis.STP = set_combine(sets.TP.Yoichi.MaxACC,{})	

	-- Doji(AM3 Down) TP Sets --
	sets.TP.Doji = {
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Ken. Samue +1",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet="Flam. Gambieras +2",	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Petrov Ring"
			}	
			
	sets.TP.Doji.LowACC = set_combine(sets.TP.Doji,{})		
	sets.TP.Doji.MidACC = set_combine(sets.TP.Doji.LowACC,{})
	sets.TP.Doji.HighACC = set_combine(sets.TP.Doji.MidACC,{})
	sets.TP.Doji.MaxACC = set_combine(sets.TP.Doji.HighACC,{})
			
	-- Doji(AM3 Up) TP Sets --
	sets.TP.Doji.AM3 = set_combine(sets.TP.Doji,{})
	sets.TP.Doji.LowACC.AM3 = set_combine(sets.TP.Doji.LowACC,{})
	sets.TP.Doji.MidACC.AM3 = set_combine(sets.TP.Doji.MidACC,{})
	sets.TP.Doji.HighACC.AM3 = set_combine(sets.TP.Doji.HighACC,{})
	sets.TP.Doji.MaxACC.AM3 = set_combine(sets.TP.Doji.MaxACC,{})
			
	-- Doji(AM3 Down: Ionis) TP Sets --
	sets.TP.Doji.Ionis = set_combine(sets.TP.Doji,{})
	sets.TP.Doji.LowACC.Ionis = set_combine(sets.TP.Doji.LowACC,{})
	sets.TP.Doji.MidACC.Ionis = set_combine(sets.TP.Doji.MidACC,{})
	sets.TP.Doji.HighACC.Ionis = set_combine(sets.TP.Doji.HighACC,{})
	sets.TP.Doji.MaxACC.Ionis = set_combine(sets.TP.Doji.MaxACC,{})

	-- Doji(AM3 Up: Ionis) TP Sets --
	sets.TP.Doji.AM3.Ionis = set_combine(sets.TP.Doji.AM3,{})
	sets.TP.Doji.LowACC.AM3.Ionis = set_combine(sets.TP.Doji.LowACC.AM3,{})
	sets.TP.Doji.MidACC.AM3.Ionis = set_combine(sets.TP.Doji.MidACC.AM3,{})
	sets.TP.Doji.HighACC.AM3.Ionis = set_combine(sets.TP.Doji.HighACC.AM3,{})
	sets.TP.Doji.MaxACC.AM3.Ionis = set_combine(sets.TP.Doji.MaxACC.AM3,{})

	-- Doji(AM3 Down: SAM Roll) TP Sets --
	sets.TP.Doji.STP = set_combine(sets.TP.Doji,{})
	sets.TP.Doji.LowACC.STP = set_combine(sets.TP.Doji.LowACC,{})
	sets.TP.Doji.MidACC.STP = set_combine(sets.TP.Doji.MidACC,{})
	sets.TP.Doji.HighACC.STP = set_combine(sets.TP.Doji.HighACC,{})
	sets.TP.Doji.MaxACC.STP = set_combine(sets.TP.Doji.MaxACC,{})

	-- Doji(AM3 Up: SAM Roll) TP Sets --
	sets.TP.Doji.AM3.STP = set_combine(sets.TP.Doji.AM3,{})
	sets.TP.Doji.MidACC.AM3.STP = set_combine(sets.TP.Doji.LowACC.AM3,{})
	sets.TP.Doji.MidACC.AM3.STP = set_combine(sets.TP.Doji.MidACC.AM3,{})
	sets.TP.Doji.HighACC.AM3.STP = set_combine(sets.TP.Doji.HighACC.AM3,{})
	sets.TP.Doji.MaxACC.AM3.STP = set_combine(sets.TP.Doji.MaxACC.AM3,{})

	-- Doji(AM3 Down: Ionis + SAM Roll) TP Sets --
	sets.TP.Doji.Ionis.STP = set_combine(sets.TP.Doji,{})
	sets.TP.Doji.LowACC.Ionis.STP = set_combine(sets.TP.Doji.LowACC,{})
	sets.TP.Doji.MidACC.Ionis.STP = set_combine(sets.TP.Doji.MidACC,{})
	sets.TP.Doji.HighACC.Ionis.STP = set_combine(sets.TP.Doji.HighACC,{})
	sets.TP.Doji.MaxACC.Ionis.STP = set_combine(sets.TP.Doji.MaxACC,{})

	-- Doji(AM3 Up: Ionis + SAM Roll) TP Sets --
	sets.TP.Doji.AM3.Ionis.STP = set_combine(sets.TP.Doji.AM3,{})
	sets.TP.Doji.LowACC.AM3.Ionis.STP = set_combine(sets.TP.Doji.LowACC.AM3,{})
	sets.TP.Doji.MidACC.AM3.Ionis.STP = set_combine(sets.TP.Doji.MidACC.AM3,{})
	sets.TP.Doji.HighACC.AM3.Ionis.STP = set_combine(sets.TP.Doji.HighACC.AM3,{})
	sets.TP.Doji.MaxACC.AM3.Ionis.STP = set_combine(sets.TP.Doji.MaxACC.AM3,{})	
	
	-- Kogarasumaru(AM3 Down) TP Sets --
	sets.TP.Kogarasumaru = {
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs="Flamma Dirs +2",
		feet="Flam. Gambieras +2",	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Flamma Ring",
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
			
	-- Kogarasumaru(AM3 Down: Ionis) TP Sets --
	sets.TP.Kogarasumaru.Ionis = set_combine(sets.TP.Kogarasumaru,{})
	sets.TP.Kogarasumaru.LowACC.Ionis = set_combine(sets.TP.Kogarasumaru.LowACC,{})
	sets.TP.Kogarasumaru.MidACC.Ionis = set_combine(sets.TP.Kogarasumaru.MidACC,{})
	sets.TP.Kogarasumaru.HighACC.Ionis = set_combine(sets.TP.Kogarasumaru.HighACC,{})
	sets.TP.Kogarasumaru.MaxACC.Ionis = set_combine(sets.TP.Kogarasumaru.MaxACC,{})

	-- Kogarasumaru(AM3 Up: Ionis) TP Sets --
	sets.TP.Kogarasumaru.AM3.Ionis = set_combine(sets.TP.Kogarasumaru.AM3,{})
	sets.TP.Kogarasumaru.LowACC.AM3.Ionis = set_combine(sets.TP.Kogarasumaru.LowACC.AM3,{})
	sets.TP.Kogarasumaru.MidACC.AM3.Ionis = set_combine(sets.TP.Kogarasumaru.MidACC.AM3,{})
	sets.TP.Kogarasumaru.HighACC.AM3.Ionis = set_combine(sets.TP.Kogarasumaru.HighACC.AM3,{})
	sets.TP.Kogarasumaru.MaxACC.AM3.Ionis = set_combine(sets.TP.Kogarasumaru.MaxACC.AM3,{})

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

	-- Kogarasumaru(AM3 Down: Ionis + SAM Roll) TP Sets --
	sets.TP.Kogarasumaru.Ionis.STP = set_combine(sets.TP.Kogarasumaru,{})
	sets.TP.Kogarasumaru.LowACC.Ionis.STP = set_combine(sets.TP.Kogarasumaru.LowACC,{})
	sets.TP.Kogarasumaru.MidACC.Ionis.STP = set_combine(sets.TP.Kogarasumaru.MidACC,{})
	sets.TP.Kogarasumaru.HighACC.Ionis.STP = set_combine(sets.TP.Kogarasumaru.HighACC,{})
	sets.TP.Kogarasumaru.MaxACC.Ionis.STP = set_combine(sets.TP.Kogarasumaru.MaxACC,{})

	-- Kogarasumaru(AM3 Up: Ionis + SAM Roll) TP Sets --
	sets.TP.Kogarasumaru.AM3.Ionis.STP = set_combine(sets.TP.Kogarasumaru.AM3,{})
	sets.TP.Kogarasumaru.LowACC.AM3.Ionis.STP = set_combine(sets.TP.Kogarasumaru.AM3,{})
	sets.TP.Kogarasumaru.MidACC.AM3.Ionis.STP = set_combine(sets.TP.Kogarasumaru.MidACC.AM3,{})
	sets.TP.Kogarasumaru.HighACC.AM3.Ionis.STP = set_combine(sets.TP.Kogarasumaru.HighACC.AM3,{})
	sets.TP.Kogarasumaru.MaxACC.AM3.Ionis.STP = set_combine(sets.TP.Kogarasumaru.MaxACC.AM3,{})

	-- Masamune TP Sets --
	sets.TP.Masamune = {
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Kasuga Domaru +1",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet="Flam. Gambieras +2",	
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Flamma Ring",
		ring2="Petrov Ring"	
			}
				
	sets.TP.Masamune.LowACC = set_combine(sets.TP.Masamune,{})			
	sets.TP.Masamune.MidACC = set_combine(sets.TP.Masamune.LowACC,{})
	sets.TP.Masamune.HighACC = set_combine(sets.TP.Masamune.MidACC,{})
	sets.TP.Masamune.MaxACC = set_combine(sets.TP.Masamune.HighACC,{})

	-- Masamune(Ionis) TP Sets --
	sets.TP.Masamune.Ionis = set_combine(sets.TP.Masamune,{})
	sets.TP.Masamune.LowACC.Ionis = set_combine(sets.TP.Masamune.LowACC,{})
	sets.TP.Masamune.MidACC.Ionis = set_combine(sets.TP.Masamune.MidACC,{})
	sets.TP.Masamune.HighACC.Ionis = set_combine(sets.TP.Masamune.HighACC,{})
	sets.TP.Masamune.MaxACC.Ionis = set_combine(sets.TP.Masamune.MaxACC,{})

	-- Masamune(SAM Roll) TP Sets --
	sets.TP.Masamune.STP = set_combine(sets.TP.Masamune,{})
	sets.TP.Masamune.LowACC.STP = set_combine(sets.TP.Masamune.LowACC,{})
	sets.TP.Masamune.MidACC.STP = set_combine(sets.TP.Masamune.MidACC,{})
	sets.TP.Masamune.HighACC.STP = set_combine(sets.TP.Masamune.HighACC,{})
	sets.TP.Masamune.MaxACC.STP = set_combine(sets.TP.Masamune.MaxACC,{})

	-- Masamune(Ionis + SAM Roll) TP Sets --
	sets.TP.Masamune.Ionis.STP = set_combine(sets.TP.Masamune.Ionis,{})
	sets.TP.Masamune.LowACC.Ionis.STP = set_combine(sets.TP.Masamune.LowACC.Ionis,{})
	sets.TP.Masamune.MidACC.Ionis.STP = set_combine(sets.TP.Masamune.MidACC,{})
	sets.TP.Masamune.HighACC.Ionis.STP = set_combine(sets.TP.Masamune.HighACC,{})
	sets.TP.Masamune.MaxACC.Ionis.STP = set_combine(sets.TP.Masamune.MaxACC,{})

	-- Polearm(AM Down) TP Sets --
	sets.TP.Polearm = {
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs="Wakido Haidate +3",
		feet="Flam. Gambieras +2",
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Chirich Ring +1"	
			}		
		
	sets.TP.Polearm.LowACC = set_combine(sets.TP.Polearm,{})	
	
	sets.TP.Polearm.MidACC = set_combine(sets.TP.Polearm.LowACC,{})
				
	sets.TP.Polearm.HighACC = set_combine(sets.TP.Polearm.MidACC,{})
				
	sets.TP.Polearm.MaxACC = set_combine(sets.TP.Polearm.HighACC,{})

	-- Polearm(AM Up) TP Sets --

	sets.TP.Polearm.AM = set_combine(sets.TP.Polearm,{})
	sets.TP.Polearm.LowACC.AM = set_combine(sets.TP.Polearm.LowACC,{})
	sets.TP.Polearm.MidACC.AM = set_combine(sets.TP.Polearm.MidACC,{})
	sets.TP.Polearm.HighACC.AM = set_combine(sets.TP.Polearm.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Polearm.MaxACC.AM = set_combine(sets.TP.Polearm.MaxACC,{})

	-- Polearm(AM Down: Ionis) TP Sets --
	sets.TP.Polearm.Ionis = set_combine(sets.TP.Polearm,{})
	sets.TP.Polearm.LowACC.Ionis =  set_combine(sets.TP.Polearm.LowACC,{})
	sets.TP.Polearm.MidACC.Ionis = set_combine(sets.TP.Polearm.MidACC,{})
	sets.TP.Polearm.HighACC.Ionis = set_combine(sets.TP.Polearm.HighACC,{})
	sets.TP.Polearm.MaxACC.Ionis = set_combine(sets.TP.Polearm.MaxACC,{})

	-- Polearm(AM Up: Ionis) TP Sets --
	sets.TP.Polearm.AM.Ionis =  set_combine(sets.TP.Polearm,{})
	sets.TP.Polearm.LowACC.AM.Ionis =  set_combine(sets.TP.Polearm.LowACC,{})
	sets.TP.Polearm.MidACC.AM.Ionis = set_combine(sets.TP.Polearm.MidACC,{})
	sets.TP.Polearm.HighACC.AM.Ionis = set_combine(sets.TP.Polearm.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Polearm.MaxACC.AM.Ionis = set_combine(sets.TP.Polearm.MaxACC,{})

	-- Polearm(AM Down: SAM Roll) TP Sets --
	sets.TP.Polearm.STP = set_combine(sets.TP.Polearm,{})
	sets.TP.Polearm.LowACC.STP = set_combine(sets.TP.Polearm.LowACC,{})
	sets.TP.Polearm.MidACC.STP = set_combine(sets.TP.Polearm.MidACC,{})
	sets.TP.Polearm.HighACC.STP = set_combine(sets.TP.Polearm.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Polearm.MaxACC.STP = set_combine(sets.TP.Polearm.MaxACC,{})

	-- Polearm(AM Up: SAM Roll) TP Sets --
	sets.TP.Polearm.AM.STP = set_combine(sets.TP.Polearm,{})
	sets.TP.Polearm.LowACC.AM.STP = set_combine(sets.TP.Polearm.LowACC,{})
	sets.TP.Polearm.MidACC.AM.STP = set_combine(sets.TP.Polearm.MidACC,{})
	sets.TP.Polearm.HighACC.AM.STP = set_combine(sets.TP.Polearm.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Polearm.MaxACC.AM.STP = set_combine(sets.TP.Polearm.MaxACC,{})

	-- Polearm(AM Down: Ionis + SAM Roll) TP Sets --
	sets.TP.Polearm.Ionis.STP = set_combine(sets.TP.Polearm,{})
	sets.TP.Polearm.LowACC.Ionis.STP = set_combine(sets.TP.Polearm.LowACC,{})
	sets.TP.Polearm.MidACC.Ionis.STP = set_combine(sets.TP.Polearm.MidACC,{})
	sets.TP.Polearm.HighACC.Ionis.STP = set_combine(sets.TP.Polearm.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Polearm.MaxACC.Ionis.STP = set_combine(sets.TP.Polearm.MaxACC,{})

	-- Polearm(AM Up: Ionis + SAM Roll) TP Sets --
	sets.TP.Polearm.AM.Ionis.STP = set_combine(sets.TP.Polearm,{})
	sets.TP.Polearm.LowACC.AM.Ionis.STP = set_combine(sets.TP.Polearm.LowACC,{})
	sets.TP.Polearm.MidACC.AM.Ionis.STP = set_combine(sets.TP.Polearm.MidACC,{})
	sets.TP.Polearm.HighACC.AM.Ionis.STP = set_combine(sets.TP.Polearm.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Polearm.MaxACC.AM.Ionis.STP = set_combine(sets.TP.Polearm.MaxACC,{})		
	
	-- Soboro(AM Down) TP Sets --
	sets.TP.Soboro = {
		ammo="Ginsen",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs="Wakido Haidate +3",
		feet="Flam. Gambieras +2",
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Regal Ring",
		ring2="Chirich Ring +1"	
			}		
		
	sets.TP.Soboro.LowACC = set_combine(sets.TP.Soboro,{})	
	
	sets.TP.Soboro.MidACC = set_combine(sets.TP.Soboro.LowACC,{})
				
	sets.TP.Soboro.HighACC = set_combine(sets.TP.Soboro.MidACC,{})
				
	sets.TP.Soboro.MaxACC = set_combine(sets.TP.Soboro.HighACC,{})

	-- Soboro(AM Up) TP Sets --

	sets.TP.Soboro.AM = set_combine(sets.TP.Soboro,{})
	sets.TP.Soboro.LowACC.AM = set_combine(sets.TP.Soboro.LowACC,{})
	sets.TP.Soboro.MidACC.AM = set_combine(sets.TP.Soboro.MidACC,{})
	sets.TP.Soboro.HighACC.AM = set_combine(sets.TP.Soboro.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Soboro.MaxACC.AM = set_combine(sets.TP.Soboro.MaxACC,{})

	-- Soboro(AM Down: Ionis) TP Sets --
	sets.TP.Soboro.Ionis = set_combine(sets.TP.Soboro,{})
	sets.TP.Soboro.LowACC.Ionis =  set_combine(sets.TP.Soboro.LowACC,{})
	sets.TP.Soboro.MidACC.Ionis = set_combine(sets.TP.Soboro.MidACC,{})
	sets.TP.Soboro.HighACC.Ionis = set_combine(sets.TP.Soboro.HighACC,{})
	sets.TP.Soboro.MaxACC.Ionis = set_combine(sets.TP.Soboro.MaxACC,{})

	-- Soboro(AM Up: Ionis) TP Sets --
	sets.TP.Soboro.AM.Ionis =  set_combine(sets.TP.Soboro,{})
	sets.TP.Soboro.LowACC.AM.Ionis =  set_combine(sets.TP.Soboro.LowACC,{})
	sets.TP.Soboro.MidACC.AM.Ionis = set_combine(sets.TP.Soboro.MidACC,{})
	sets.TP.Soboro.HighACC.AM.Ionis = set_combine(sets.TP.Soboro.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Soboro.MaxACC.AM.Ionis = set_combine(sets.TP.Soboro.MaxACC,{})

	-- Soboro(AM Down: SAM Roll) TP Sets --
	sets.TP.Soboro.STP = set_combine(sets.TP.Soboro,{})
	sets.TP.Soboro.LowACC.STP = set_combine(sets.TP.Soboro.LowACC,{})
	sets.TP.Soboro.MidACC.STP = set_combine(sets.TP.Soboro.MidACC,{})
	sets.TP.Soboro.HighACC.STP = set_combine(sets.TP.Soboro.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Soboro.MaxACC.STP = set_combine(sets.TP.Soboro.MaxACC,{})

	-- Soboro(AM Up: SAM Roll) TP Sets --
	sets.TP.Soboro.AM.STP = set_combine(sets.TP.Soboro,{})
	sets.TP.Soboro.LowACC.AM.STP = set_combine(sets.TP.Soboro.LowACC,{})
	sets.TP.Soboro.MidACC.AM.STP = set_combine(sets.TP.Soboro.MidACC,{})
	sets.TP.Soboro.HighACC.AM.STP = set_combine(sets.TP.Soboro.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Soboro.MaxACC.AM.STP = set_combine(sets.TP.Soboro.MaxACC,{})

	-- Soboro(AM Down: Ionis + SAM Roll) TP Sets --
	sets.TP.Soboro.Ionis.STP = set_combine(sets.TP.Soboro,{})
	sets.TP.Soboro.LowACC.Ionis.STP = set_combine(sets.TP.Soboro.LowACC,{})
	sets.TP.Soboro.MidACC.Ionis.STP = set_combine(sets.TP.Soboro.MidACC,{})
	sets.TP.Soboro.HighACC.Ionis.STP = set_combine(sets.TP.Soboro.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Soboro.MaxACC.Ionis.STP = set_combine(sets.TP.Soboro.MaxACC,{})

	-- Soboro(AM Up: Ionis + SAM Roll) TP Sets --
	sets.TP.Soboro.AM.Ionis.STP = set_combine(sets.TP.Soboro,{})
	sets.TP.Soboro.LowACC.AM.Ionis.STP = set_combine(sets.TP.Soboro.LowACC,{})
	sets.TP.Soboro.MidACC.AM.Ionis.STP = set_combine(sets.TP.Soboro.MidACC,{})
	sets.TP.Soboro.HighACC.AM.Ionis.STP = set_combine(sets.TP.Soboro.HighACC,{legs="Wakido Haidate +3"})
	sets.TP.Soboro.MaxACC.AM.Ionis.STP = set_combine(sets.TP.Soboro.MaxACC,{})		
	
	-- Hybrid Sets --
	sets.TP.Hybrid = {
		ammo="Staunch Tathlum +1",
		head="Flam. Zucchetto +2",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Amm Greaves", augments={'HP+45','VIT+10','Accuracy+14','Damage taken-1%',}},
		neck="Moonlight Nodowa",
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Genmei Earring",
		left_ring="Defending Ring",
		right_ring="Petrov Ring",
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}}
			}
	
	sets.TP.Hybrid.LowACC = set_combine(sets.TP.Hybrid,{})
	
	sets.TP.Hybrid.MidACC = set_combine(sets.TP.Hybrid.LowACC,{})
	
	sets.TP.Hybrid.HighACC = set_combine(sets.TP.Hybrid.MidACC,{})
	
	sets.TP.Hybrid.MaxACC = set_combine(sets.TP.Hybrid.HighACC,{})	
	
	-- MEVA Sets --
	sets.TP.MEVA = {
		ammo="Staunch Tathlum +1",
		head="Ken. Jinpachi +1",
		body="Ken. Samue +1",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet="Ken. Sune-ate +1",			
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",		
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Chirich Ring +1"
			}
	
	sets.TP.MEVA.LowACC = set_combine(sets.TP.MEVA,{})
	
	sets.TP.MEVA.MidACC = set_combine(sets.TP.MEVA.LowACC,{})
	
	sets.TP.MEVA.HighACC = set_combine(sets.TP.MEVA.MidACC,{})
	
	sets.TP.MEVA.MaxACC = set_combine(sets.TP.MEVA.HighACC,{})		
	
	-- MEVA Sets --
	sets.TP.SB = {
		ammo="Ginsen",
		head="Ken. Jinpachi +1",
		body="Ken. Samue +1",
		hands="Wakido Kote +3",
		legs="Ken. Hakama +1",
		feet="Ken. Sune-ate +1",			
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Damage taken-5%',}},
		waist="Ioskeha Belt +1",		
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Chirich Ring +1"
			}
	
	sets.TP.SB.LowACC = set_combine(sets.TP.SB,{})
	
	sets.TP.SB.MidACC = set_combine(sets.TP.SB.LowACC,{})
	
	sets.TP.SB.HighACC = set_combine(sets.TP.SB.MidACC,{})
	
	sets.TP.SB.MaxACC = set_combine(sets.TP.SB.HighACC,{})	
	
	-- Seigan TP Set --
	sets.TP.Seigan = {
		ammo="Amar Cluster",
		head="Kasuga Kabuto +1",
		body="Wakido Domaru +3",
		hands="Hizamaru Kote +2",
		legs="Hiza. Hizayoroi +2",
		ear2="Cryptic Earring",
		ring2="Hizamaru Ring"
			}

	-- Third Eye TP Set --
	sets.TP['Third Eye'] = {legs="Sakonji Haidate +3"}

	-- PDT/MDT/Utility Sets --

	sets.PDT = {
		ammo="Staunch Tathlum +1",
		head="Ynglinga Sallet",
		body="Wakido Domaru +3",
		hands="Sakonji Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Amm Greaves", augments={'HP+45','VIT+10','Accuracy+14','Damage taken-1%',}},		
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Genmei Earring",
		ring1="Defending Ring",
		ring2="Hizamaru Ring"
			}			

	sets.PDT.Hasso = set_combine(sets.PDT,{
		ammo="Staunch Tathlum +1",
		head="Ynglinga Sallet",
		body="Wakido Domaru +3",
		hands="Wakido Kote +3",
		legs={ name="Ryuo Hakama +1", augments={'Accuracy+25','"Store TP"+5','Phys. dmg. taken -4',}},
		feet={ name="Amm Greaves", augments={'HP+45','VIT+10','Accuracy+14','Damage taken-1%',}},		
		neck="Moonlight Nodowa",
		back={ name="Smertrios's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Store TP"+10','Phys. dmg. taken-10%',}},
		waist="Ioskeha Belt +1",			
		ear1="Telos Earring",
		ear2="Genmei Earring",
		ring1="Defending Ring",
		ring2="Patricius Ring"	
			})

	sets.MDT = {
		ammo="Staunch Tathlum +1",
		head="Ken. Jinpachi +1",
		body="Tartarus Platemail",
		hands="Ken. Tekko +1",
		legs={ name="Sakonji Haidate +3", augments={'Enhances "Shikikoyo" effect',}},
		feet={ name="Amm Greaves", augments={'HP+45','VIT+10','Accuracy+14','Damage taken-1%',}},
		neck="Loricate Torque +1",
		waist="Carrier's Sash",
		left_ear="Sanare Earring",
		right_ear="Mujin Stud",
		left_ring="Defending Ring",
		right_ring="Shadow Ring",
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Magic dmg. taken-10%',}}
			}
			
	sets.MDT.ShellraV = {
		ammo="Staunch Tathlum +1",
		head="Ken. Jinpachi +1",
		body="Ken. Samue +1",
		hands="Ken. Tekko +1",
		legs="Ken. Hakama +1",
		feet="Ken. Sune-ate +1",			
		neck="Warder's Charm +1",
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Magic dmg. taken-10%',}},
		waist="Carrier's Sash",			
		ear1="Sanare Earring",
		ear2="Mujin Stud",
		ring1="Defending Ring",
		ring2="Shadow Ring"
			}
			
	sets.HP = {
		ammo="Staunch Tathlum +1",
		head="Loess Barbuta +1",
		body="Ken. Samue +1",
		hands="Ken. Tekko +1",
		legs="Ken. Hakama +1",
		feet={ name="Amm Greaves", augments={'HP+45','VIT+10','Accuracy+14','Damage taken-1%',}},	
		neck="Loricate Torque +1",
		waist="Ioskeha Belt +1",
		left_ear="Odnowa Earring +1",
		right_ear="Odnowa Earring",
		left_ring="Defending Ring",
		right_ring="Eihwaz Ring",
		back="Moonlight Cape"
			}			

	sets.Cursna = {
		neck="Nicander's Necklace",
		waist="Gishdubar Sash",
		left_ring="Eshmun's Ring",
		right_ring="Eshmun's Ring"	
			}	

	-- WS Base Set --
	sets.WS = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Fotia Belt",			
		ear1="Moonshade Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			}

	-- Tachi: Jinpu Sets --
	sets.WS["Tachi: Jinpu"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},
		body="Sakonji Domaru +3",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs="Wakido Haidate +3",
		feet={ name="Founder's Greaves", augments={'VIT+6','Accuracy+11','"Mag.Atk.Bns."+8',}},			
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Moonshade Earring",
		ear2="Friomisi Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"
			}
	
	sets.WS["Tachi: Jinpu"].LowACC = set_combine(sets.WS["Tachi: Jinpu"],{})
	
	sets.WS["Tachi: Jinpu"].MidACC = set_combine(sets.WS["Tachi: Jinpu"].LowACC,{})
	
	sets.WS["Tachi: Jinpu"].HighACC = set_combine(sets.WS["Tachi: Jinpu"].MidACC,{})
	
	sets.WS["Tachi: Jinpu"].MaxACC = set_combine(sets.WS["Tachi: Jinpu"].HighACC,{})
	
	-- Tachi: Fudo Sets --
	sets.WS["Tachi: Fudo"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Moonshade Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"
			}
	
	sets.WS["Tachi: Fudo"].LowACC = set_combine(sets.WS["Tachi: Fudo"],{})
	
	sets.WS["Tachi: Fudo"].MidACC = set_combine(sets.WS["Tachi: Fudo"].LowACC,{
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Moonshade Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			})	
	
	sets.WS["Tachi: Fudo"].HighACC = set_combine(sets.WS["Tachi: Fudo"].MidACC,{
		ammo="Knobkierrie",
		head="Flam. Zucchetto +2",			
		body="Sakonji Domaru +3",
		hands="Sakonji Kote +3",
		legs="Wakido Haidate +3",
		feet="Flam. Gambieras +2",	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Fotia Belt",			
		ear1="Moonshade Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			})
	
	sets.WS["Tachi: Fudo"].MaxACC = set_combine(sets.WS["Tachi: Fudo"].HighACC,{
		ammo="Knobkierrie",
		head="Wakido Kabuto +3",			
		body="Sakonji Domaru +3",
		hands="Wakido Kote +3",
		legs="Wakido Haidate +3",
		feet="Wakido Sune. +3",	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Fotia Belt",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Regal Ring",
		ring2="Karieyh Ring"		
			})	

	-- Tachi: Fudo(SAM Roll) Sets --
	sets.WS["Tachi: Fudo"].STP = set_combine(sets.WS["Tachi: Fudo"],{})
	sets.WS["Tachi: Fudo"].LowACC.STP = set_combine(sets.WS["Tachi: Fudo"].LowACC,{})
	sets.WS["Tachi: Fudo"].MidACC.STP = set_combine(sets.WS["Tachi: Fudo"].MidACC,{})
	sets.WS["Tachi: Fudo"].HighACC.STP = set_combine(sets.WS["Tachi: Fudo"].HighACC,{})
	sets.WS["Tachi: Fudo"].MaxACC.STP = set_combine(sets.WS["Tachi: Fudo"].MaxACC,{})

	-- Tachi: Fudo(Attack) Set --
	sets.WS["Tachi: Fudo"].ATT = set_combine(sets.WS["Tachi: Fudo"],{})

	-- Tachi: Shoha Sets --
	sets.WS["Tachi: Shoha"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Moonshade Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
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

	-- Tachi: Kaiten Sets --
	sets.WS["Tachi: Kaiten"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Ishvara Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"
			}
	
	sets.WS["Tachi: Kaiten"].LowACC = set_combine(sets.WS["Tachi: Kaiten"],{})
	
	sets.WS["Tachi: Kaiten"].MidACC = set_combine(sets.WS["Tachi: Kaiten"].LowACC,{})
	
	sets.WS["Tachi: Kaiten"].HighACC = set_combine(sets.WS["Tachi: Kaiten"].MidACC,{
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Ishvara Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			})
	
	sets.WS["Tachi: Kaiten"].MaxACC = set_combine(sets.WS["Tachi: Kaiten"].HighACC,{
		ammo="Knobkierrie",
		head="Wakido Kabuto +3",			
		body="Sakonji Domaru +3",
		hands="Wakido Kote +3",
		legs="Wakido Haidate +3",
		feet="Wakido Sune. +3",	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Fotia Belt",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Regal Ring",
		ring2="Karieyh Ring"
			})

	-- Tachi: Kaiten(SAM Roll) Sets --
	sets.WS["Tachi: Kaiten"].STP = set_combine(sets.WS["Tachi: Kaiten"],{})
	sets.WS["Tachi: Kaiten"].LowACC.STP = set_combine(sets.WS["Tachi: Kaiten"].LowACC,{})
	sets.WS["Tachi: Kaiten"].MidACC.STP = set_combine(sets.WS["Tachi: Kaiten"].MidACC,{})
	sets.WS["Tachi: Kaiten"].HighACC.STP = set_combine(sets.WS["Tachi: Kaiten"].HighACC,{})
	sets.WS["Tachi: Kaiten"].MaxACC.STP = set_combine(sets.WS["Tachi: Kaiten"].MaxACC,{})

	-- Tachi: Kaiten(Attack) Set --
	sets.WS["Tachi: Kaiten"].ATT = set_combine(sets.WS["Tachi: Kaiten"],{})	

	-- Tachi: Rana Sets --
	sets.WS["Tachi: Rana"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Telos Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"
			}

	sets.WS["Tachi: Rana"].LowACC = set_combine(sets.WS["Tachi: Rana"],{})				
	
	sets.WS["Tachi: Rana"].MidACC = set_combine(sets.WS["Tachi: Rana"].LowACC,{})
	
	sets.WS["Tachi: Rana"].HighACC = set_combine(sets.WS["Tachi: Rana"].MidACC,{
		ammo="Knobkierrie",
		head="Wakido Kabuto +3",			
		body="Sakonji Domaru +3",
		hands="Sakonji Kote +3",
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Fotia Belt",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			})
	
	sets.WS["Tachi: Rana"].MaxACC = set_combine(sets.WS["Tachi: Rana"].HighACC,{
		ammo="Knobkierrie",
		head="Wakido Kabuto +3",			
		body="Sakonji Domaru +3",
		hands="Sakonji Kote +3",
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Fotia Belt",			
		ear1="Telos Earring",
		ear2="Cessance Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			})

	-- Tachi: Rana(SAM Roll) Sets --
	sets.WS["Tachi: Rana"].STP = set_combine(sets.WS["Tachi: Rana"],{})
	sets.WS["Tachi: Rana"].LowACC.STP = set_combine(sets.WS["Tachi: Rana"].LowACC,{})
	sets.WS["Tachi: Rana"].MidACC.STP = set_combine(sets.WS["Tachi: Rana"].MidACC,{})
	sets.WS["Tachi: Rana"].HighACC.STP = set_combine(sets.WS["Tachi: Rana"].HighACC,{})
	sets.WS["Tachi: Rana"].MaxACC.STP = set_combine(sets.WS["Tachi: Rana"].MaxACC,{})
	
	-- Tachi: Rana(Attack) Set --
	sets.WS["Tachi: Rana"].ATT = set_combine(sets.WS["Tachi: Rana"],{})

	-- Tachi: Ageha Sets --
	sets.WS["Tachi: Ageha"] = {
		ammo="Hydrocera",
		head="Flam. Zucchetto +2",			
		body="Flamma Korazin +2",
		hands="Flam. Manopolas +2",
		legs="Flamma Dirs +2",
		feet="Flam. Gambieras +2",	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Fotia Belt",			
		ear1="Digni. Earring",
		ear2="Gwati Earring",
		ring1="Stikini Ring",
		ring2="Stikini Ring"
			}
	
	sets.WS["Tachi: Ageha"].LowACC = set_combine(sets.WS["Tachi: Ageha"],{})
	
	sets.WS["Tachi: Ageha"].MidACC = set_combine(sets.WS["Tachi: Ageha"].LowACC,{})
	
	sets.WS["Tachi: Ageha"].HighACC = set_combine(sets.WS["Tachi: Ageha"].MidACC,{})
	
	sets.WS["Tachi: Ageha"].MaxACC = set_combine(sets.WS["Tachi: Ageha"].HighACC,{})

	-- Tachi: Ageha(SAM Roll) Sets --
	sets.WS["Tachi: Ageha"].STP = set_combine(sets.WS["Tachi: Ageha"],{})
	sets.WS["Tachi: Ageha"].LowACC.STP = set_combine(sets.WS["Tachi: Ageha"].LowACC,{})
	sets.WS["Tachi: Ageha"].MidACC.STP = set_combine(sets.WS["Tachi: Ageha"].MidACC,{})
	sets.WS["Tachi: Ageha"].HighACC.STP = set_combine(sets.WS["Tachi: Ageha"].HighACC,{})
	sets.WS["Tachi: Ageha"].MaxACC.STP = set_combine(sets.WS["Tachi: Ageha"].MaxACC,{})

	-- Tachi: Ageha(Attack) Set --
	sets.WS["Tachi: Ageha"].ATT = set_combine(sets.WS["Tachi: Ageha"],{})	
	
	-- Namas Arrow Sets --
	sets.WS["Namas Arrow"] = {
		head={ name="Sakonji Kabuto +3", augments={'Enhances "Ikishoten" effect',}},
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands={ name="Acro Gauntlets", augments={'Rng.Acc.+15 Rng.Atk.+15','Weapon Skill Acc.+19','Weapon skill damage +3%',}},
		legs="Wakido Haidate +3",
		feet="Wakido Sune. +3",			
		neck="Fotia Gorget",
		back={ name="Smertrios's Mantle", augments={'STR+20','Rng.Acc.+20 Rng.Atk.+20','STR+10','Weapon skill damage +10%',}},
		waist="Fotia Belt",			
		ear1="Telos Earring",
		ear2="Ishvara Earring",
		ring1="Regal Ring",
		ring2="Karieyh Ring"	
			}

	sets.WS["Namas Arrow"].LowACC = set_combine(sets.WS["Namas Arrow"],{})				
	
	sets.WS["Namas Arrow"].MidACC = set_combine(sets.WS["Namas Arrow"].LowACC,{})
	
	sets.WS["Namas Arrow"].HighACC = set_combine(sets.WS["Namas Arrow"].MidACC,{})
	
	sets.WS["Namas Arrow"].MaxACC = set_combine(sets.WS["Namas Arrow"].HighACC,{})

	-- Apex Arrow Sets --
	sets.WS["Apex Arrow"] = {
		head={ name="Sakonji Kabuto +3", augments={'Enhances "Ikishoten" effect',}},
		body={ name="Sakonji Domaru +3", augments={'Enhances "Overwhelm" effect',}},
		hands="Kobo Kote",
		legs="Wakido Haidate +3",
		feet="Wakido Sune. +3",
		neck="Marked Gorget",
		waist="Eschan Stone",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Regal Ring",
		right_ring="Karieyh Ring",
		back={ name="Smertrios's Mantle", augments={'STR+20','Rng.Acc.+20 Rng.Atk.+20','STR+10','Weapon skill damage +10%',}}		
			}
	
	sets.WS["Apex Arrow"].LowACC = set_combine(sets.WS["Apex Arrow"],{})
	
	sets.WS["Apex Arrow"].MidACC = set_combine(sets.WS["Apex Arrow"].LowACC,{})
	
	sets.WS["Apex Arrow"].HighACC = set_combine(sets.WS["Apex Arrow"].MidACC,{})
	
	sets.WS["Apex Arrow"].MaxACC = set_combine(sets.WS["Apex Arrow"].HighACC,{})

	-- Impulse Drive Sets --
	sets.WS["Impulse Drive"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Ishvara Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			}
	
	sets.WS["Impulse Drive"].LowACC = set_combine(sets.WS["Impulse Drive"],{})
	
	sets.WS["Impulse Drive"].MidACC = set_combine(sets.WS["Impulse Drive"].LowACC,{})
	
	sets.WS["Impulse Drive"].HighACC = set_combine(sets.WS["Impulse Drive"].MidACC,{})
	
	sets.WS["Impulse Drive"].MaxACC = set_combine(sets.WS["Impulse Drive"].HighACC,{})	
	
	-- Stardiver Sets --
	sets.WS["Stardiver"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Ishvara Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			}
	
	sets.WS["Stardiver"].LowACC = set_combine(sets.WS["Stardiver"],{})
	
	sets.WS["Stardiver"].MidACC = set_combine(sets.WS["Stardiver"].LowACC,{})
	
	sets.WS["Stardiver"].HighACC = set_combine(sets.WS["Stardiver"].MidACC,{})
	
	sets.WS["Stardiver"].MaxACC = set_combine(sets.WS["Stardiver"].HighACC,{})	
	
	-- Sonic Thrust Sets --
	sets.WS["Sonic Thrust"] = {
		ammo="Knobkierrie",
		head={ name="Valorous Mask", augments={'Accuracy+27','Weapon skill damage +5%','AGI+5',}},			
		body="Sakonji Domaru +3",
		hands={ name="Valorous Mitts", augments={'Accuracy+24','Weapon skill damage +5%','STR+1','Attack+9',}},
		legs="Wakido Haidate +3",
		feet={ name="Valorous Greaves", augments={'Attack+8','Weapon skill damage +5%','DEX+4','Accuracy+12',}},	
		neck="Sam. Nodowa +2",
		back={ name="Smertrios's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Damage taken-5%',}},
		waist="Windbuffet Belt +1",			
		ear1="Ishvara Earring",
		ear2="Brutal Earring",
		ring1="Niqmaddu Ring",
		ring2="Karieyh Ring"	
			}
	
	sets.WS["Sonic Thrust"].LowACC = set_combine(sets.WS["Sonic Thrust"],{})
	
	sets.WS["Sonic Thrust"].MidACC = set_combine(sets.WS["Sonic Thrust"].LowACC,{})
	
	sets.WS["Sonic Thrust"].HighACC = set_combine(sets.WS["Sonic Thrust"].MidACC,{})
	
	sets.WS["Sonic Thrust"].MaxACC = set_combine(sets.WS["Sonic Thrust"].HighACC,{})	
	
	-- JA Sets --
	
	sets.Enmity = {
		ammo="Sapience Orb",
		head="Loess Barbuta +1",
		body="Emet Harness +1",
		hands={ name="Acro Gauntlets", augments={'Enmity+10',}},
		legs={ name="Acro Breeches", augments={'Enmity+10',}},
		feet={ name="Acro Leggings", augments={'Enmity+10',}},
		neck="Unmoving Collar +1",
		waist="Trance Belt",
		left_ear="Trux Earring",
		right_ear="Cryptic Earring",
		left_ring="Supershear Ring",
		right_ring="Eihwaz Ring",
		back={ name="Smertrios's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity+10','Magic dmg. taken-10%',}}	
			}
			
	sets.JA = {}
			
	sets.JA.Meditate = set_combine(sets.Enmity,{head="Wakido Kabuto +3",hands="Sakonji Kote +3",back="Smertrios's Mantle"})
	
	sets.JA["Warding Circle"] = set_combine(sets.Enmity,{head="Wakido Kabuto +3"})
	
	sets.JA["Blade Bash"] = set_combine(sets.Enmity,{head="Sakonji Kote +3"})
	
	sets.JA["Provoke"] = set_combine(sets.Enmity,{})
	
	-- Waltz Set --
	sets.Waltz = {}

	sets.Precast = {}
	
	-- Fastcast Set --
	sets.Precast.FastCast = {
		ammo="Sapience Orb",
		hands="Leyline Gloves",
		legs="Arjuna Breeches",
		neck="Voltsurge Torque",
		ear1="Loquacious Earring",
		ear2="Etiolation Earring",		
		ring1="Prolix Ring",
		ring2="Rahab Ring",
		back={ name="Smertrios's Mantle", augments={'"Fast Cast"+10',}}
			}

	sets.Midcast = {}
	-- Magic Haste Set --
	sets.Midcast.Haste = set_combine(sets.PDT,{})

end
	
function pretarget(spell,action)
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
    elseif spell.name ~= 'Ranged' and spell.type ~= 'WeaponSkill' then
        if spell.action_type == 'Ability' then
            if spell and (windower.ffxi.get_ability_recasts()[spell.recast_id] >= 1) then
				
                cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [ On timer! ]')
                return
            end
        elseif spell.action_type == 'Magic' then
            if spell and (windower.ffxi.get_spell_recasts()[spell.recast_id] >= 1) then
                cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [ On timer! ]')
                return
            end
        end		
	elseif spell.english == "Berserk" and buffactive.Berserk and buffactive.Aggressor then -- Change Aggressor To Warcry If Berserk & Aggressor are On --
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
	elseif spell.english == "Meditate" and player.tp > 2200 then -- Cancel Meditate If TP Is Above 2200 --
		cancel_spell()
		add_to_chat(123, spell.name .. ' Canceled: ['..player.tp..' TP]')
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
			if spell.english ~="Tachi: Kaiten" and not buffactive["Aftermath"] and Auto_AM == 'ON' and player.tp >999 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Tachi: Kaiten]')
				send_command('input /ws "Tachi: Kaiten" <t>')
				return
			end
-- Mythic Auto-AM controls
		elseif WeaponArray[WeaponIndex] == "Kogarasumaru" then
			if spell.english ~="Tachi: Rana" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp >999 then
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
			elseif spell.english == "Tachi: Rana" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp < 3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
				return
			end		
-- Empyrean Auto-AM controls
		elseif WeaponArray[WeaponIndex] == "Masamune" then
			if spell.english ~="Tachi: Fudo" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp >999 then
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
			elseif spell.english == "Tachi: Fudo" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp < 3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
				return
			end					
		else			
			if spell.target.distance > target_distance then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [Out of Range]')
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
		if player.status ~= 'Engaged' then -- Cancel WS If You Are Not Engaged. Can Delete It If You Don't Need It --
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
				equipSet = set_combine(equipSet,{hands="Kasuga Kote +1"})
			end
			if buffactive.Sengikori then -- Equip Kas. Sune-Ate +1 When Sengikori Is On --
				equipSet = set_combine(equipSet,{feet="Kas. Sune-Ate +1"})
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
			if TypeIndex == 1 and spell.english == "Tachi: Fudo" then 
				if player.tp > 2990 or buffactive.Sekkanoki or (player.tp > 1990 and buffactive.Hagakure) then		
					if world.time <= (7*60) or world.time >= (17*60) then
						if buffactive["Aftermath: Lv.3"] then
							equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"}) -- 3000 TP or Sekkanoki or Hagakure(2000+ TP) - Equip Lugra Earring +1 & Lugra Earring During AM3 From Dusk To Dawn --
						else
							equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"}) -- 3000 TP or Sekkanoki or Hagakure(2000+ TP) - Equip Lugra Earring +1 From Dusk To Dawn --
						end
					else
						equipSet = set_combine(equipSet,{ear1="Ishvara Earring"}) -- 3000 TP or Sekkanoki or Hagakure(2000+ TP) - Equip Vulcan's Pearl --
					end
				elseif buffactive["Aftermath: Lv.3"] then
					if world.time <= (7*60) or world.time >= (17*60) then
						equipSet = set_combine(equipSet,{}) -- Equip Lugra Earring +1 Instead of Brutal Earring During AM3 From Dusk To Dawn --
					else
						equipSet = set_combine(equipSet,{}) -- Equip Vulcan's Pearl Instead of Brutal Earring During AM3 --
					end
				end
			end
			if TypeIndex == 1 and (spell.english == "Tachi: Shoha" or spell.english == "Tachi: Kasha") and (player.tp > 2990 or buffactive.Sekkanoki or (player.tp > 1990 and buffactive.Hagakure)) then
				if world.time <= (7*60) or world.time >= (17*60) then
					equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"}) -- 3000 TP or Sekkanoki or Hagakure(2000+ TP) - Equip Lugra Earring +1 From Dusk To Dawn --
				else
					equipSet = set_combine(equipSet,{ear1="Ishvara Earring"}) -- 3000 TP or Sekkanoki or Hagakure(2000+ TP) - Equip Vulcan's Pearl / WSD earring(s)--
				end
			end
			if TypeIndex == 1 and spell.english == "Tachi: Rana" and (world.time <= (7*60) or world.time >= (17*60)) then -- Equip Lugra Earring +1 From Dusk To Dawn --
				equipSet = set_combine(equipSet,{})
			end	
			equip(equipSet)
		end
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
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
		refine_waltz(spell,action)
		equip(sets.Waltz)
	elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
	end
	if Twilight == 'Twilight' then
		equip(sets.Twilight)
	end
end

function midcast(spell,action)
	if spell.action_type == 'Ranged Attack' then
		equipSet = sets.Midshot
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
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
		else
			equip(sets.Midcast.Haste)
		end
	end
end

function aftercast(spell,action)
	if not spell.interrupted then
		if spell.english == "Tachi: Ageha" then-- Ageha Debuff Timer --
			send_command('input /party Tachi: Ageha [DEF Down (25%) - ON]')
			send_command('wait 150;input /party Ageha Effect: [WEARING OFF IN 30 SEC.];wait 20;input /party Ageha Effect: [WEARING OFF IN 10 SEC.];wait 10;Ageha Effect: [OFF]')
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
	if HP == 'ON' then
		equip(sets.HP)	
	elseif Armor == 'PDT' then
		if buffactive["Hasso"] then
			equip(sets.PDT.Hasso)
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
			equipSet = equipSet["SB"]
		end			
		if equipSet[WeaponArray[WeaponIndex]] then
			equipSet = equipSet[WeaponArray[WeaponIndex]]
		end
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if buffactive["Aftermath"] and equipSet["AM"] then
			equipSet = equipSet["AM"]
		end		
		if buffactive["Aftermath: Lv.3"] and equipSet["AM3"] then
			equipSet = equipSet["AM3"]
		end
		if buffactive.Ionis and equipSet["Ionis"] then
			equipSet = equipSet["Ionis"]
		end
		if buffactive["Samurai Roll"] and equipSet["STP"] and Samurai_Roll == 'ON' then
			equipSet = equipSet["STP"]
		end
		if buffactive.Seigan and Seigan == 'ON' then -- Use Seigan Toggle For Seigan TP Set --
			equipSet = set_combine(equipSet,sets.TP.Seigan)
			if buffactive["Third Eye"] and Third_Eye == 'ON' then -- Use Third Eye Toggle For Third Eye TP Set --
				equipSet = set_combine(equipSet,sets.TP["Third Eye"])
			end
		if buffactive["doom"] then
			equipSet = set_combine(equipSet,sets.Cursna)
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
			equipSet = set_combine(equipSet,{neck="Ygnas's Resolve +1"})
		end
		if world.area:endswith('Adoulin') then
			equipSet = set_combine(equipSet,{body="Councilor's Garb"})
		end	
		if buffactive['Doom'] then
			equipSet = set_combine(equipSet,sets.Cursna)
		end
		equip(equipSet)
	end
	if Twilight == 'Twilight' then
		equip(sets.Twilight)
	end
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
	elseif buff == "Aftermath" then -- Relic AM Timer --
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
		if HP == 'ON' then
			HP = 'OFF'
			add_to_chat(123,'HP Set: [Unlocked]')
		else
			HP = 'ON'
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
		if Auto_AM == 'ON' then
			Auto_AM = 'OFF'
			add_to_chat(123,'Auto-aftermath: [Disabled]')
		else
			Auto_AM = 'ON'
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

function refine_waltz(spell,action)
	if spell.type ~= 'Waltz' then
		return
	end

	if spell.name == "Healing Waltz" or spell.name == "Divine Waltz" then
		return
	end

	local newWaltz = spell.english
	local waltzID

	local missingHP

	if spell.target.type == "SELF" then
		missingHP = player.max_hp - player.hp
	elseif spell.target.isallymember then
		local target = find_player_in_alliance(spell.target.name)
		local est_max_hp = target.hp / (target.hpp/100)
		missingHP = math.floor(est_max_hp - target.hp)
	end

	if missingHP ~= nil then
		if player.sub_job == 'DNC' then
			if missingHP < 40 and spell.target.name == player.name then
				add_to_chat(123,'Full HP!')
				cancel_spell()
				return
			elseif missingHP < 150 then
				newWaltz = 'Curing Waltz'
				waltzID = 190
			elseif missingHP < 300 then
				newWaltz = 'Curing Waltz II'
				waltzID = 191
			else
				newWaltz = 'Curing Waltz III'
				waltzID = 192
			end
		else
			return
		end
	end

	local waltzTPCost = {['Curing Waltz'] = 20, ['Curing Waltz II'] = 35, ['Curing Waltz III'] = 50}
	local tpCost = waltzTPCost[newWaltz]

	local downgrade

	if player.tp < tpCost then

		if player.tp < 20 then
			add_to_chat(123, 'Insufficient TP ['..tostring(player.tp)..']. Cancelling.')
			cancel_spell()
			return
		elseif player.tp < 35 then
			newWaltz = 'Curing Waltz'
		elseif player.tp < 50 then
			newWaltz = 'Curing Waltz II'
		end

		downgrade = 'Insufficient TP ['..tostring(player.tp)..']. Downgrading to '..newWaltz..'.'
	end

	if newWaltz ~= spell.english then
		send_command('@input /ja "'..newWaltz..'" '..tostring(spell.target.raw))
		if downgrade then
			add_to_chat(8, downgrade)
		end
		cancel_spell()
		return
	end

	if missingHP > 0 then
		add_to_chat(8,'Trying to cure '..tostring(missingHP)..' HP using '..newWaltz..'.')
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