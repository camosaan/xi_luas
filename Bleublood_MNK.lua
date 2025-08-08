function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For TP/WS/Hybrid. First Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below. --
	WeaponIndex = 1
	WeaponArray = {"Verethragna","Godhands","Malignance"} -- Default Main Weapon Is Verethragna. Don't Input Main In TP Sets. Can Delete Any Weapons That You Don't Own. --
	IdleIndex = 1
	IdleArray = {"Movement","Regen"} -- Default Idle Set Is Movement --
	Armor = 'None'
	HP = 'OFF'
	Auto_AM = 'Disabled'	
	Attack = 'OFF' -- Set Default WS Attack Set ON or OFF Here --
	Rancor = 'OFF' -- Set Default Rancor ON or OFF Here --
	WS_MagicACC = 'OFF' -- WS M.ACC toggle for array of WS to use magic acc variant --	
	Counter_Mode = 'OFF' -- Counter Mode toggle --
	CritWS = 'OFF' -- Toggle for Rogue's/Bloodrage Logic to be applied --
	target_distance = 8 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --
	send_command('wait 4;input /lockstyleset 2')
	send_command('wait 4;input /jobmasterdisp on')
	
	send_command('bind f10 gs c autoam') -- Auto-AM Toggle	
	
	-- Custom Windower4 init:
	send_command('wait 1; exec akkarinn_settings.txt')	
	send_command('wait 1; exec command_aliases.txt')	
	
	send_command('bind ^b input //sat youattack bleupup; wait 0.1; input //sat youattack pbrme' )		
	
		--Augment variables
		SegomoTP = { name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
		SegomoVSIMP = { name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
		SegomoVS = { name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
		SegomoWSD = { name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
		HercVS = { name="Herculean Boots", augments={'Accuracy+19 Attack+19','Crit. hit damage +3%','STR+4','Accuracy+8',}}
		AdhemarBTP = { name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}}
		AdhemarBVS = { name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}}
	
	Magic_ACC_WS = S{'Shijin Spiral'}		
	
	sc_map = {SC1="VictorySmite", SC2="Impetus", SC3="Berserk"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {}
	-- Idle/Town Sets --
	sets.Idle.Regen = {
		ammo="Staunch Tathlum +1",
		head={ name="Rao Kabuto +1", augments={'STR+12','DEX+12','Attack+20',}},
		body="Hiza. Haramaki +2",
		hands={ name="Rao Kote +1", augments={'Accuracy+12','Attack+12','Evasion+20',}},
		legs={ name="Rao Haidate +1", augments={'Accuracy+12','Attack+12','Evasion+20',}},
		feet="Hermes' Sandals +1",
		neck="Elite Royal Collar",
		waist="Moonbow Belt +1",
		left_ear="Infused Earring",
		right_ear="Dawn Earring",
		left_ring="Sheltered Ring",
		right_ring="Chirich Ring +1",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}	
			}		
	
	sets.Idle.Regen.Verethragna = set_combine(sets.Idle.Regen,{
			main="Verethragna"})
			
	sets.Idle.Regen.Godhands = set_combine(sets.Idle.Regen,{
			main="Godhands"})
		
	sets.Idle.Regen.Malignance = set_combine(sets.Idle.Regen,{
			main="Malignance Pole"})		
			
	sets.Idle.Movement = set_combine(sets.Idle.Regen,{
			feet="Hermes' Sandals +1"})
			
	sets.Idle.Movement.Verethragna = set_combine(sets.Idle.Movement,{
			main="Verethragna"})
			
	sets.Idle.Movement.Godhands = set_combine(sets.Idle.Movement,{
			main="Godhands"})
			
	sets.Idle.Movement.Malignance = set_combine(sets.Idle.Movement,{
			main="Malignance Pole"})			
		
	--Normal TP Sets --
	sets.TP = {    
		ammo="Coiste Bodhar",
		head=AdhemarBTP,
		body="Ken. Samue +1",
		hands="Adhemar Wrist. +1",
		legs="Hes. Hose +3",
		feet="Anch. Gaiters +3",
		neck="Mnk. Nodowa +2",
		waist="Moonbow Belt +1",
		left_ear="Sherida earring",
		right_ear="Telos Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back=SegomoTP}
	
	sets.TP.MidACC = set_combine(sets.TP,{})
	
	sets.TP.HighACC = set_combine(sets.TP.MidACC,{})

	-- Attack TP Set --
	sets.TP.ATT = set_combine(sets.TP,{})

	-- (Impetus Up) TP Sets --
	sets.TP.Impetus = set_combine(sets.TP,{
		body="Bhikku Cyclas +3",
		back=SegomoTPIMP
			})
			
	-- Godhands Hundred Fists TP Set --
	sets.TP.HF = {"Hes. Hose +3"}			
			
	--Verethragna TP Sets --
	sets.TP.Verethragna = {    
		main={ name="Verethragna", augments={'Path: A',}},
		ammo="Coiste Bodhar",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Ken. Samue +1",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs={ name="Hes. Hose +3", augments={'Enhances "Hundred Fists" effect',}},
		feet="Anch. Gaiters +3",
		neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
		waist="Moonbow Belt +1",
		left_ear="Sherida Earring",
		right_ear="Schere Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
	
	sets.TP.Verethragna.MidACC = set_combine(sets.TP.Verethragna,{})
	
	sets.TP.Verethragna.HighACC = set_combine(sets.TP.Verethragna.MidACC,{})

	-- Verethragna Attack TP Set --
	sets.TP.Verethragna.ATT = set_combine(sets.TP.Verethragna,{})

	-- Verethragna (Impetus Up) TP Sets --
	sets.TP.Verethragna.Impetus = set_combine(sets.TP.Verethragna,{
		ammo="Coiste Bodhar",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Bhikku Cyclas +3",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs={ name="Hes. Hose +3", augments={'Enhances "Hundred Fists" effect',}},
		feet="Anch. Gaiters +3",
		neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
		waist="Moonbow Belt +1",
		left_ear="Sherida Earring",
		right_ear="Schere Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})			
			
	sets.TP.Verethragna.MidACC.Impetus = set_combine(sets.TP.Verethragna.Impetus,{})
	
	sets.TP.Verethragna.HighACC.Impetus = set_combine(sets.TP.Verethragna.MidACC.Impetus,{})

	-- Verethragna (Impetus Up) Attack TP Set --
	sets.TP.Verethragna.Impetus.ATT = set_combine(sets.TP.Verethragna.Impetus,{})

	-- Verethragna Hundred Fists TP Set --
	sets.TP.Verethragna.HF = {"Hes. Hose +3"}

	-- Verethragna Perfect Counter Set --
	sets.TP.Verethragna.PerfectCounter = {head="Bhikku Crown +1"}
	
	--Godhands TP Sets --
	sets.TP.Godhands = {
		ammo="Coiste Bodhar",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Bhikku Cyclas +3",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs={ name="Hes. Hose +3", augments={'Enhances "Hundred Fists" effect',}},
		feet="Anch. Gaiters +3",
		neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
		waist="Moonbow Belt +1",
		left_ear="Sherida Earring",
		right_ear="Schere Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
	
	sets.TP.Godhands.MidACC = set_combine(sets.TP.Godhands,{})
	
	sets.TP.Godhands.HighACC = set_combine(sets.TP.Godhands.MidACC,{})

	-- Godhands Attack TP Set --
	sets.TP.Godhands.ATT = set_combine(sets.TP.Godhands,{})

	-- Godhands (Impetus Up) TP Sets --
	sets.TP.Godhands.Impetus = set_combine(sets.TP.Godhands,{
		body="Bhikku Cyclas +3",
		back=SegomoTPIMP
			})			
			
	sets.TP.Godhands.MidACC.Impetus = set_combine(sets.TP.Godhands.Impetus,{})
	
	sets.TP.Godhands.HighACC.Impetus = set_combine(sets.TP.Godhands.MidACC.Impetus,{})

	-- Godhands (Impetus Up) Attack TP Set --
	sets.TP.Godhands.Impetus.ATT = set_combine(sets.TP.Godhands.Impetus,{})

	-- Godhands Hundred Fists TP Set --
	sets.TP.Godhands.HF = {"Hes. Hose +3"}

	-- Godhands Perfect Counter Set --
	sets.TP.Godhands.PerfectCounter = {head="Bhikku Crown +1"}	
	
	--Malignance TP Sets --
	sets.TP.Malignance = {}
	
	sets.TP.Malignance.MidACC = set_combine(sets.TP.Malignance,{})
	
	sets.TP.Malignance.HighACC = set_combine(sets.TP.Malignance.MidACC,{})

	-- Malignance Attack TP Set --
	sets.TP.Malignance.ATT = set_combine(sets.TP.Malignance,{})

	-- Malignance (Impetus Up) TP Sets --
	sets.TP.Malignance.Impetus = set_combine(sets.TP.Malignance,{
		body="Bhikku Cyclas +3",
		back=SegomoTPIMP
			})			
			
	sets.TP.Malignance.MidACC.Impetus = set_combine(sets.TP.Malignance.Impetus,{})
	
	sets.TP.Malignance.HighACC.Impetus = set_combine(sets.TP.Malignance.MidACC.Impetus,{})

	-- Malignance (Impetus Up) Attack TP Set --
	sets.TP.Malignance.Impetus.ATT = set_combine(sets.TP.Malignance.Impetus,{})

	-- Malignance Hundred Fists TP Set --
	sets.TP.Malignance.HF = {"Hes. Hose +3"}

	-- Malignance Perfect Counter Set --
	sets.TP.Malignance.PerfectCounter = {head="Bhikku Crown +1"}	

	-- PDT/MDT Sets --
	sets.PDT = {
		ammo="Coiste Bodhar",
		head="Mpaca's Cap",
		body="Malignance Tabard",
		hands="Mpaca's Gloves",
		legs="Malignance Tights",
		feet="Mpaca's Boots",
		neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
		waist="Moonbow Belt +1",
		left_ear="Sherida Earring",
		right_ear="Schere Earring",
		left_ring="Gere Ring",
		right_ring="Lehko's Ring",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}

	sets.MDT = set_combine(sets.TP,{
		ammo="Coiste Bodhar",
		head="Nyame Helm",
		body="Malignance Tabard",
		hands="Nyame Gauntlets",
		legs="Malignance Tights",
		feet="Nyame Sollerets",
		neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
		waist="Moonbow Belt +1",
		left_ear="Sherida Earring",
		right_ear="Schere Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
		
	-- Resist Stun
	sets.ResistStun = set_combine(sets.ResistMEva,{})

	-- Hybrid/HP Sets --
	sets.TP.Hybrid = set_combine(sets.TP,{
		ammo="Staunch Tathlum +1",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Mpaca's Gloves", augments={'Path: A',}},
		legs="Malignance Tights",
		feet="Mpaca's Boots",
		neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
		waist="Moonbow Belt +1",
		left_ear="Sherida Earring",
		right_ear="Schere Earring",
		left_ring="Defending Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
	
	sets.TP.Hybrid.MidACC = set_combine(sets.TP.Hybrid,{})
	
	sets.TP.Hybrid.HighACC = set_combine(sets.TP.Hybrid.MidACC,{})

	sets.HP = set_combine(sets.PDT,{})
	
	-- Counter/Counterstance sets (considering relic in counter block in status_change) --
	
	sets.Counter = {}

	sets.Counter.Spharai = set_combine(sets.Counter,{})
	
	sets.Counterstance = set_combine(sets.TP,{})

	sets.Counterstance.Spharai = set_combine(sets.Counterstance,{})

	-- "Full" here meaning stance+counter mode enabled (gs c counter) --
	
	sets.FullCounter = set_combine(sets.Counter,{})

	sets.FullCounter.Spharai = set_combine(sets.FullCounter,{})	
	
	-- Inner Strength (combine on current TP set when counter_mode active) --
	
	sets.InnerStrength = {
		neck="Loricate Torque +1",
		feet="Anch. Gaiters +3"
			}
	
	-- Curnsa Receiced Gear --
	
	sets.Cursna = set_combine(sets.TP,{
		ammo="Staunch Tathlum +1",
		head="Mpaca's Cap",
		body="Mpaca's Doublet",
		hands={ name="Mpaca's Gloves", augments={'Path: A',}},
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck="Nicander's Necklace",
		waist="Gishdubar Sash",
		left_ear="Sherida Earring",
		right_ear="Telos Earring",
		left_ring="Eshmun's Ring",
		right_ring="Eshmun's Ring",
		back={ name="Segomo's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
			
	--old sets.Cursna = set_combine(sets.TP.Hybrid.MidACC,{})		

	-- WS Base Set --
	sets.WS = {		
		ammo="Knobkierrie",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Ken. Samue +1",
		hands={ name="Ryuo Tekko +1", augments={'STR+12','DEX+12','Accuracy+20',}},
		legs="Ken. Hakama +1",
		feet={ name="Herculean Boots", augments={'Accuracy+19 Attack+19','Crit. hit damage +3%','STR+4','Accuracy+8',}},
		neck={ name="Mnk. Nodowa +2", augments={'Path: A',}},
		waist="Moonbow Belt +1",
		left_ear="Sherida Earring",
		right_ear="Odr Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}

	-- Victory Smite Sets --
	sets.WS["Victory Smite"] = {    
		ammo="Knobkierrie",
		head="Adhemar Bonnet +1",
		body="Ken. Samue +1",
		hands="Ryuo Tekko +1",
		legs="Ken. Hakama +1",
		feet={ name="Herculean Boots", augments={'Accuracy+19 Attack+19','Crit. hit damage +3%','STR+4','Accuracy+8',}},
		neck="Mnk. Nodowa +2",
		waist="Moonbow Belt +1",
		left_ear="Sherida earring",
		right_ear="Odr Earring",
		left_ring="Gere Ring",
		right_ring="Lehko's Ring",
		back={ name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Crit.hit rate+10','Phys. dmg. taken-10%',}}
			}
	
	sets.WS["Victory Smite"].MidACC = set_combine(sets.WS["Victory Smite"],{})
	
	sets.WS["Victory Smite"].HighACC = set_combine(sets.WS["Victory Smite"].MidACC,{})
	
		-- Howling Fist Sets --
	sets.WS["Howling Fist"] = {    
		ammo="Knobkierrie",
		head="Mpaca's Cap",
		body="Mpaca's Doublet",
		hands="Mpaca's Gloves",
		legs="Mpaca's Hose",
		feet="Mpaca's Boots",
		neck="Mnk. Nodowa +2",
		waist="Moonbow Belt +1",
		left_ear="Moonshade Earring",
		right_ear="Schere Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Crit.hit rate+10','Phys. dmg. taken-10%',}}
			}
	
	sets.WS["Howling Fist"].MidACC = set_combine(sets.WS["Victory Smite"],{})
	
	sets.WS["Howling Fist"].HighACC = set_combine(sets.WS["Victory Smite"].MidACC,{})
	
		-- Raging Fists Sets --
	sets.WS["Raging Fists"] = {
		ammo="Knobkierrie",
		head="Adhemar Bonnet +1",
		body="Ken. Samue +1",
		hands="Ryuo Tekko +1",
		legs="Ken. Hakama +1",
		feet={ name="Herculean Boots", augments={'Accuracy+19 Attack+19','Crit. hit damage +3%','STR+4','Accuracy+8',}},
		neck="Mnk. Nodowa +2",
		waist="Moonbow Belt +1",
		left_ear="Sherida earring",
		right_ear="Odr Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Crit.hit rate+10','Phys. dmg. taken-10%',}}
			}
	
	sets.WS["Raging Fists"].MidACC = set_combine(sets.WS["Raging Fists"],{})
	
	sets.WS["Raging Fists"].HighACC = set_combine(sets.WS["Raging Fists"].MidACC,{})		
		
	-- Tornado Kick Sets --
	sets.WS["Tornado Kick"] = {
		ammo="Knobkierrie",
		head="Adhemar Bonnet +1",
		body="Ken. Samue +1",
		hands="Ryuo Tekko +1",
		legs="Ken. Hakama +1",
		feet={ name="Herculean Boots", augments={'Accuracy+19 Attack+19','Crit. hit damage +3%','STR+4','Accuracy+8',}},
		neck="Mnk. Nodowa +2",
		waist="Moonbow Belt +1",
		left_ear="Sherida earring",
		right_ear="Odr Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Crit.hit rate+10','Phys. dmg. taken-10%',}}
			}
	
	sets.WS["Tornado Kick"].MidACC = set_combine(sets.WS["Tornado Kick"],{})
	
	sets.WS["Tornado Kick"].HighACC = set_combine(sets.WS["Tornado Kick"].MidACC,{})		

	-- Shijin Spiral Sets --
	sets.WS["Shijin Spiral"] = {    
		ammo="Knobkierrie",
		head="Adhemar Bonnet +1",
		body="Ken. Samue +1",
		hands="Ryuo Tekko +1",
		legs="Ken. Hakama +1",
		feet={ name="Herculean Boots", augments={'Accuracy+19 Attack+19','Crit. hit damage +3%','STR+4','Accuracy+8',}},
		neck="Mnk. Nodowa +2",
		waist="Moonbow Belt +1",
		left_ear="Sherida earring",
		right_ear="Odr Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Segomo's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
	
	sets.WS["Shijin Spiral"].MidACC = set_combine(sets.WS["Shijin Spiral"],{})
	
	sets.WS["Shijin Spiral"].HighACC = set_combine(sets.WS["Shijin Spiral"].MidACC,{})
	
	-- Asuran Fists Sets --
	sets.WS["Asuran Fists"] = set_combine(sets.WS)
	
	sets.WS["Asuran Fists"].MidACC = set_combine(sets.WS["Asuran Fists"],{})
	
	sets.WS["Asuran Fists"].HighACC = set_combine(sets.WS["Asuran Fists"].MidACC,{})
	
	-- Final Heaven Sets --
	sets.WS["Final Heaven"] = {}
	
	sets.WS["Final Heaven"].MidACC = set_combine(sets.WS["Final Heaven"],{})
	
	sets.WS["Final Heaven"].HighACC = set_combine(sets.WS["Final Heaven"].MidACC,{})	
	
	-- Ascetic's Fury Sets --
	sets.WS["Ascetic's Fury"] = set_combine(sets.WS["Victory Smite"],{})
	
	sets.WS["Ascetic's Fury"].MidACC = set_combine(sets.WS["Ascetic's Fury"],{})
	
	sets.WS["Ascetic's Fury"].HighACC = set_combine(sets.WS["Ascetic's Fury"].MidACC,{})	
	
	-- Magic Accuracy Sets for WS with additional effects:
	sets.WS.MagicACC = {}	
	
	-- JA Sets --
	sets.JA = {}
	
	sets.Boost = {waist="Ask Sash"}
	
	sets.BoostPrepull = {
		head=empty,
		body=empty,
		legs=empty,
		hands=empty,
		feet="Mahant Sandals",
		neck="Justiciar's Torque",
		left_ring="Sljor Ring",
		waist="Ask Sash"
		}

	sets.JA.Boost = {}	
	
	sets.JA.Provoke = {
		body="Emet Harness +1",
		legs="Obatala Subligar",
		right_ear="Cryptic Earring",
		left_ring="Eihwaz Ring"
			}	
	
	sets.JA.Focus = {head="Temple crown"}
	
	sets.JA.Footwork = {feet="Shukuyu Sune-Ate"}	
	
	sets.JA['Formless Strikes'] = {body="Hes. Cyclas +3"}
	
	sets.JA['Hundred Fists'] = {legs="Hes. Hose +3"}
	
	sets.JA['Chi Blast'] = {head="Melee Crown +2"}	
	
	sets.JA.Mantra = {feet="Hes. Gaiters +1"}
	
	sets.JA.Counterstance = {feet="Hes. Gaiters +1"}
	
	sets.JA.Dodge = {feet="Anch. Gaiters +3"}
	
	sets.JA.Jump = {
		ammo="Aurgelmir Orb",
		head=AdhemarBTP,
		body="Ken. Samue +1",
		hands="Adhemar Wrist. +1",
		legs="Samnuha Tights",
		feet="Malignance Boots",
		neck="Asperity Necklace",
		waist="Moonbow Belt +1",
		left_ear="Sherida earring",
		right_ear="Telos Earring",
		left_ring="Gere Ring",
		right_ring="Niqmaddu Ring",
		back=SegomoTP}
	
	sets.JA['High Jump'] = set_combine(sets.JA.Jump,{})
	
	sets.JA.Chakra = {
		ammo="Aurgelmir Orb",
		head="Rao Kabuto +1",
		neck="Tjukurrpa Medal",
		ear1="Soil Pearl",
		ear2="Soil Pearl",
		body="Anch. Cyclas +3",
		hands="Hes. Gloves +1",
		ring1="Titan Ring",
		ring2="Titan Ring",
		back="Iximulew Cape",
		waist="Caudata Belt",
		legs="Tatena Haidate +1",
		feet="Thur. Boots +1"
			}

	-- Waltz Set --
	sets.Waltz = {}

	sets.Precast = {}
	
	-- Fastcast Set --
	sets.Precast.FastCast = {		
		head="Herculean Helm",
		ammo="Sapience Orb",
		neck="Magoraga Beads", 
		body="Dread Jupon",
		Right_ring = "Prolix Ring",
		Left_ear = "Loquac. Earring",
		waist = "Black Belt",
		legs = "Limbo trousers",
		feet = "Daihanshi Habaki",
		hands = "Leyline Gloves"
			}
		
	-- Utsusemi Precast Set --
	sets.Precast.Utsusemi = set_combine(sets.Precast.FastCast,{neck="Magoraga Beads"})

	sets.Midcast = {}
	
	-- Magic Haste Set --
	sets.Midcast.Haste = set_combine(sets.PDT,{})
	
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
	elseif spell.english == 'Impetus' and buffactive.Impetus then -- Change Impetus To Focus When Impetus Is On --
		cancel_spell()
		send_command('Focus')
	elseif spell.english == "Berserk" and buffactive.Berserk then -- Change Berserk To Aggressor If Berserk Is On --
		cancel_spell()
		send_command('Aggressor')
	elseif spell.type == "WeaponSkill" and spell.target.distance > target_distance and player.status == 'Engaged' then -- Cancel WS If You Are Out Of Range --
		cancel_spell()
		add_to_chat(123, spell.name..' Canceled: [Out of Range]')
		return
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' then
-- Empyrean Auto-AM controls
		if WeaponArray[WeaponIndex] == "Verethragna" then
			if spell.english ~="Victory Smite" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp >999 then
				if player.tp <3000 then
					cancel_spell()
					add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')
					return
				elseif player.tp > 2999 then
					cancel_spell()
					add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Victory Smite]')
					send_command('input /ws "Victory Smite" <t>')				
					return
				end
			elseif spell.english == "Victory Smite" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp < 3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
				return
			end					
		end
	end	
end

function precast(spell,action)
	if spell.type == "WeaponSkill" then
		if player.status ~= 'Engaged' then -- Cancel WS If You Are Not Engaged. Can Delete It If You Don't Need It --
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Disengaged]')
			return
		--[[elseif player.tp <1000 then
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Not enough TP...]')
			return	]]	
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
			if buffactive['Reive Mark'] then
				equipSet = set_combine(equipSet,{neck="Ygnas's Resolve +1"})
			end
            if spell.english == "Victory Smite" or spell.english == "Ascetic's Fury" then
                if buffactive.Impetus then -- Equip Bhikku Cyclas +3 When You Have Impetus On For Victory Smite or Ascetic's Fury --
                    equipSet = set_combine(equipSet,{body="Bhikku Cyclas +3", back=SegomoVSIMP})
                elseif player.tp > 2990 then -- Equip Vulcan's Pearl When You Have 3000 TP --
                    equipSet = set_combine(equipSet,{})
                end
                if (buffactive["Rogue's Roll"] or buffactive['Blood Rage']) and not buffactive.Impetus and CritWS == 'ON' then
                    equipSet = set_combine(equipSet,{body="Anch. Cyclas +3"})
                end 
            end
			if Magic_ACC_WS:contains(spell.english) and WS_MagicACC == 'ON' then
				equipSet = sets.WS.MagicACC
			end
			equip(equipSet)
		end
    elseif spell.type == "JobAbility" and sets.JA[spell.english] then
        if spell.english == "Boost" then
            if player.status == 'Engaged' then
                equip(sets.JA[spell.english])
            else
                equip(sets.BoostPrepull)
            end    
        else
            equip(sets.JA[spell.english])
        end
	elseif spell.action_type == 'Magic' then
		if spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ni' then
				if buffactive['Copy Image (3)'] then
					cancel_spell()
					add_to_chat(123, spell.name .. ' Canceled: [3 Images]')
					return
				else
					equip(sets.Precast.Utsusemi)
				end
			else
				equip(sets.Precast.Utsusemi)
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
	if HP == 'ON' then
		equip(sets.HP)
	end
end

function midcast(spell,action)
	if spell.action_type == 'Magic' then
		if spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then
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
		if spell.type == "WeaponSkill" then
			send_command('wait 0.2;gs c TP')
		--[[elseif spell.english == "Impetus" then -- Impetus Timer --
			timer_impetus()]]
		elseif spell.english == "Mantra" then -- Mantra Timer/Countdown --
			timer_mantra()
			send_command('wait 170;input /echo '..spell.name..': [WEARING OFF IN 10 SEC.];wait 10;input /echo '..spell.name..': [OFF]')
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
-- Begin counter block
    elseif buffactive.Counterstance and Counter_Mode == 'ON' and player.status == 'Engaged' then
        if player.equipmain == 'Spharai' then
            equip(sets.FullCounter.Spharai)
        else
            equip(sets.FullCounter)
        end        
    elseif Counter_Mode == 'ON' and player.status == 'Engaged' then
        if player.equipmain == 'Spharai' then
            equip(sets.Counter.Spharai)
        else
            equip(sets.Counter)
        end
    elseif buffactive.Counterstance and player.status == 'Engaged' then
        if player.equipmain == 'Spharai' then
            equip(sets.Counterstance.Spharai)
        else
            equip(sets.Counterstance)
        end  	
-- End counter block		
	elseif new == 'Engaged' then
		equipSet = sets.TP
		if Armor == 'Hybrid' and equipSet["Hybrid"] then
			equipSet = equipSet["Hybrid"]
		end
		if Attack == 'ON' then
			equipSet = equipSet["ATT"]
		end
		if equipSet[WeaponArray[WeaponIndex]] then
			equipSet = equipSet[WeaponArray[WeaponIndex]]
		end	
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if buffactive.Impetus and equipSet["Impetus"] then
			equipSet = equipSet["Impetus"]
		end
		if buffactive['Hundred Fists'] then
			equipSet = set_combine(equipSet,sets.TP.HF)
		end
		if buffactive['Perfect Counter'] then
			equipSet = set_combine(equipSet,sets.TP.PerfectCounter)
		end
		if Rancor == 'ON' then -- Use Rancor Toggle For Rancor Collar --
			equipSet = set_combine(equipSet,sets.TP.Rancor)
		end
		if buffactive.Boost then
			equipSet = set_combine(equipSet,sets.Boost)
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
		if buffactive['Reive Mark'] then -- Equip Ygnas's Resolve +1 During Reive --
			equipSet = set_combine(equipSet,{neck="Ygnas's Resolve +1"})
		end
		if world.area:endswith('Adoulin') then
			equipSet = set_combine(equipSet,{body="Councilor's Garb"})
		end
		if buffactive.Boost then
			equipSet = set_combine(equipSet,sets.Boost)
		end		
		equip(equipSet)
	end
	if HP == 'ON' then
		equip(sets.HP)
	end
	if buffactive["Doom"] then
		equip(sets.Cursna)
	end	
end

function buff_change(buff,gain)
	buff = string.lower(buff)
	if buff == "aftermath: lv.3" then -- AM3 Timer/Countdown --
		if gain then
			send_command('timers create "Aftermath: Lv.3" 180 down abilities/00255.png')
		else
			send_command('timers delete "Aftermath: Lv.3"')
			add_to_chat(123,'AM3: [OFF]')
		end
	elseif buff == 'impetus' and not gain then
		send_command('timers delete "Impetus"')
		add_to_chat(123,'Impetus: [OFF]')
	elseif buff == 'mantra' and not gain then
		send_command('timers delete "Mantra"')
	elseif buff == "inner strength" then -- Inner Strength Timer --
		if gain then
			send_command('timers create "Inner Strength" 30 down')
		else
			send_command('timers delete "Inner Strength"')
			add_to_chat(123,'Inner Strength: [OFF]')
		end
	elseif buff == 'aggressor' and not gain then
		add_to_chat(123,'Aggressor: [OFF]')
	elseif buff == "perfect defense" then -- PD Timer --
		if gain then
			send_command('timers create "Perfect Defense" 57 down')
		else
			send_command('timers delete "Perfect Defense"')
			add_to_chat(123,'PD: [OFF]')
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
	if not midaction() then
		status_change(player.status)
	end
end

-- In Game: //gs c (command), Macro: /console gs c (command), Bind: gs c (command) --
function self_command(command)
	if command == 'acc' then -- Accuracy Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		add_to_chat(158,'Accuracy Level: ' .. AccArray[AccIndex])
		status_change(player.status)
	elseif command == 'weap' then -- Main Weapon Toggle --
		WeaponIndex = (WeaponIndex % #WeaponArray) + 1
		add_to_chat(158,'Main Weapon: '..WeaponArray[WeaponIndex])
		status_change(player.status)
	elseif command == 'C5' then -- Auto Update Gear Toggle --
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
	elseif command == 'hp' then -- HP Toggle --
		if HP == 'ON' then
			HP = 'OFF'
			add_to_chat(123,'HP Set: [Unlocked]')
		else
			HP = 'ON'
			add_to_chat(158,'HP Set: [locked]')
		end
		status_change(player.status)
	elseif command == 'C16' then -- Rancor Toggle --
		if Rancor == 'ON' then
			Rancor = 'OFF'
			add_to_chat(123,'Rancor: [OFF]')
		else
			Rancor = 'ON'
			add_to_chat(158,'Rancor: [ON]')
		end
		status_change(player.status)
	elseif command == 'C9' then -- Attack Toggle --
		if Attack == 'ON' then
			Attack = 'OFF'
			add_to_chat(123,'Attack: [OFF]')
		else
			Attack = 'ON'
			add_to_chat(158,'Attack: [ON]')
		end
		status_change(player.status)
	elseif command == 'wsmacc' then -- WS Magic Acc Toggle --
		if WS_MagicACC == 'ON' then
			WS_MagicACC = 'OFF'
			add_to_chat(123,'WS Magic Acc: [OFF]')
		else
			WS_MagicACC = 'ON'
			add_to_chat(158,'WS Magic Acc: [ON]')
		end
		status_change(player.status)	
	elseif command == 'counter' then -- Counter toggle --
		if Counter_Mode == 'ON' then
			Counter_Mode = 'OFF'
			add_to_chat(123,'Counter Mode: [Disabled]')
		else
			Counter_Mode = 'ON'
			add_to_chat(158,'Counter Mode: [Enabled]')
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
	elseif command == 'critws' then -- CritWS toggle --
		if CritWS == 'ON' then
			CritWS = 'OFF'
			add_to_chat(123,'CritWS Mode: [Disabled]')
		else
			CritWS = 'ON'
			add_to_chat(158,'CritWS Mode: [Enabled]')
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
	--[[elseif command == 'TP' then
		add_to_chat(158,'TP Return: ['..tostring(player.tp)..']')]]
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

function timer_impetus()
	local duration = 180
	send_command('timers create "Impetus" '..tostring(duration)..' down')
end

function timer_mantra()
	local duration = 180
	send_command('timers create "Mantra" '..tostring(duration)..' down')
end

function refine_waltz(spell,action)
	if spell.type ~= 'Waltz' then
		return
	end

	if spell.name == "Healing Waltz" or spell.name == "Divine Waltz" or spell.name == "Divine Waltz II" then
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

	if player.tp < tpCost and not buffactive.trance then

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
			add_to_chat(158, downgrade)
		end
		cancel_spell()
		return
	end

	if missingHP > 0 then
		add_to_chat(158,'Trying to cure '..tostring(missingHP)..' HP using '..newWaltz..'.')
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
		set_macro_page(1, 1)
	elseif player.sub_job == 'DNC' then
		set_macro_page(2, 1)
	elseif player.sub_job == 'NIN' then
		set_macro_page(3, 1)
	elseif player.sub_job == 'DRK' then
		set_macro_page(9, 1)
	elseif player.sub_job == 'RUN' then
		set_macro_page(4, 1)
	else
		set_macro_page(1, 1)
	end
end