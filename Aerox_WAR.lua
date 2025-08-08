function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC","MaxACC"} -- 4 Levels Of Accuracy Sets For TP/WS/Hybrid. First Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below. Most of These Sets Are Empty So You Need To Edit Them On Your Own. Remember To Check What The Combined Set Is For Each Sets. --
	WeaponIndex = 1
	WeaponArray = {"Chango","Fencer","Ragnarok","DualWield"} -- Default Main Weapon Is Conqueror. Can Delete Any Weapons/Sets That You Don't Need Or Replace/Add The New Weapons That You Want To Use. --
	IdleIndex = 1
	IdleArray = {"Movement","Regen","HP"} -- Default Idle Set Is Movement --
	Armor = 'None'
	Twilight = 'None'
	Attack = 'OFF' -- Set Default WS Attack Set ON or OFF Here --
	Samurai_Roll = 'ON' -- Set Default SAM Roll ON or OFF Here --
	Fighers_Roll = 'ON' -- Set Default Figher's Roll ON or OFF Here --	
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --
	
	TP_Bonus_WS_List = S{
			'Savage Blade','Impulse Drive','Upheaval',"Ukko's Fury"}		
	Elemental_WS_List = S{
           'Cataclysm', 'Sanguine Blade'}   
	
-- SAMPLE KEYBIND --
-- The following binds Ctrl+B to Blade Bash
-- send_command('bind ^b input /ja "Blade Bash" <t>')
-- The following binds F9 to your accuracy toggle (from the TOGGLE INDEX)
-- send_command('bind f9 gs c acc')	
	
--||||||||||||||||||||||||||||||||||--
--********** CUSTOM BINDS **********--
--||||||||||||||||||||||||||||||||||--		
	
	 -- Keybind Swaps --
	send_command('wait 6;input /lockstyleset 41')
	send_command('bind f11 gs c pdt') -- PDT
	send_command('bind !f12 gs c acc') -- ACC toggle key 7
	send_command('bind ~f11 gs c weapon') -- Weapon Toggle key 5
	send_command('bind ~f12 gs c hybrid') -- Hybrid key 9
	send_command('bind ^f12 gs c idle') -- Idle key 8
	send_command('bind !f10 gs c att') -- attmode key 3
	send_command('wait 1; exec Balguss_settings.txt')
	send_command('wait 1; exec command_aliases.txt') --
	
    -- Engage remotes: --
    send_command('bind ^b input //sat youattack eliissa')
	
--|||||||||||||||||||||||||||||||||||||||||--
--********** ELEMENTAL MISC BITS **********--
--|||||||||||||||||||||||||||||||||||||||||--		

	-- Gavialis Helm --
	elements = {}
	elements.equip = {head="Gavialis Helm"}
	elements["Ukko's Fury"] = S{"Light","Lightning","Wind"}
	elements.Resolution = S{"Lightning","Wind","Earth"}

	sc_map = {SC1="UkkosFury", SC2="KingsJustice", SC3="Berserk"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --
	
	-- Elemental Obi --
	sets.Obi = { waist="Hachirin-no-Obi",}
	sets.Obi.Lightning = { waist="Hachirin-no-Obi",}
	sets.Obi.Water = { waist="Hachirin-no-Obi",}
	sets.Obi.Fire = { waist="Hachirin-no-Obi",}
	sets.Obi.Ice = { waist="Hachirin-no-Obi",}
	sets.Obi.Wind = { waist="Hachirin-no-Obi",}
	sets.Obi.Earth = { waist="Hachirin-no-Obi",}
	sets.Obi.Light = { waist="Hachirin-no-Obi",}
	sets.Obi.Dark = { waist="Hachirin-no-Obi",}	
	
	-- Skillchain Mode Gear --
	sets.skillchain = {
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Nyame Gauntlets", augments={'Path: B',},hp=91,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		}
	
	sets.skillchain.equip = {}	

	sets.skillchain.equip.light = {}	

--|||||||||||||||||||||||||||||||--
--********** IDLE SETS **********--
--|||||||||||||||||||||||||||||||--	

	sets.Idle = {}
		
	-- Regen Sets --
	sets.Idle.Regen = {
		ammo="Staunch Tathlum +1",
		head={name="Sakpata's Helm",hp=91,},
		body={ name="Sacro Breastplate",hp=182,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={name="Sakpata's Cuisses",hp=114,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck="Bathy Choker +1",
		waist="Flume Belt +1",
		left_ear="Infused Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',},hp=110,},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Moonlight Cape",hp=275,},
		}
			
	sets.Idle.Regen.Chango = set_combine(sets.Idle.Regen,{
			main="Chango",
			sub="Utu Grip",})
			
	sets.Idle.Regen.Fencer = set_combine(sets.Idle.Regen,{})
	
	sets.Idle.Regen.Ragnarok = set_combine(sets.Idle.Regen,{
			main="Ragnarok",
			sub="Utu Grip",})
			
	sets.Idle.Regen.DualWield = set_combine(sets.Idle.Regen,{})

	-- Idle Movement --
	
	sets.Idle.Movement = set_combine(sets.Idle.Regen,{
		feet="Hermes' Sandals"
			})
	
	sets.Idle.Movement.Chango = set_combine(sets.Idle.Movement,{
			main="Chango",
			sub="Utu Grip",})
			
	sets.Idle.Movement.Fencer = set_combine(sets.Idle.Movement,{})
	
	sets.Idle.Movement.Ragnarok = set_combine(sets.Idle.Movement,{
			main="",
			sub="Utu Grip",})
			
	sets.Idle.Movement.DualWield = set_combine(sets.Idle.Movement,{})
	
	-- Idle HP --
	
	sets.Idle.HP = set_combine(sets.Idle.Regen,{
		ammo="Eluder's Sachet",
		head={ name="Hjarrandi Helm",hp=114,},
		body={ name="Hjarrandi Breast.",hp=228,},
		hands={ name="Souv. Handsch. +1", augments={'HP+65','Shield skill +15','Phys. dmg. taken -4',},hp=229,},
		legs={ name="Sakpata's Cuisses", augments={'Path: A',},hp=114},
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=227,},
		neck={ name="Unmoving Collar +1", augments={'Path: A',},hp=200,},
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear={ name="Tuisto Earring",hp=150,},
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',},hp=110,},
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring={ name="Moonlight Ring",hp=110,},
		back={ name="Moonlight Cape",hp=275,},
			})
	
	sets.Idle.HP.Chango = set_combine(sets.Idle.HP,{
			main="Chango",
			sub="Utu Grip",})
			
	sets.Idle.HP.Fencer = set_combine(sets.Idle.HP,{})
	
	sets.Idle.HP.Ragnarok = set_combine(sets.Idle.HP,{
			main="",
			sub="Utu Grip",})
			
	sets.Idle.HP.DualWield = set_combine(sets.Idle.HP,{})

	sets.Twilight = {}
	
--|||||||||||||||||||||||||||||--
--********** TP SETS **********--
--|||||||||||||||||||||||||||||--	

	sets.TP = {}

--||||||||||||||||||||||||||||||||||||--
--********** CHANGO TP SETS **********--
--||||||||||||||||||||||||||||||||||||--	

	sets.TP.Chango = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Hjarrandi Helm",hp=114,},
		body={ name="Boii Lorica +3",hp=96,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Pumm. Calligae +3",hp=55,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		}
		
	sets.TP.Chango.MidACC = set_combine(sets.TP.Chango,{})
	sets.TP.Chango.HighACC = set_combine(sets.TP.Chango.MidACC,{
		ammo="Aurgelmir Orb +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',},hp=15,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Schere Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Hetairoi Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
	sets.TP.Chango.MaxACC = set_combine(sets.TP.Chango.HighACC,{})
	
	-- Chango MS UP TP Sets --	
	sets.TP.Chango.MS = set_combine(sets.TP.Chango,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
		
	sets.TP.Chango.MidACC.MS = set_combine(sets.TP.Chango,{})
	sets.TP.Chango.HighACC.MS = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.MaxACC.MS = set_combine(sets.TP.Chango.HighACC,{})

	-- Chango BR UP TP Sets --	
	sets.TP.Chango.BR = set_combine(sets.TP.Chango,{
		ammo="Aurgelmir Orb +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',},hp=15,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
		
	sets.TP.Chango.MidACC.BR = set_combine(sets.TP.Chango.BR,{})
	sets.TP.Chango.HighACC.BR = set_combine(sets.TP.Chango.MidACC.BR,{})
	sets.TP.Chango.MaxACC.BR = set_combine(sets.TP.Chango.HighACC.BR,{})	
	
	-- Chango MSBR UP TP Sets --	
	sets.TP.Chango.MSBR = set_combine(sets.TP.Chango,{
		ammo="Yetshila +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
		
	sets.TP.Chango.MidACC.MSBR = set_combine(sets.TP.Chango,{})
	sets.TP.Chango.HighACC.MSBR = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.MaxACC.MSBR = set_combine(sets.TP.Chango.HighACC,{})	

	-- Chango(SAM Roll) TP Sets --
	sets.TP.Chango.STP = set_combine(sets.TP.Chango,{})
	
	sets.TP.Chango.MidACC.STP = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.STP = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.STP = set_combine(sets.TP.Chango.MaxACC,{})
	
	-- Chango(SAM Roll w/ MS Up) TP Sets --
	sets.TP.Chango.STP.MS = set_combine(sets.TP.Chango,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Chango.MidACC.STP.MS = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.STP.MS = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.STP.MS = set_combine(sets.TP.Chango.MaxACC,{})	
	
	-- Chango(SAM Roll w/ BR Up) TP Sets --
	sets.TP.Chango.STP.BR = set_combine(sets.TP.Chango,{
		ammo="Aurgelmir Orb +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',},hp=15,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Chango.MidACC.STP.BR = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.STP.BR = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.STP.BR = set_combine(sets.TP.Chango.MaxACC,{})	
	
	-- Chango(SAM Roll w/ MSBR Up) TP Sets --
	sets.TP.Chango.STP.MSBR = set_combine(sets.TP.Chango,{
		ammo="Yetshila +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Chango.MidACC.STP.MSBR = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.STP.MSBR = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.STP.MSBR = set_combine(sets.TP.Chango.MaxACC,{})	
	
	-- Chango(Fighters Roll) TP Sets --
	sets.TP.Chango.Fighters = set_combine(sets.TP.Chango,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Pumm. Calligae +3",hp=55,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
	
	sets.TP.Chango.MidACC.Fighters = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.Fighters = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.Fighters = set_combine(sets.TP.Chango.MaxACC,{})
	
	-- Chango(Fighters Roll w/ MS Up) TP Sets --
	sets.TP.Chango.Fighters.MS = set_combine(sets.TP.Chango,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Agoge Lorica +3", augments={'Enhances "Aggressive Aim" effect',},hp=81,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
	
	sets.TP.Chango.MidACC.Fighters.MS = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.Fighters.MS = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.Fighters.MS = set_combine(sets.TP.Chango.MaxACC,{})	
	
	-- Chango(Fighters & SAM Roll) TP Sets --
	sets.TP.Chango.STP.Fighters = set_combine(sets.TP.Chango,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Pumm. Calligae +3",hp=55,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Chango.MidACC.STP.Fighters = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.STP.Fighters = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.STP.Fighters = set_combine(sets.TP.Chango.MaxACC,{})
	
	-- Chango(Fighters & SAM Roll w/ MS Up) TP Sets --
	sets.TP.Chango.STP.Fighters.MS = set_combine(sets.TP.Chango,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Agoge Lorica +3", augments={'Enhances "Aggressive Aim" effect',},hp=81,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Chango.MidACC.STP.Fighters.MS = set_combine(sets.TP.Chango.MidACC,{})
	sets.TP.Chango.HighACC.STP.Fighters.MS = set_combine(sets.TP.Chango.HighACC,{})
	sets.TP.Chango.MaxACC.STP.Fighters.MS = set_combine(sets.TP.Chango.MaxACC,{})	
				

--||||||||||||||||||||||||||||||||||||--
--********** FENCER TP SETS **********--
--||||||||||||||||||||||||||||||||||||--	

	sets.TP.Fencer = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Hjarrandi Helm",
		body="Hjarrandi Breast.",
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',}},
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+12','Mag. Acc.+12','Crit.hit rate+4',}},
		left_ring="Niqmaddu Ring",
		right_ring="Lehko's Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
			
	sets.TP.Fencer.MidACC = set_combine(sets.TP.Fencer,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Hjarrandi Helm",hp=114,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring="Lehko's Ring",
		back={ name="Cichol's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Dbl.Atk."+10','DEF+50',},hp=80,},
		})

	sets.TP.Fencer.HighACC = set_combine(sets.TP.Fencer.MidACC,{
		ammo="Aurgelmir Orb +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',},hp=15,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Schere Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Hetairoi Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
	-- Actual Crit set --	
	sets.TP.Fencer.MaxACC = set_combine(sets.TP.Fencer.HighACC,{
		ammo="Yetshila +1",
		head={ name="Blistering Sallet +1", augments={'Path: A',}},
		body={ name="Hjarrandi Breast.",hp=228,},
		hands="Flam. Manopolas +2",
		legs={ name="Boii Cuisses +3",hp=80,},
		feet="Thereoid Greaves",
		neck="Nefarious Collar",
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Lehko's Ring",
		right_ring="Hetairoi Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
	})

	-- Fencer(SAM Roll) TP Sets --
	sets.TP.Fencer.STP = set_combine(sets.TP.Fencer,{})
	
	sets.TP.Fencer.MidACC.STP = set_combine(sets.TP.Fencer.MidACC,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Hjarrandi Helm",hp=114,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring="Lehko's Ring",
		back={ name="Cichol's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Dbl.Atk."+10','DEF+50',},hp=80,},
		})
	sets.TP.Fencer.HighACC.STP = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.STP = set_combine(sets.TP.Fencer.MaxACC,{})
	
	-- Fencer MS UP TP Sets --	
	sets.TP.Fencer.MS = set_combine(sets.TP.Fencer,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
		
	sets.TP.Fencer.MidACC.MS = set_combine(sets.TP.Fencer,{})
	sets.TP.Fencer.HighACC.MS = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.MaxACC.MS = set_combine(sets.TP.Fencer.HighACC,{})

	-- Fencer BR UP TP Sets --	
	sets.TP.Fencer.BR = set_combine(sets.TP.Fencer,{
		ammo="Aurgelmir Orb +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',},hp=15,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
		
	sets.TP.Fencer.MidACC.BR = set_combine(sets.TP.Fencer.BR,{})
	sets.TP.Fencer.HighACC.BR = set_combine(sets.TP.Fencer.MidACC.BR,{})
	sets.TP.Fencer.MaxACC.BR = set_combine(sets.TP.Fencer.HighACC.BR,{})	
	
	-- Fencer MSBR UP TP Sets --	
	sets.TP.Fencer.MSBR = set_combine(sets.TP.Fencer,{
		ammo="Yetshila +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
		
	sets.TP.Fencer.MidACC.MSBR = set_combine(sets.TP.Fencer,{})
	sets.TP.Fencer.HighACC.MSBR = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.MaxACC.MSBR = set_combine(sets.TP.Fencer.HighACC,{})	

	-- Fencer(SAM Roll) TP Sets --
	sets.TP.Fencer.STP = set_combine(sets.TP.Fencer,{})
	
	sets.TP.Fencer.MidACC.STP = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.STP = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.STP = set_combine(sets.TP.Fencer.MaxACC,{})
	
	-- Fencer(SAM Roll w/ MS Up) TP Sets --
	sets.TP.Fencer.STP.MS = set_combine(sets.TP.Fencer,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Fencer.MidACC.STP.MS = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.STP.MS = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.STP.MS = set_combine(sets.TP.Fencer.MaxACC,{})	
	
	-- Fencer(SAM Roll w/ BR Up) TP Sets --
	sets.TP.Fencer.STP.BR = set_combine(sets.TP.Fencer,{
		ammo="Aurgelmir Orb +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Tatena. Sune. +1", augments={'Path: A',},hp=15,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Fencer.MidACC.STP.BR = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.STP.BR = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.STP.BR = set_combine(sets.TP.Fencer.MaxACC,{})	
	
	-- Fencer(SAM Roll w/ MSBR Up) TP Sets --
	sets.TP.Fencer.STP.MSBR = set_combine(sets.TP.Fencer,{
		ammo="Yetshila +1",
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Tatena. Gote +1", augments={'Path: A',},hp=27,},
		legs={ name="Tatena. Haidate +1", augments={'Path: A',},hp=50,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Crep. Earring",
		right_ear="Telos Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Fencer.MidACC.STP.MSBR = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.STP.MSBR = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.STP.MSBR = set_combine(sets.TP.Fencer.MaxACC,{})	
	
	-- Fencer(Fighters Roll) TP Sets --
	sets.TP.Fencer.Fighters = set_combine(sets.TP.Fencer,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Pumm. Calligae +3",hp=55,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
	
	sets.TP.Fencer.MidACC.Fighters = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.Fighters = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.Fighters = set_combine(sets.TP.Fencer.MaxACC,{})
	
	-- Fencer(Fighters Roll w/ MS Up) TP Sets --
	sets.TP.Fencer.Fighters.MS = set_combine(sets.TP.Fencer,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Agoge Lorica +3", augments={'Enhances "Aggressive Aim" effect',},hp=81,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
	
	sets.TP.Fencer.MidACC.Fighters.MS = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.Fighters.MS = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.Fighters.MS = set_combine(sets.TP.Fencer.MaxACC,{})	
	
	-- Fencer(Fighters & SAM Roll) TP Sets --
	sets.TP.Fencer.STP.Fighters = set_combine(sets.TP.Fencer,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Flam. Zucchetto +2",hp=80,},
		body={ name="Tatena. Harama. +1", augments={'Path: A',},hp=66,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Pumm. Calligae +3",hp=55,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		     right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Fencer.MidACC.STP.Fighters = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.STP.Fighters = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.STP.Fighters = set_combine(sets.TP.Fencer.MaxACC,{})
	
	-- Fencer(Fighters & SAM Roll w/ MS Up) TP Sets --
	sets.TP.Fencer.STP.Fighters.MS = set_combine(sets.TP.Fencer,{
		ammo="Yetshila +1",
		head={ name="Sakpata's Helm", augments={'Path: A',},hp=91,},
		body={ name="Agoge Lorica +3", augments={'Enhances "Aggressive Aim" effect',},hp=81,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Agoge Cuisses +3", augments={'Enhances "Warrior\'s Charge" effect',},hp=70,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
	
	sets.TP.Fencer.MidACC.STP.Fighters.MS = set_combine(sets.TP.Fencer.MidACC,{})
	sets.TP.Fencer.HighACC.STP.Fighters.MS = set_combine(sets.TP.Fencer.HighACC,{})
	sets.TP.Fencer.MaxACC.STP.Fighters.MS = set_combine(sets.TP.Fencer.MaxACC,{})

--||||||||||||||||||||||||||||||||||||--
--********* RAGNAROK TP SETS *********--
--||||||||||||||||||||||||||||||||||||--

	sets.TP.Ragnarok = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Hjarrandi Helm",hp=114,},
		body={ name="Boii Lorica +3",hp=96,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Pumm. Calligae +3",hp=55,},
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Lehko's Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		}
	
	sets.TP.Ragnarok.MidACC = set_combine(sets.TP.Ragnarok,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Hjarrandi Helm",hp=114,},
		body={ name="Boii Lorica +3",hp=96,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Pumm. Cuisses +3",hp=85,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck="Bathy Choker +1",
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
		})
	sets.TP.Ragnarok.HighACC = set_combine(sets.TP.Ragnarok.MidACC,{})
	sets.TP.Ragnarok.MaxACC = set_combine(sets.TP.Ragnarok.HighACC,{})

	-- Ragnarok(SAM Roll) TP Sets --
	sets.TP.Ragnarok.STP = set_combine(sets.TP.Ragnarok,{})
	
	sets.TP.Ragnarok.MidACC.STP = set_combine(sets.TP.Ragnarok.MidACC,{})
	sets.TP.Ragnarok.HighACC.STP = set_combine(sets.TP.Ragnarok.HighACC,{})
	sets.TP.Ragnarok.MaxACC.STP = set_combine(sets.TP.Ragnarok.MaxACC,{})
	
--||||||||||||||||||||||||||||||||||||--
--******** DUAL WIELD TP SETS ********--
--||||||||||||||||||||||||||||||||||||--	
	
	sets.TP.DualWield = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Hjarrandi Helm",
		body={ name="Sakpata's Plate", augments={'Path: A',}},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',}},
		legs="Pumm. Cuisses +3",
		feet="Pumm. Calligae +3",
		neck={ name="Vim Torque +1", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Moonlight Ring",
		right_ring="Lehko's Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
			}
			
	sets.TP.DualWield.MidACC = set_combine(sets.TP.DualWield,{})
	sets.TP.DualWield.HighACC = set_combine(sets.TP.DualWield.MidACC,{})
	sets.TP.DualWield.MaxACC = set_combine(sets.TP.DualWield.HighACC,{})

	-- DualWield(SAM Roll) TP Sets --
	sets.TP.DualWield.STP = set_combine(sets.TP.DualWield,{})
	
	sets.TP.DualWield.MidACC.STP = set_combine(sets.TP.DualWield.MidACC,{})
	sets.TP.DualWield.HighACC.STP = set_combine(sets.TP.DualWield.HighACC,{})
	sets.TP.DualWield.MaxACC.STP = set_combine(sets.TP.DualWield.MaxACC,{})

--||||||||||||||||||||||||||||||||||||||||--
--********** ALTERNATE TP  SETS **********--
--||||||||||||||||||||||||||||||||||||||||--	

	-- PDT/MDT Sets --
	sets.PDT = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={ name="Hjarrandi Helm",hp=114,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={name="Sakpata's Cuisses",hp=114,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring="Lehko's Ring",
		back={ name="Cichol's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','"Dbl.Atk."+10','DEF+50',},hp=80,},
		}

	sets.MDT = set_combine(sets.PDT,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={name="Sakpata's Helm",hp=91,},
		body={ name="Sacro Breastplate",hp=182,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={name="Sakpata's Cuisses",hp=114,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist="Ioskeha Belt +1",
		left_ear="Schere Earring",
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
			
	sets.Cursna = {
		neck="Nicander's Necklace",
		waist="Gishdubar Sash",
		left_ring="Eshmun's Ring",
		right_ring="Eshmun's Ring",
			}			

	-- Hybrid Sets --
	sets.TP.Hybrid = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={name="Sakpata's Helm",hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={name="Sakpata's Cuisses",hp=114,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring="Lehko's Ring",
		back={ name="Cichol's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
				
	sets.TP.Hybrid.MidACC = set_combine(sets.TP.Hybrid,{
			right_ring="Shadow Ring",})
	sets.TP.Hybrid.HighACC = set_combine(sets.TP.Hybrid.MidACC,{})
	sets.TP.Hybrid.MaxACC = set_combine(sets.TP.Hybrid.HighACC,{})
	
	-- Hybrid w/ MS up Sets --
	sets.TP.Hybrid.MS = set_combine(sets.TP.Hybrid,{})
				
	sets.TP.Hybrid.MidACC.MS = set_combine(sets.TP.Hybrid.MS,{})
	sets.TP.Hybrid.HighACC.MS = set_combine(sets.TP.Hybrid.MidACC.MS,{})
	sets.TP.Hybrid.MaxACC.MS = set_combine(sets.TP.Hybrid.HighACC.MS,{})	
	sets.TP.Hybrid.MaxACC.MS = set_combine(sets.TP.Hybrid.HighACC.MS,{})	
	
	-- Hybrid w/ BR up Sets --
	sets.TP.Hybrid.BR = set_combine(sets.TP.Hybrid,{})
				
	sets.TP.Hybrid.MidACC.BR = set_combine(sets.TP.Hybrid.BR,{})
	sets.TP.Hybrid.HighACC.BR = set_combine(sets.TP.Hybrid.MidACC.BR,{})
	sets.TP.Hybrid.MaxACC.BR = set_combine(sets.TP.Hybrid.HighACC.BR,{})	
	sets.TP.Hybrid.MaxACC.BR = set_combine(sets.TP.Hybrid.HighACC.BR,{})

	-- Hybrid w/ MSBR up Sets --
	sets.TP.Hybrid.MSBR = set_combine(sets.TP.Hybrid,{})
				
	sets.TP.Hybrid.MidACC.MSBR = set_combine(sets.TP.Hybrid.MSBR,{})
	sets.TP.Hybrid.HighACC.MSBR = set_combine(sets.TP.Hybrid.MidACC.MSBR,{})
	sets.TP.Hybrid.MaxACC.MSBR = set_combine(sets.TP.Hybrid.HighACC.MSBR,{})	
	sets.TP.Hybrid.MaxACC.MSBR = set_combine(sets.TP.Hybrid.HighACC.MSBR,{})	

	sets.Kiting = set_combine(sets.PDT,{feet="Hermes' Sandals"}) -- Keep?

--||||||||||||||||||||||||||||||||||||||--
--********** WEAPONSKILL SETS **********--
--||||||||||||||||||||||||||||||||||||||--	

	-- WS Base Set --
	sets.WS = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',},hp=58,},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Nyame Gauntlets", augments={'Path: B',},hp=91,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}

--|||||||||||||||||||||||||||||||||||--
--********** UPHEAVAL SETS **********--
--|||||||||||||||||||||||||||||||||||--

	-- Upheaval Sets --
	sets.WS.Upheaval = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Niqmaddu Ring",
		right_ring="Sroda Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
			}
			
	sets.WS.Upheaval.MidACC = set_combine(sets.WS.Upheaval,{})
	sets.WS.Upheaval.HighACC = set_combine(sets.WS.Upheaval.MidACC,{})
	sets.WS.Upheaval.MaxACC = set_combine(sets.WS.Upheaval.HighACC,{})

	-- Upheaval W/ MS Up Sets --	
	sets.WS.Upheaval.MS = set_combine(sets.WS.Upheaval,{
		ammo="Yetshila +1",
		feet={ name="Boii Calligae +2",hp=35,},
		})
			
	sets.WS.Upheaval.MidACC.MS = set_combine(sets.WS.Upheaval.MS,{})
	sets.WS.Upheaval.HighACC.MS = set_combine(sets.WS.Upheaval.MidACC.MS,{})
	sets.WS.Upheaval.MaxACC.MS = set_combine(sets.WS.Upheaval.HighACC.MS,{})	

	-- Upheaval(Attack) Set --
	sets.WS.Upheaval.ATT = set_combine(sets.WS.Upheaval,{
		ammo="Crepuscular Pebble",
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Boii Cuisses +3",hp=80,},
		left_ring={ name="Gelatinous Ring +1", augments={'Path: A',},hp=135,},
		})

	-- Upheaval(Attack w/ MS up) Set --	
	sets.WS.Upheaval.ATT.MS = set_combine(sets.WS.Upheaval.ATT,{
		ammo="Yetshila +1",
		feet={ name="Boii Calligae +2",hp=35,},
		})	

--|||||||||||||||||||||||||||||||||--
--********** UKKO'S SETS **********--
--|||||||||||||||||||||||||||||||||--

	-- Ukko's Fury Sets --
	sets.WS["Ukko's Fury"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',},hp=58,},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Boii Mufflers +3",hp=57,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
			
	sets.WS["Ukko's Fury"].MidACC = set_combine(sets.WS["Ukko's Fury"],{})
	sets.WS["Ukko's Fury"].HighACC = set_combine(sets.WS["Ukko's Fury"].MidACC,{})
	sets.WS["Ukko's Fury"].MaxACC = set_combine(sets.WS["Ukko's Fury"].HighACC,{})

	-- Ukko's Fury(Attack) Set --
	sets.WS["Ukko's Fury"].ATT = set_combine(sets.WS["Ukko's Fury"],{})

--|||||||||||||||||||||||||||||||||||||||||--
--********** KING'S JUSTICE SETS **********--
--|||||||||||||||||||||||||||||||||||||||||--

	-- King's Justice Sets --
	sets.WS["King's Justice"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',},hp=58,},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Boii Mufflers +3",hp=57,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
			
	sets.WS["King's Justice"].MidACC  = set_combine(sets.WS["King's Justice"],{})
	sets.WS["King's Justice"].HighACC = set_combine(sets.WS["King's Justice"].MidACC,{})
	sets.WS["King's Justice"].MaxACC = set_combine(sets.WS["King's Justice"].HighACC,{})

--||||||||||||||||||||||||||||||||||||||--
--********** FELL CLEAVE SETS **********--
--||||||||||||||||||||||||||||||||||||||--

	-- Fell Cleave Set --
	sets.WS["Fell Cleave"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',},hp=58,},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Boii Mufflers +3",hp=57,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
			
	-- Savage Blade Set --
	sets.WS["Savage Blade"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Niqmaddu Ring",
		right_ring="Sroda Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
			}
	
	sets.WS["Savage Blade"].MidACC = set_combine(sets.WS["Savage Blade"],{
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Boii Cuisses +2",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
		})
	sets.WS["Savage Blade"].HighACC = set_combine(sets.WS["Savage Blade"].MidACC,{})
	sets.WS["Savage Blade"].MaxACC = set_combine(sets.WS["Savage Blade"].HighACC,{})
	
		-- Savage Blade W/ MS Up Sets --	
	sets.WS["Savage Blade"].MS = set_combine(sets.WS["Savage Blade"],{
		ammo="Yetshila +1",
		feet={ name="Boii Calligae +2",hp=35,},
		})
			
	sets.WS["Savage Blade"].MidACC.MS = set_combine(sets.WS["Savage Blade"].MS,{})
	sets.WS["Savage Blade"].HighACC.MS = set_combine(sets.WS["Savage Blade"].MidACC.MS,{})
	sets.WS["Savage Blade"].MaxACC.MS = set_combine(sets.WS["Savage Blade"].HighACC.MS,{})
	
	sets.WS["Savage Blade"].ATT = set_combine(sets.WS["Savage Blade"],{})

			
	-- Judgment Set --
	sets.WS["Judgment"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
			}
	
	sets.WS["Judgment"].MidACC = set_combine(sets.WS["Savage Blade"],{
		ammo="Knobkierrie",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Nyame Gauntlets", augments={'Path: B',},hp=91,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Niqmaddu Ring",
		right_ring={ name="Moonlight Ring",hp=110,},
		back={ name="Cichol's Mantle", augments={'HP+60','Accuracy+20 Attack+20','HP+20','Weapon skill damage +10%','DEF+50',}},
		})
	
	sets.WS["Judgment"].ATT = set_combine(sets.WS["Judgment"],{})
	
	-- Black Halo Set --
	sets.WS["Black Halo"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',},hp=58,},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Boii Mufflers +3",hp=57,},
		legs={ name="Boii Cuisses +3",hp=80,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
	
	sets.WS["Black Halo"].ATT = set_combine(sets.WS["Black Halo"],{})
	
	-- Impulse Drive Set --
	sets.WS["Impulse Drive"] = {
		ammo="Yetshila +1",
		head={ name="Blistering Sallet +1", augments={'Path: A',},hp=38,},
		body={ name="Hjarrandi Breast.",hp=228,},
		hands={ name="Boii Mufflers +3",hp=57,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Boii Calligae +2",hp=35,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Begrudging Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
	
	sets.WS["Impulse Drive"].ATT = set_combine(sets.WS["Impulse Drive"],{
		ammo="Crepuscular Pebble",
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={ name="Boii Cuisses +3",hp=80,},
		feet={ name="Boii Calligae +2",hp=35,},
			})
		
			
	-- Scourge Set --
	sets.WS["Scourge"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',},hp=58,},
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Nyame Gauntlets", augments={'Path: B',},hp=91,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Niqmaddu Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}

	-- Decimation Set --
	sets.WS["Decimation"] = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={name="Sakpata's Helm",hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={name="Sakpata's Cuisses",hp=114,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck="Fotia Torque",
		waist="Fotia Belt",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear={ name="Boii Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+12','Mag. Acc.+12','Crit.hit rate+4',}},
		left_ring="Sroda Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
			
	-- Resolution Set --
	sets.WS["Resolution"] = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={name="Sakpata's Helm",hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={name="Sakpata's Cuisses",hp=114,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		right_ring="Sroda Ring",
		left_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
			
	-- Raging Fist Set --
	sets.WS["Raging Fists"] = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head={name="Sakpata's Helm",hp=91,},
		body={ name="Sakpata's Plate", augments={'Path: A',},hp=136,},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',},hp=91,},
		legs={name="Sakpata's Cuisses",hp=114,},
		feet={ name="Sakpata's Leggings", augments={'Path: A',},hp=68,},
		neck={ name="War. Beads +1", augments={'Path: A',},hp=75,},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		    right_ear={ name="Boii Earring +2", augments={'System: 1 ID: 1676 Val: 0','Accuracy+19','Mag. Acc.+19','Crit.hit rate+7','STR+13 VIT+13',}},
		left_ring="Sroda Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
	
	sets.WS["Raging Fists"].ATT = set_combine(sets.WS["Raging Fists"],{})
	
	-- Sanguine Blade Set --
	sets.WS["Sanguine Blade"] = {
		ammo={ name="Seeth. Bomblet +1", augments={'Path: A',}},
		head="Pixie Hairpin +1",
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Nyame Gauntlets", augments={'Path: B',},hp=91,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck="Sibyl Scarf",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Shiva Ring +1",
		right_ring="Archon Ring",
		back={ name="Cichol's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
	}
	
	-- Cataclysm Set --
	sets.WS["Cataclysm"] = {
		ammo={ name="Seeth. Bomblet +1", augments={'Path: A',}},
		head="Pixie Hairpin +1",
		body={ name="Nyame Mail", augments={'Path: B',},hp=136,},
		hands={ name="Nyame Gauntlets", augments={'Path: B',},hp=91,},
		legs={ name="Nyame Flanchard", augments={'Path: B',},hp=114,},
		feet={ name="Nyame Sollerets", augments={'Path: B',},hp=68,},
		neck="Sibyl Scarf",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Shiva Ring +1",
		right_ring="Archon Ring",
		back={ name="Cichol's Mantle", augments={'VIT+20','Accuracy+20 Attack+20','VIT+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}	

	-- Cloudsplitter Set --
	sets.WS["Cloudsplitter"] = {
		ammo={ name="Seeth. Bomblet +1", augments={'Path: A',}},
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Sibyl Scarf",
		waist="Orpheus's Sash",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring="Beithir Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}		

	-- Calamity Set --
	sets.WS["Calamity"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands="Boii Mufflers +3",
		legs="Boii Cuisses +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Sroda Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}		

	-- Mistral Axe Set --
	sets.WS["Mistral Axe"] = {
		ammo="Knobkierrie",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands="Boii Mufflers +3",
		legs="Boii Cuisses +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="War. Beads +1", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Sroda Ring",
		right_ring="Regal Ring",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}					
			
		-- Leg Sweep Set --
	sets.WS["Leg Sweep"] = {
		ammo="Pemphredo Tathlum",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',}},
		body="Boii Lorica +3",
		hands="Boii Mufflers +3",
		legs="Boii Cuisses +3",
		feet="Boii Calligae +2",
		neck="Sanctity Necklace",
		waist="Eschan Stone",
		left_ear="Crep. Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		right_ring="Stikini Ring +1",
		back={ name="Cichol's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}	
		
			
	-- JA Sets --
	sets.JA = {}
	
	sets.JA.Berserk = {body="Pumm. Lorica +3",feet="Agoge Calligae +3"}
	
	sets.JA.Aggressor = {head={ name="Pummeler's Mask +3",hp=67,},body="Agoge Lorica +3"}
	
	sets.JA["Blood Rage"] = {body="Boii Lorica +3"}
	
	sets.JA.Warcry = {
		ammo="Sapience Orb",
		head={ name="Agoge Mask +3", augments={'Enhances "Savagery" effect',},hp=58,},
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=171,},
		hands={ name="Pumm. Mufflers +3",hp=65,},
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=162,},
		feet={ name="Eschite Greaves", augments={'HP+75','Enmity+6','Phys. dmg. taken -3',},hp=93,},
		neck="Moonlight Necklace",
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear="Trux Earring",
		right_ear={ name="Cryptic Earring",hp=45,},
		left_ring={ name="Apeile Ring +1", augments={'Path: A',}},
		right_ring="Apeile Ring",
		back={ name="Moonlight Cape",hp=275,},
			}
		
	sets.JA.Provoke = {
		ammo="Sapience Orb",
		head={ name="Pummeler's Mask +3",hp=67,},
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=171,},
		hands={ name="Pumm. Mufflers +3",hp=65,},
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=162,},
		feet={ name="Eschite Greaves", augments={'HP+75','Enmity+6','Phys. dmg. taken -3',},hp=93,},
		neck="Moonlight Necklace",
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear="Trux Earring",
		right_ear={ name="Cryptic Earring",hp=45,},
		left_ring={ name="Apeile Ring +1", augments={'Path: A',}},
		right_ring="Apeile Ring",
		back={ name="Moonlight Cape",hp=275,},
			}
			
	sets.JA.Tomahawk = {ammo="Thr. Tomahawk",feet="Agoge Calligae +3"}
	
	sets.JA["Mighty Strikes"] = {hands="Agoge Mufflers +3"}
	
	sets.JA.Defender = {
		ammo="Sapience Orb",
		head={ name="Pummeler's Mask +3",hp=67,},
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=171,},
		hands={ name="Agoge Mufflers +3", augments={'Enhances "Mighty Strikes" effect',},hp=70,},
		legs={ name="Souv. Diechlings +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=162,},
		feet={ name="Eschite Greaves", augments={'HP+75','Enmity+6','Phys. dmg. taken -3',},hp=93,},
		neck="Moonlight Necklace",
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear="Trux Earring",
		right_ear={ name="Cryptic Earring",hp=45,},
		left_ring={ name="Apeile Ring +1", augments={'Path: A',}},
		right_ring="Apeile Ring",
		back={ name="Moonlight Cape",hp=275,},
		}

	-- Waltz Set --
	sets.Waltz = {}

	sets.Precast = {}
	
	-- Fastcast Set --
	sets.Precast.FastCast = {
		ammo="Sapience Orb",
		head={name="Sakpata's Helm",hp=91,},
		body={ name="Sacro Breastplate",hp=182,},
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',},hp=25,},
		legs={ name="Eschite Cuisses", augments={'"Mag.Atk.Bns."+25','"Conserve MP"+6','"Fast Cast"+5',},hp=52,},
		feet={ name="Odyssean Greaves", augments={'Mag. Acc.+22','"Fast Cast"+5','INT+7','"Mag.Atk.Bns."+8',}},
		neck="Voltsurge Torque",
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear={ name="Odnowa Earring +1", augments={'Path: A',},hp=110,},
		right_ear="Loquac. Earring",
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',},hp=135},
		back={ name="Cichol's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','"Fast Cast"+10',},hp=80,},
			}

	sets.Midcast = {
		ammo="Staunch Tathlum +1",
		head={ name="Souv. Schaller +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=280,},
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=171,},
		hands={ name="Pumm. Mufflers +3",hp=65,},
		legs={ name="Founder's Hose", augments={'MND+7','Attack+12',},hp=54,},
		feet={ name="Odyssean Greaves", augments={'Mag. Acc.+22','"Fast Cast"+5','INT+7','"Mag.Atk.Bns."+8',}},
		neck="Moonlight Necklace",
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear="Cryptic Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',},hp=110,},
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring={ name="Moonlight Ring",hp=110,},
		back={ name="Moonlight Cape",hp=275,},
		}
	
	-- Magic Haste Set --
	sets.Midcast.Haste = set_combine(sets.PDT,{
		ammo="Staunch Tathlum +1",
		head={ name="Souv. Schaller +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=280,},
		body={ name="Souv. Cuirass +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',},hp=171,},
		hands={ name="Pumm. Mufflers +3",hp=65,},
		legs={ name="Founder's Hose", augments={'MND+7','Attack+12',},hp=54,},
		feet={ name="Odyssean Greaves", augments={'Mag. Acc.+22','"Fast Cast"+5','INT+7','"Mag.Atk.Bns."+8',}},
		neck="Moonlight Necklace",
		waist={ name="Plat. Mog. Belt",hp=300,},
		left_ear={ name="Cryptic Earring",hp=45,},
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',},hp=110,},
		left_ring={ name="Moonlight Ring",hp=110,},
		right_ring={ name="Moonlight Ring",hp=110,},
		back={ name="Moonlight Cape",hp=275,},
			})
			
	-- Phalanx --
	sets.Phalanx = {
		ammo="Eluder's Sachet",
		head={ name="Odyssean Helm", augments={'"Dbl.Atk."+3','Accuracy+26','Phalanx +5','Mag. Acc.+6 "Mag.Atk.Bns."+6',}},
		body={ name="Odyss. Chestplate", augments={'INT+9','Pet: VIT+4','Phalanx +5','Accuracy+14 Attack+14',}},
		hands={ name="Souv. Handsch. +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}},
		legs={ name="Sakpata's Cuisses", augments={'Path: A',}},
		feet={ name="Souveran Schuhs +1", augments={'HP+105','Enmity+9','Potency of "Cure" effect received +15%',}},
		neck={ name="Unmoving Collar +1", augments={'Path: A',}},
		waist="Plat. Mog. Belt",
		left_ear="Tuisto Earring",
		right_ear={ name="Odnowa Earring +1", augments={'Path: A',}},
		left_ring="Moonlight Ring",
		right_ring="Moonlight Ring",
		back="Moonlight Cape",
		}
	
end

function pretarget(spell,action)
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
	elseif spell.english == "Berserk" and buffactive.Berserk then -- Change Berserk To Aggressor If Berserk Is On --
		cancel_spell()
		send_command('Aggressor')
	elseif spell.english == "Seigan" and buffactive.Seigan then -- Change Seigan To Third Eye If Seigan Is On --
		cancel_spell()
		send_command('ThirdEye')
	elseif spell.english == "Meditate" and player.tp > 2900 then -- Cancel Meditate If TP Is Above 2900 --
		cancel_spell()
		add_to_chat(123, spell.name .. ' Canceled: ['..player.tp..' TP]')
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' then
		if spell.english ~= 'Bora Axe' and spell.name ~= 'Mistral Axe' and spell.target.distance > target_distance then -- Cancel WS If You Are Out Of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Out of Range]')
			return
		end
	end
end

function precast(spell,action)
	if spell.type == "WeaponSkill" then
		if player.status ~= 'Engaged' then 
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
			if buffactive["Might Strikes"] and equipSet.MS then 
				equipSet = equipSet.MS
			end				
			if (spell.english == "Ukko's Fury" or spell.english == "King's Justice") and (player.tp > 2990 or buffactive.Sekkanoki) then
				if world.time <= (7*60) or world.time >= (17*60) then -- 3000 TP or Sekkanoki: Equip Lugra Earring +1 From Dusk To Dawn --
					equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"})
				else
					equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"}) -- 3000 TP or Sekkanoki: Equip Kokou's Earring --
				end
			end
			if spell.english == "Upheaval" then 
				if player.tp > 2990 or buffactive.Sekkanoki then
					if world.time <= (7*60) or world.time >= (17*60) then -- 3000 TP or Sekkanoki: Equip Lugra Earring +1 From Dusk To Dawn --
						equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"})
					else
						equipSet = set_combine(equipSet,{ear1="Lugra Earring +1"}) -- 3000 TP or Sekkanoki: Equip Terra's Earring --
					end
				end
			end
			if Elemental_WS_List:contains(spell.english) then
                if world.day_element == spell.element or world.weather_element == spell.element then
--                if world.weather_element == spell.element then                
                    equipSet = set_combine(equipSet,sets.Obi[spell.element])
                end
            end   
			equip(equipSet)
		end
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
			equip(sets.JA[spell.english])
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
	if spell.action_type == 'Magic' then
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
	set_priorities(gearswap.equip_list,gearswap.equip_list_history,'hp')	
end

function aftercast(spell,action)
	if not spell.interrupted then
		if spell.type == "WeaponSkill" then
			send_command('wait 0.2;gs c TP')
		elseif spell.english == "Blood Rage" then 
			timer_blood_rage()
			send_command('wait 50;input /echo '..spell.name..': [WEARING OFF IN 10 SEC.];wait 10;input /echo '..spell.name..': [OFF]')
		elseif spell.english == "Tomahawk" then 
			timer_tomahawk()
			send_command('wait 80;input /echo '..spell.name..': [WEARING OFF IN 10 SEC.];wait 10;timers delete "Tomahawk";input /echo '..spell.name..': [OFF]')
		end
	end
	status_change(player.status)
end

function status_change(new,old)
	check_equip_lock()
	if Armor == 'PDT' then
		equip(sets.PDT)
	elseif Armor == 'MDT' then
		equip(sets.MDT)
	elseif Armor == 'Kiting' then
		equip(sets.Kiting)
	elseif new == 'Engaged' then
		equipSet = sets.TP
		if Armor == 'Hybrid' and equipSet["Hybrid"] then
			equipSet = equipSet["Hybrid"]
		end
		if equipSet[WeaponArray[WeaponIndex]] then
			equipSet = equipSet[WeaponArray[WeaponIndex]]
		end
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if buffactive["Samurai Roll"] and equipSet["STP"] and Samurai_Roll == 'ON' then
			equipSet = equipSet["STP"]
		end		
		if buffactive["Fighter's Roll"] and equipSet["Fighters"] and Fighers_Roll == 'ON' and not buffactive["Brazen Rush"] then
			equipSet = equipSet["Fighters"]
		end			
		if buffactive.Aftermath and equipSet["AM"] then
			equipSet = equipSet["AM"]
		end
		if buffactive["Mighty Strikes"] and not buffactive["Brazen Rush"] and equipSet.MS then
			equipSet = equipSet.MS
		end
		if buffactive["Brazen Rush"] and not buffactive["Mighty Strikes"] and equipSet.BR then
			equipSet = equipSet.BR
		end		
		if buffactive["Brazen Rush"] and buffactive["Mighty Strikes"] and equipSet.MSBR  then
			equipSet = equipSet.MSBR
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
        if world.area:endswith('Adoulin') then
            equipSet = set_combine(equipSet,{body="Councilor's Garb"})
        end
        if IdleArray[IdleIndex] == "HP" then
            if not buffactive["Phalanx"] then
                equipSet = set_combine(equipSet,sets.Phalanx)
            end
        end
        equip(equipSet)
    end
	if buffactive["Doom"] then 
		equip(sets.Cursna)
	end		
	if Twilight == 'Twilight' then
		equip(sets.Twilight)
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
	elseif buff == "blood rage" and not gain then
		send_command('timers delete "Blood Rage"')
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
	if buff == "sleep" and gain and player.hp > 200 and player.status == "Engaged" then
		equip({neck="Vim Torque +1"})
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
	if command == 'acc' then -- Accuracy Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		add_to_chat(158,'Accuracy Level: ' .. AccArray[AccIndex])
		status_change(player.status)
	elseif command == 'weapon' then -- Main Weapon Toggle --
		WeaponIndex = (WeaponIndex % #WeaponArray) + 1
		add_to_chat(158,'Main Weapon: '..WeaponArray[WeaponIndex])
		status_change(player.status)
	elseif command == 'autoupdate' then -- Auto Update Gear Toggle --
		status_change(player.status)
		add_to_chat(158,'Auto Update Gear')
	elseif command == 'hybrid' then -- Hybrid Toggle --
		if Armor == 'Hybrid' then
			Armor = 'None'
			add_to_chat(123,'Hybrid Set: [Unlocked]')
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
	elseif command == 'kiting' then -- Kiting Toggle --
		if Armor == 'Kiting' then
			Armor = 'None'
			add_to_chat(123,'Kiting Set: [Unlocked]')
		else
			Armor = 'Kiting'
			add_to_chat(158,'Kiting Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'retaliation' then -- Retaliation Toggle --
		if Retaliation == 'ON' then
			Retaliation = 'OFF'
			add_to_chat(123,'Retaliation Set: [Unlocked]')
		else
			Retaliation = 'ON'
			add_to_chat(158,'Retaliation Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'noDT' then -- noDT Toggle --
		if noDT == 'ON' then
			noDT = 'OFF'
			add_to_chat(123,'noDT: [OFF]')
		else
			noDT = 'ON'
			add_to_chat(158,'noDT: [ON]')
		end
		status_change(player.status)
	elseif command == 'sam' then -- SAM Roll Toggle --
		if Samurai_Roll == 'ON' then
			Samurai_Roll = 'OFF'
			add_to_chat(123,'SAM Roll: [OFF]')
		else
			Samurai_Roll = 'ON'
			add_to_chat(158,'SAM Roll: [ON]')
		end
		status_change(player.status)
	elseif command == 'fighters' then -- Fighters Roll Toggle --
		if Fighters_Roll == 'ON' then
			Fighters_Roll = 'OFF'
			add_to_chat(123,'Fighters Roll: [OFF]')
		else
			Fighters_Roll = 'ON'
			add_to_chat(158,'Fighters Roll: [ON]')
		end
		status_change(player.status)		
	elseif command == 'att' then -- Attack Toggle --
		if Attack == 'ON' then
			Attack = 'OFF'
			add_to_chat(123,'Attack: [OFF]')
		else
			Attack = 'ON'
			add_to_chat(158,'Attack: [ON]')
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
	elseif command == 'C8' then -- Distance Toggle --
		if player.target.distance then
			target_distance = math.floor(player.target.distance*10)/10
			add_to_chat(158,'Distance: '..target_distance)
		else
			add_to_chat(123,'No Target Selected')
		end
	elseif command == 'idle' then -- Idle Toggle --
		IdleIndex = (IdleIndex % #IdleArray) + 1
		add_to_chat(158,'Idle Set: ' .. IdleArray[IdleIndex])
		status_change(player.status)
	elseif command == 'TP' then
		add_to_chat(158,'TP Return: ['..tostring(player.tp)..']')
	elseif command:match('^SC%d$') then
		send_command('//' .. sc_map[command])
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

-- Times already does this?

function timer_blood_rage()
	local duration = 60
	send_command('timers create "Blood Rage" '..tostring(duration)..' down')
end

function timer_tomahawk()
	local duration = 90
	send_command('timers create "Tomahawk" '..tostring(duration)..' down')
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
	if player.sub_job == 'SAM' then
		set_macro_page(1, 15)
	elseif player.sub_job == 'DNC' then
		set_macro_page(1, 15)
	elseif player.sub_job == 'NIN' then
		set_macro_page(1, 15)
	else
		set_macro_page(1, 15)
	end
end