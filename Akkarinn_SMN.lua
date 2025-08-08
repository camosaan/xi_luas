function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For TP & Physical/Magical BloodPactRage. First Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below --
	IdleIndex = 1
	IdleArray = {"Movement","Refresh"} -- Default Idle Set Is Movement --
	Armor = 'None'
	Lock_Main = 'OFF' -- Set Default Lock Main Weapon ON or OFF Here --
	message = 'ON' -- Set Default BloodPact Debuff/Buff Messages ON or OFF Here --
	Kiting = 'OFF' -- Set Default Avatar/Sublimation Kiting Set ON or OFF Here --
	Elemental_Staff = 'OFF' -- Set Default Precast Elemental Staff ON or OFF Here --
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --
	Auto_Pet = 'OFF' -- Auto Maintain Pet
	Auto_Avatar = {'Ramuh','Ifrit'}
	Lag_Mode = 'OFF'
	Pet_Mode = 'None'	
	Auto_AM = 'OFF'	
	Auto_Pet_Mode = 'ON'	
	Auto_Pet = 'Ifrit'
	
	-- Init Settings --
	send_command('wait 1; exec akkarinn_settings.txt')
	send_command('wait 1; exec command_aliases.txt')	

	-- Custom Keybinds --
	send_command('bind pageup fillmode') -- ACC toggle	

	send_command('bind f12 gs c lag') -- Lag Mode Toggle
	send_command('bind f9 gs c petmode') -- Lag Mode Toggle	
	send_command('bind f10 gs c autoam') -- Lag Mode Toggle		
	
	send_command('wait 6;input /lockstyleset 6')

	send_command('bind ^b input //sat youattack shypar; wait 0.1; input //sat youattack trickflo; wait 0.1; input //sat youattack bleupup; wait 0.1; input //sat youattack pbrme' )	
	
	Cities = S{
			"Ru'lude Gardens","Upper Jeuno","Lower Jeuno","Port Jeuno",
			"Port Windurst","Windurst Waters","Windurst Woods","Windurst Walls","Heavens Tower",
			"Port San d'Oria","Northern San d'Oria","Southern San d'Oria",
			"Port Bastok","Bastok Markets","Bastok Mines","Metalworks",
			"Aht Urhgan Whitegate","Nashmau","Tavanazian Safehold",
			"Selbina","Mhaura","Norg","Eastern Adoulin","Western Adoulin","Kazham"}

	-- Avatar Spells --
	Avatars = S{
			"Ramuh","Garuda","Alexander","Fenrir","Titan","Shiva","Ifrit","Diabolos",
			"Leviathan","Carbuncle","Odin","Cait Sith","Atomos","Siren"}

	-- To Trigger Auto Elemental Siphon: Use The Following Spirit Spells Again --
	Spirits = S{
			"Fire Spirit","Ice Spirit","Air Spirit","Earth Spirit","Thunder Spirit",
			"Water Spirit","Light Spirit","Dark Spirit"}

	-- Spirit Pacts --
	SpiritPacts = S{
			"FireSpirit","IceSpirit","AirSpirit","EarthSpirit","ThunderSpirit",
			"WaterSpirit","LightSpirit","DarkSpirit"}

	-- Magical BloodPactRage --
	Magical_RagePacts = S{
			'Inferno','Earthen Fury','Tidal Wave','Aerial Blast','Diamond Dust','Judgement Bolt',
			'Fire II','Stone II','Water II','Aero II','Blizzard II','Thunder II',
			'Fire IV','Stone IV','Water IV','Aero IV','Blizzard IV','Thunder IV',
			'Burning Strike','Nether Blast','Flaming Crush','Searing Light',
			'Howling Moon','Ruinous Omen','Level ? Holy','Conflag Strike','Impact'}

	-- Magical BloodPactRage Affected By TP --
	Magical_TP_RagePacts = S{
			'Heavenly Strike','Wind Blade','Holy Mist','Night Terror','Thunderstorm','Geocrush',
			'Meteorite','Meteor Strike','Grand Fall','Lunar Bay','Thunderspark'}

	-- To Trigger The Following BPs: Use The Appropriate Avatar Spells Again --
	-- Can Replace Whatever BPs You Like For Each Listed Avatars --
	BloodPactWard = {
			Garuda = "Fleet Wind", Ifrit = "Crimson Howl", Fenrir = "Ecliptic Growl", 
			Titan = "Earthen Armor", Leviathan = "Spring Water", Carbuncle = "Soothing Ruby", 
			Diabolos = "Noctoshield"}

	-- Debuff BloodPactWard --
	DebuffBloodPactWard = S{
			'Diamond Storm','Sleepga','Slowga','Tidal Roar','Nightmare','Pavor Nocturnus',
			'Ultimate Terror','Somnolence','Lunar Cry','Lunar Roar','Mewing Lullaby','Eerie Eye'}
			
	-- BPs you to run Enticer's for --
	Enticers_RagePacts = S{}	

	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II"} -- Curaga Degradation --
	sc_map = {SC1 = "Garuda", SC2 = "Ramuh", SC3 = "Fenrir"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {}
	-- Idle Sets --
	sets.Idle.Refresh = {
		main="Malignance Pole",
		sub="Achaq Grip",
		ammo="Sancus Sachet +1",
		head="Convoker's Horn +3",
		body={ name="Apo. Dalmatica +1", augments={'Summoning magic skill +20','Enmity-6','Pet: Damage taken -4%',}},
		hands="Asteria Mitts +1",
		legs="Assid. Pants +1",
		feet="Baaya. Sabots +1",
		neck="Loricate Torque +1",
		waist="Carrier's Sash",
		left_ear="C. Palug Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonlight Cape"
			}
	
	sets.Idle.Movement = set_combine(sets.Idle.Refresh,{})
	
	sets.Resting = {}

	-- PDT Set --
	sets.PDT = {}

	-- Kiting Set --
	sets.Kiting = {}

	-- Sublimation Set --
	sets.Sublimation = {
		main="Malignance Pole",
		sub="Achaq Grip",
		ammo="Sancus Sachet +1",
		head="Convoker's Horn +3",
		body={ name="Apo. Dalmatica +1", augments={'Summoning magic skill +20','Enmity-6','Pet: Damage taken -4%',}},
		hands="Asteria Mitts +1",
		legs="Assid. Pants +1",
		feet="Baaya. Sabots +1",
		neck="Loricate Torque +1",
		waist="Carrier's Sash",
		left_ear="C. Palug Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonlight Cape"
			}

	sets.Precast = {}
	-- Fastcast Set (empty = To Fix Club/Staff Issue) --
	sets.Precast.FastCast = {
		ammo="Sancus Sachet +1",
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		body="Baayami Robe",
		hands="Asteria Mitts +1",
		legs={ name="Lengo Pants", augments={'INT+7','Mag. Acc.+7','"Mag.Atk.Bns."+3','"Refresh"+1',}},
		feet="Merlinic Crackows",
		neck="Voltsurge Torque",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Campestres's Cape", augments={'Pet: M.Acc.+20 Pet: M.Dmg.+20','Eva.+20 /Mag. Eva.+20','Pet: Mag. Acc.+10','"Fast Cast"+10',}}
			}

	-- Precast BloodPact --
	sets.Precast.BloodPact = {
		ammo="Sancus Sachet +1",
		head="Beckoner's Horn +3",
		body="Baayami Robe",
		hands="Baayami Cuffs +1",
		legs="Baayami Slops +1",
		feet="Baaya. Sabots +1",
		neck="Incanter's Torque",
		waist="Lucidity Sash",
		left_ear="C. Palug Earring",
		right_ear="Lodurr Earring",
		left_ring="Stikini Ring +1",
		right_ring="Evoker's Ring",
		back={ name="Conveyance Cape", augments={'Summoning magic skill +5','Pet: Enmity+10','Blood Pact Dmg.+2',}}
			}

	-- Elemental Staves --
	sets.Precast.Lightning = {}
	sets.Precast.Water = {}
	sets.Precast.Fire = {}
	sets.Precast.Ice = {}
	sets.Precast.Wind = {}
	sets.Precast.Earth = {}
	sets.Precast.Light = {}
	sets.Precast.Dark = {}

	sets.Precast['Enhancing Magic'] = set_combine(sets.Precast.FastCast,{waist="Siegel Sash"})

	-- Precast Cure Set --
	sets.Precast.Cure = {
		main="Oranyan",
		sub="Clemency Grip",
		ammo="Sancus Sachet +1",
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		body="Inyanga Jubbah +2",
		hands="Asteria Mitts +1",
		legs={ name="Lengo Pants", augments={'INT+7','Mag. Acc.+7','"Mag.Atk.Bns."+3','"Refresh"+1',}},
		feet="Merlinic Crackows",
		neck="Voltsurge Torque",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Campestres's Cape", augments={'Pet: M.Acc.+20 Pet: M.Dmg.+20','Eva.+20 /Mag. Eva.+20','Pet: Mag. Acc.+10','"Fast Cast"+10',}}
			}

	-- Midcast Base Set --
	sets.Midcast = {}

	-- Haste Set --
	sets.Midcast.Haste = {
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +5','MND+7',}},
		sub="Ammurapi Shield",
		ammo="Sancus Sachet +1",
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +9',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +8',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +8',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonlight Cape"	
			}

	-- Cure Set --
	sets.Midcast.Cure = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Sancus Sachet +1",
		head={ name="Vanya Hood", augments={'MP+50','"Cure" potency +7%','Enmity-6',}},
		body="Inyanga Jubbah +2",
		hands="Inyan. Dastanas +2",
		legs={ name="Lengo Pants", augments={'INT+7','Mag. Acc.+7','"Mag.Atk.Bns."+3','"Refresh"+1',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Witful Belt",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Haoma's Ring",
		right_ring="Menelaus's Ring",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}	
			}

	-- Curaga Set --
	sets.Midcast.Curaga = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Sancus Sachet +1",
		head={ name="Vanya Hood", augments={'MP+50','"Cure" potency +7%','Enmity-6',}},
		body="Inyanga Jubbah +2",
		hands="Inyan. Dastanas +2",
		legs={ name="Lengo Pants", augments={'INT+7','Mag. Acc.+7','"Mag.Atk.Bns."+3','"Refresh"+1',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Witful Belt",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Haoma's Ring",
		right_ring="Menelaus's Ring",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}	
			}

	-- Enhancing Magic Set --
	sets.Midcast['Enhancing Magic'] = set_combine(sets.Midcast.Haste,{})
	
	sets.Midcast.Refresh = set_combine(sets.Midcast.Haste,{feet="Inspirited Boots"})

	-- Stoneskin Set --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast.Haste,{neck="Nodens Gorget", waist="Siegel Sash"})

	-- Avatars Sets
	sets.Avatars = {
		main="Nirvana",	
		sub="Elan Strap +1",	
		ammo="Sancus Sachet +1",
		head="Beckoner's Horn +3",
		body={ name="Apo. Dalmatica +1", augments={'Summoning magic skill +20','Enmity-6','Pet: Damage taken -4%',}},
		hands={ name="Glyphic Bracers +3", augments={'Inc. Sp. "Blood Pact" magic burst dmg.',}},
		legs="Assid. Pants +1",
		feet="Baaya. Sabots +1",
		neck="Caller's Pendant",
		waist="Incarnation Sash",
		left_ear="C. Palug Earring",
		right_ear="Evans Earring",
		left_ring={name="Stikini Ring +1",bag="Wardrobe 4"},
		right_ring="Evoker's Ring",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			}
	
	sets.Avatars['Carbuncle'] = set_combine(sets.Avatars,{hands="Asteria Mitts +1",})
	
	sets.Avatars['Diabolos'] = set_combine(sets.Avatars,{})
	
	sets.Avatars['Cait Sith'] = set_combine(sets.Avatars,{})	

	-- Avatar's Favor Set --
	sets.Favor = set_combine(sets.Avatars,{
		main="Nirvana",	
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="Beckoner's Horn +3",
		body={ name="Apo. Dalmatica +1", augments={'Summoning magic skill +20','Enmity-6','Pet: Damage taken -4%',}},
		hands={ name="Glyphic Bracers +3", augments={'Inc. Sp. "Blood Pact" magic burst dmg.',}},
		legs="Assid. Pants +1",
		feet="Baaya. Sabots +1",
		neck="Caller's Pendant",
		waist="Incarnation Sash",
		left_ear="C. Palug Earring",
		right_ear="Evans Earring",
		left_ring={name="Stikini Ring +1",bag="Wardrobe 4"},
		right_ring="Evoker's Ring",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			})
			
	-- Avatar's Favor Set --
	sets.Favor.Melee = set_combine(sets.Avatars,{
		head="Convoker's Horn +3",
		body="Con. Doublet +3",
		hands={ name="Glyphic Bracers +3", augments={'Inc. Sp. "Blood Pact" magic burst dmg.',}},
		legs={ name="Assid. Pants +1", augments={'Path: A',}},
		feet="Convo. Pigaches +3",
		neck="Shulmanu Collar",
		waist="Incarnation Sash",
		left_ear="C. Palug Earring",
		right_ear="Enmerkar Earring",
		left_ring="C. Palug Ring",
		right_ring="Varar Ring +1",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			})

	-- Avatar's Favor Set --
	sets.Favor.Tank = set_combine(sets.Avatars,{
		main="Nirvana",
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="Convoker's Horn +3",
		body={ name="Apo. Dalmatica +1", augments={'Summoning magic skill +20','Enmity-6','Pet: Damage taken -4%',}},
		hands={ name="Glyphic Bracers +3", augments={'Inc. Sp. "Blood Pact" magic burst dmg.',}},
		legs={ name="Assid. Pants +1", augments={'Path: A',}},
		feet="Baaya. Sabots +1",
		neck={ name="Smn. Collar +2", augments={'Path: A',}},
		waist="Isa Belt",
		left_ear="C. Palug Earring",
		right_ear="Enmerkar Earring",
		left_ring="C. Palug Ring",
		right_ring="Varar Ring +1",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			})		

	-- Avatar's Favor Set --
	sets.Favor.Regen = set_combine(sets.Avatars,{
		main="Nirvana",
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="Beckoner's Horn +3",
		body="Nyame Mail",
		hands="Baayami Cuffs +1",
		legs="Baayami Slops +1",
		feet="Baaya. Sabots +1",
		neck="Caller's Pendant",
		waist="Isa Belt",
		left_ear="C. Palug Earring",
		right_ear="Evans Earring",
		left_ring={name="Stikini Ring +1",bag="Wardrobe 4"},
		right_ring="Evoker's Ring",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			})				

	-- Spirits Set --
	sets.Spirits = set_combine(sets.Avatars,{})

	sets.Midcast.Pet = {}
	
	-- Enticer's for TP rules, will equip enticers for defined list @ <1500 TP
	
	sets.Midcast.Pet.Enticers = {legs={ name="Enticer's Pants", augments={'MP+50','Pet: Accuracy+15 Pet: Rng. Acc.+15','Pet: Mag. Acc.+15','Pet: Damage taken -5%',}}}
	
	-- BloodPactWard/PD Set --
	sets.Midcast.Pet.BloodPactWard = {
		main={ name="Espiritus", augments={'Summoning magic skill +15','Pet: Mag. Acc.+30','Pet: Damage taken -4%',}},
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="Baayami Hat",
		body="Baayami Robe",		
		hands="Baayami Cuffs +1",
		legs="Baayami Slops +1",
		feet="Baaya. Sabots +1",
		neck="Incanter's Torque",
		waist="Kobo Obi",
		left_ear="C. Palug Earring",
		right_ear="Lodurr Earring",
		left_ring={name="Stikini Ring +1",bag="Wardrobe 4"},
		right_ring="Evoker's Ring",
		back={ name="Conveyance Cape", augments={'Summoning magic skill +5','Pet: Enmity+10','Blood Pact Dmg.+2',}}
			}

	-- Magic Accuracy For The Listed Debuff BloodPactWard --
	sets.Midcast.Pet.DebuffBloodPactWard = set_combine(sets.Midcast.Pet.BloodPactWard,{})

	sets.Midcast.Pet.Physical_RagePacts = {
		main="Nirvana",
		sub="Elan Strap +1",	
		ammo="Sancus Sachet +1",
		head={ name="Helios Band", augments={'Pet: Accuracy+30 Pet: Rng. Acc.+30','Pet: "Dbl. Atk."+8','Blood Pact Dmg.+7',}},
		body="Con. Doublet +3",
		hands={ name="Merlinic Dastanas", augments={'Pet: Accuracy+28 Pet: Rng. Acc.+28','Blood Pact Dmg.+10',}},
		legs={ name="Apogee Slacks +1", augments={'Pet: STR+20','Blood Pact Dmg.+14','Pet: "Dbl. Atk."+4',}},
		feet="Convo. Pigaches +3",
		neck={ name="Smn. Collar +2", augments={'Path: A',}},
		waist="Incarnation Sash",
		left_ear="Gelos Earring",
		right_ear="Lugalbanda Earring",
		left_ring="C. Palug Ring",
		right_ring="Varar Ring +1",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			}		
			
	-- Physical BloodPactRage Sets --
	sets.Midcast.Pet.Physical_RagePacts.LowACC = set_combine(sets.Midcast.Pet.Physical_RagePacts,{})
	sets.Midcast.Pet.Physical_RagePacts.MidACC = set_combine(sets.Midcast.Pet.Physical_RagePacts.LowACC,{})
	sets.Midcast.Pet.Physical_RagePacts.HighACC = set_combine(sets.Midcast.Pet.Physical_RagePacts.MidACC,{})

	sets.Midcast.Pet.Physical_RagePacts.AM = {
		main={ name="Nirvana", augments={'Path: A',}},
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="C. Palug Crown",
		body="Con. Doublet +3",
		hands="Convo. Bracers +3",
		legs={ name="Apogee Slacks +1", augments={'Pet: STR+20','Blood Pact Dmg.+14','Pet: "Dbl. Atk."+4',}},
		feet="Convo. Pigaches +3",
		neck={ name="Smn. Collar +2", augments={'Path: A',}},
		waist="Incarnation Sash",
		left_ear="Gelos Earring",
		right_ear="Lugalbanda Earring",
		left_ring="C. Palug Ring",
		right_ring="Varar Ring +1",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			}	

	-- Physical BloodPactRage Sets --
	sets.Midcast.Pet.Physical_RagePacts.LowACC.AM = set_combine(sets.Midcast.Pet.Physical_RagePacts.AM,{})
	sets.Midcast.Pet.Physical_RagePacts.MidACC.AM = set_combine(sets.Midcast.Pet.Physical_RagePacts.LowACC.AM,{})
	sets.Midcast.Pet.Physical_RagePacts.HighACC.AM = set_combine(sets.Midcast.Pet.Physical_RagePacts.MidACC.AM,{})			

	sets.Midcast.Pet.Magical_RagePacts = {
		main={ name="Grioavolr", augments={'Blood Pact Dmg.+6','Pet: Mag. Acc.+23','Pet: "Mag.Atk.Bns."+15','DMG:+15',}},
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="C. Palug Crown",
		body={ name="Apo. Dalmatica +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		hands={ name="Merlinic Dastanas", augments={'Pet: Mag. Acc.+2','Blood Pact Dmg.+10','Pet: INT+7','Pet: "Mag.Atk.Bns."+15',}},
		legs={ name="Apogee Slacks +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		feet={ name="Apogee Pumps +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		neck={ name="Smn. Collar +2", augments={'Path: A',}},
		waist="Regal Belt",
		left_ear="Gelos Earring",
		right_ear="Lugalbanda Earring",
		left_ring="Speaker's Ring",
		right_ring="Varar Ring +1",
		back={ name="Campestres's Cape", augments={'Pet: M.Acc.+20 Pet: M.Dmg.+20','Eva.+20 /Mag. Eva.+20','Pet: Mag. Acc.+10','"Fast Cast"+10',}}
			}
			
	-- Magical BloodPactRage Sets --
	sets.Midcast.Pet.Magical_RagePacts.LowACC = set_combine(sets.Midcast.Pet.Magical_RagePacts,{})
	sets.Midcast.Pet.Magical_RagePacts.MidACC = set_combine(sets.Midcast.Pet.Magical_RagePacts.LowACC,{})
	sets.Midcast.Pet.Magical_RagePacts.HighACC = set_combine(sets.Midcast.Pet.Magical_RagePacts.MidACC,{})
	
	sets.Midcast.Pet['Flaming Crush'] = {
		main="Nirvana",
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="C. Palug Crown",
		body={ name="Apo. Dalmatica +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		hands={ name="Merlinic Dastanas", augments={'Pet: Mag. Acc.+2','Blood Pact Dmg.+10','Pet: INT+7','Pet: "Mag.Atk.Bns."+15',}},
		legs={ name="Apogee Slacks +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		feet={ name="Apogee Pumps +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		neck={ name="Smn. Collar +2", augments={'Path: A',}},
		waist="Regal Belt",
		left_ear="Gelos Earring",
		right_ear="Lugalbanda Earring",
		left_ring="Speaker's Ring",
		right_ring="Varar Ring +1",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}	
			}
			
	-- Magical BloodPactRage Sets --
	sets.Midcast.Pet['Flaming Crush'].LowACC = set_combine(sets.Midcast.Pet['Flaming Crush'],{})
	sets.Midcast.Pet['Flaming Crush'].MidACC = set_combine(sets.Midcast.Pet['Flaming Crush'],{})
	sets.Midcast.Pet['Flaming Crush'].HighACC = set_combine(sets.Midcast.Pet['Flaming Crush'],{})	

	sets.Midcast.Pet.Magical_TP_RagePacts = {
		main={ name="Grioavolr", augments={'Blood Pact Dmg.+6','Pet: Mag. Acc.+23','Pet: "Mag.Atk.Bns."+15','DMG:+15',}},
		sub="Elan Strap +1",
		ammo="Sancus Sachet +1",
		head="C. Palug Crown",
		body={ name="Apo. Dalmatica +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		hands={ name="Merlinic Dastanas", augments={'Pet: Mag. Acc.+2','Blood Pact Dmg.+10','Pet: INT+7','Pet: "Mag.Atk.Bns."+15',}},
		legs={ name="Apogee Slacks +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		feet={ name="Apogee Pumps +1", augments={'MP+80','Pet: "Mag.Atk.Bns."+35','Blood Pact Dmg.+8',}},
		neck={ name="Smn. Collar +2", augments={'Path: A',}},
		waist="Regal Belt",
		left_ear="Gelos Earring",
		right_ear="Lugalbanda Earring",
		left_ring="Speaker's Ring",
		right_ring="Varar Ring +1",
		back={ name="Campestres's Cape", augments={'Pet: M.Acc.+20 Pet: M.Dmg.+20','Eva.+20 /Mag. Eva.+20','Pet: Mag. Acc.+10','"Fast Cast"+10',}}
			}
	
	-- Magical BloodPactRage Affected By TP --
	sets.Midcast.Pet.Magical_TP_RagePacts.LowACC = set_combine(sets.Midcast.Pet.Magical_TP_RagePacts,{})
	sets.Midcast.Pet.Magical_TP_RagePacts.MidACC = set_combine(sets.Midcast.Pet.Magical_TP_RagePacts.LowACC,{})
	sets.Midcast.Pet.Magical_TP_RagePacts.HighACC = set_combine(sets.Midcast.Pet.Magical_TP_RagePacts.MidACC,{})

	-- Shock Squall Set --
	sets.Midcast.Pet['Shock Squall'] = {}

	sets.JA = {}
	-- JA Sets --
	sets.JA['Mana Cede'] = {hands="Beck. Bracers +3"}
	sets.JA['Elemental Siphon'] = set_combine(sets.Midcast.Pet.BloodPactWard,{feet="Beck. Pigaches +3", ammo="Esper Stone +1"})
	sets.JA['Astral Flow'] = {}

	-- Melee Set --
	sets.Melee = set_combine(sets.Midcast.Haste,{
		head="Convoker's Horn +3",
		body="Con. Doublet +3",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Shulmanu Collar",
		waist="Ninurta's Sash",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Chirich Ring +1",
		right_ring="Petrov Ring",
		back={ name="Campestres's Cape", augments={'Pet: Acc.+20 Pet: R.Acc.+20 Pet: Atk.+20 Pet: R.Atk.+20','Eva.+20 /Mag. Eva.+20','Pet: Attack+10 Pet: Rng.Atk.+10','Pet: Haste+10','Pet: Damage taken -5%',}}
			})

	-- WS Base Set --
	sets.WS = {}

	sets.WS.Shattersoul = {}
	
	sets.WS.Myrkr = {}
	
	sets.WS["Garland of Bliss"] = {
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Con. Doublet +3",
		hands="Convo. Bracers +3",
		legs={ name="Lengo Pants", augments={'INT+7','Mag. Acc.+7','"Mag.Atk.Bns."+3','"Refresh"+1',}},
		feet="Merlinic Crackows",
		neck="Fotia Gorget",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear="Malignance Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Karieyh Ring",
		back="Moonlight Cape"		
			}

	-- Idle Reive Set --
	sets.Reive = {}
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
	if midaction() or pet_midaction() then
		cancel_spell()
		return	
	elseif spell.action_type == 'Ability' and not spell.type == 'WeaponSkill' then
		if spell and (windower.ffxi.get_spell_recasts()[spell.recast_id] >= 1) then
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [ On timer! ]')
        return
		end
	elseif spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' then
		if not (spell.english == 'Myrkr' or spell.english =='Starlight') and spell.target.distance > target_distance then -- Cancel WS If You Are Out Of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Out of Range]')
			return
		end
		if Auto_AM == "Enabled" then
			if spell.english ~="Garland of Bliss" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp >999 then
				if player.tp <3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')
				return
				elseif player.tp > 2999 then
					cancel_spell()
					add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Garland of Bliss]')
					send_command('input /ws "Garland of Bliss" <t>')				
					return
				end
			elseif spell.english == "Garland of Bliss" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp < 3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
				return
			end				
		end		
	elseif spell.english:ifind("Cure") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Cure_Spells)
	elseif spell.english:ifind("Curaga") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Curaga_Spells)
	-- SHIVA: 
	elseif spell.english == 'Shiva' and pet.isvalid then -- Change Shiva Spell To Sleepga When Shiva Is Present --
		cancel_spell()
--		send_command('input /pet "Sleepga" <t>')
	-- RAMUH: 		
	elseif spell.english == 'Ramuh' and pet.isvalid then -- Change Ramuh Spell To Shock Squall When Ramuh Is Present --
		cancel_spell()
--		send_command('input /pet "Shock Squall" <t>')
	-- IFRIT: 	
	elseif spell.english == 'Ifrit' and pet.isvalid then -- Change Ifrit Spell To Crimson Howl When Ifrit Is Present --
		cancel_spell()
--		send_command('input /pet "Crimson Howl" <me>')	
	-- GARUDA:		
	elseif spell.english == 'Garuda' and pet.isvalid then -- Change Garuda Spell To Fleet Wind When Garuda Is Present --
		cancel_spell()
		send_command('input /pet "Fleet Wind" <me>')
	-- DIABLOS:		
	elseif spell.english == 'Diablos' and pet.isvalid then -- Change Diablos Spell To Noctoshield When Diablos Is Present --
		cancel_spell()
		send_command('input /pet "Noctoshield" <me>')
	-- LEVIATHAN:		
	elseif spell.english == 'Leviathan' and pet.isvalid then -- Change Leviathan Spell To Spring Water When Leviathan Is Present --
		cancel_spell()
		send_command('input /pet "Spring Water" <me>')		
	-- TITAN:		
	elseif spell.english == 'Titan' and pet.isvalid then -- Change Titan Spell To Spring Water When Titan Is Present --
		cancel_spell()
		send_command('input /pet "Earthen Armor" <me>')		
	-- CAIT SITH:		
	elseif spell.english == 'Cait Sith' and pet.isvalid then -- Change Titan Spell To Spring Water When Titan Is Present --
		cancel_spell()
		send_command('input /pet "Reraise II" <me>')	
			
	elseif Spirits:contains(spell.english) and pet.isvalid then
		cancel_spell()
		send_command('input /ja "Elemental Siphon" <me>; wait 3; input /ja "Release" <me>')
	elseif buffactive['Light Arts'] or buffactive['Addendum: White'] then
		if spell.english == "Light Arts" and not buffactive['Addendum: White'] then
			cancel_spell()
			send_command('input /ja Addendum: White <me>')
		elseif spell.english == "Manifestation" then
			cancel_spell()
			send_command('input /ja Accession <me>')
		elseif spell.english == "Alacrity" then
			cancel_spell()
			send_command('input /ja Celerity <me>')
		elseif spell.english == "Parsimony" then
			cancel_spell()
			send_command('input /ja Penury <me>')
		end
	elseif buffactive['Dark Arts'] or buffactive['Addendum: Black'] then
		if spell.english == "Dark Arts" and not buffactive['Addendum: Black'] then
			cancel_spell()
			send_command('input /ja Addendum: Black <me>')
		elseif spell.english == "Accession" then
			cancel_spell()
			send_command('input /ja Manifestation <me>')
		elseif spell.english == "Celerity" then
			cancel_spell()
			send_command('input /ja Alacrity <me>')
		elseif spell.english == "Penury" then
			cancel_spell()
			send_command('input /ja Parsimony <me>')
		end
	end
end

function precast(spell,action)
	if midaction() or pet_midaction() then
		cancel_spell()
		return
	elseif spell.action_type == 'Magic' then
		if buffactive.silence or spell.target.distance > 16+target_distance then -- Cancel Magic or Ninjutsu If You Are Silenced or Out of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Silenced or Out of Casting Range]')
			return
		else
			if spell.type == "SummonerPact" then						
				if Avatars:contains(spell.english) or Spirits:contains(spell.english) then
					if Cities:contains(world.area) then
						cancel_spell()
						add_to_chat(123,'Unable To Summon Pacts In Town')
						return
					else
						equip(sets.Precast.FastCast)
					end	
				end
				if spell.english:contains("Spirit") then
					local list={Dark="Dark Spirit",Water="Water Spirit",Earth="Earth Spirit",Ice="Ice Spirit",Fire="Fire Spirit",Wind="Air Spirit",Lightning="Thunder Spirit",Light="Light Spirit"}
					if spell.english ~= list[world.day_element] then				
						cancel_spell()
						send_command('@input /ma "'..list[world.day_element]..'" <me>')
						return
					end
				end
			elseif spell.english:startswith('Cur') and spell.english ~= "Cursna" then
				equip(sets.Precast.Cure)
			elseif spell.english == 'Utsusemi: Ni' then
				if buffactive['Copy Image (3)'] then
					cancel_spell()
					add_to_chat(123, spell.name .. ' Canceled: [3 Images]')
					return
				else
					equip(sets.Precast.FastCast)
				end
			elseif sets.Precast[spell.skill] then
				equip(sets.Precast[spell.skill])			
			else
				equip(sets.Precast.FastCast)
			end
		end
	elseif spell.type == "WeaponSkill" then
		if player.status ~= 'Engaged' and spell.english ~= "Myrkr" and spell.english ~= "Starlight" and spell.english ~= "Vidohunir" then -- Cancel WS If You Are Not Engaged. Can Delete It If You Don't Need It --
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Disengaged]')
			return
		else
			if sets.WS[spell.english] then
				equip(sets.WS[spell.english])
			end
		end
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
			equip(sets.JA[spell.english])
		end
	elseif Lag_Mode == 'ON' and spell.type:startswith('BloodPact') then
		if spell.english == 'Perfect Defense' then
			equip(sets.Midcast.Pet.BloodPactWard)
		elseif spell.type == 'BloodPactWard' then
			if DebuffBloodPactWard:contains(spell.english) then
				equip(sets.Midcast.Pet.DebuffBloodPactWard)
			elseif sets.Midcast.Pet[spell.english] then
				equip(sets.Midcast.Pet[spell.english])
			else
				equip(sets.Midcast.Pet.BloodPactWard)
			end
		elseif spell.type == 'BloodPactRage' then
			if spell.english == 'Flaming Crush' then
				equip(sets.Midcast.Pet['Flaming Crush'][AccArray[AccIndex]])
			elseif Magical_RagePacts:contains(spell.english) then
				equip(sets.Midcast.Pet.Magical_RagePacts[AccArray[AccIndex]])
			elseif Magical_TP_RagePacts:contains(spell.english) then
				equip(sets.Midcast.Pet.Magical_TP_RagePacts[AccArray[AccIndex]])
			else
				if buffactive["Aftermath: Lv.3"] then
					equip(sets.Midcast.Pet.Physical_RagePacts[AccArray[AccIndex]].AM)
				else
					equip(sets.Midcast.Pet.Physical_RagePacts[AccArray[AccIndex]])
				end	
			end	
			if pet.tp < 1499 and Magical_TP_RagePacts:contains(spell.english) then
				equip(sets.Midcast.Enticers)
			end					
		end				
	elseif spell.type:startswith('BloodPact') then
		equip(sets.Precast.BloodPact)
	elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
	end
	if sets.Precast[spell.element] and Elemental_Staff == 'ON' then
		equip(sets.Precast[spell.element])
	end
end

function midcast(spell,action)
	equipSet = {}
	if pet_midaction() then
		return
	elseif spell.action_type == 'Magic' then
		equipSet = sets.Midcast
		if equipSet[spell.english] then
			equipSet = equipSet[spell.english]
		elseif spell.english:startswith('Cur') and spell.english ~= "Cursna" then
			if spell.english:startswith('Cure') then
				equipSet = equipSet.Cure
			elseif spell.english:startswith('Cura') then
				equipSet = equipSet.Curaga
			end
			if world.day_element == spell.element or world.weather_element == spell.element then
				equipSet = set_combine(equipSet,{back="Twilight Cape",waist="Hachirin-no-Obi"})
			end
		elseif spell.english == "Stoneskin" then
			if buffactive.Stoneskin then
				send_command('@wait 2.8;cancel stoneskin')
			end
			equipSet = equipSet.Stoneskin
		elseif spell.english == "Sneak" then
			if spell.target.name == player.name and buffactive['Sneak'] then
				send_command('cancel sneak')
			end
			equipSet = equipSet.Haste
		elseif spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then
				send_command('@wait 1.7;cancel Copy Image*')
			end
			equipSet = equipSet.Haste
		elseif spell.english == 'Monomi: Ichi' then
			if buffactive['Sneak'] then
				send_command('@wait 1.7;cancel sneak')
			end
			equipSet = equipSet.Haste
		elseif equipSet[spell.skill] then
			equipSet = equipSet[spell.skill]
		end
	elseif equipSet[spell.english] then
		equipSet = equipSet[spell.english]
	end
	equip(equipSet)
end

function aftercast(spell,action)
	if pet_midaction() then
		return
	elseif not spell.type:startswith('BloodPact') then
		status_change(player.status)
	end
end

function status_change(new,old)
	check_equip_lock()
	if Armor == 'PDT' then
		equip(sets.PDT)
	elseif new == 'Engaged' then
		equip(sets.Melee)		
	elseif pet.isvalid then
		if SpiritPacts:contains(pet.name) then
			equip(sets.Spirits)
		elseif sets.Avatars[pet.name] then
				equip(sets.Avatars[pet.name])			
		elseif buffactive["Avatar's Favor"] then
			equip(sets.Favor)
		else
			equip(sets.Avatars)
			if sets.Avatars[pet.name] then
				equip(sets.Avatars[pet.name])
			end
		end
		if Kiting == 'ON' then
			equip(sets.Kiting)
		end
		if Pet_Mode == 'Melee' and buffactive["Avatar's Favor"] then
			equip(sets.Favor.Melee)
		end
		if Pet_Mode == 'Regen' and buffactive["Avatar's Favor"] then
			equip(sets.Favor.Regen)
		end			
		if Pet_Mode == 'Tank' and buffactive["Avatar's Favor"] then
			equip(sets.Favor.Tank)
		end		
	elseif buffactive["Sublimation: Activated"] then
		equip(sets.Sublimation)
		if Kiting == 'ON' then
			equip(sets.Kiting)
		end

	elseif new == 'Idle' then
		equipSet = sets.Idle
		if equipSet[IdleArray[IdleIndex]] then
			equipSet = equipSet[IdleArray[IdleIndex]]
		end
		if buffactive['Reive Mark'] then -- Equip Arciela's Grace +1 During Reive --
			equipSet = set_combine(equipSet,sets.Reive)
		end
		equip(equipSet)
	elseif new == 'Resting' then
		equip(sets.Resting)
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
	elseif buff == 'weakness' then -- Weakness Timer --
		if gain then
			send_command('timers create "Weakness" 300 up')
		else
			send_command('timers delete "Weakness"')
		end
	end
	if not midaction() and not pet_midaction() then
		status_change(player.status)
	end
end

function pet_midcast(spell)
	if spell.english == 'Perfect Defense' then
		equip(sets.Midcast.Pet.BloodPactWard)
	elseif spell.type == 'BloodPactWard' then
		if DebuffBloodPactWard:contains(spell.english) then
			equip(sets.Midcast.Pet.DebuffBloodPactWard)
		elseif sets.Midcast.Pet[spell.english] then
			equip(sets.Midcast.Pet[spell.english])
		else
			equip(sets.Midcast.Pet.BloodPactWard)
		end
	elseif spell.type == 'BloodPactRage' then
		if spell.english == 'Flaming Crush' then
			equip(sets.Midcast.Pet['Flaming Crush'][AccArray[AccIndex]])
		elseif Magical_RagePacts:contains(spell.english) then
			equip(sets.Midcast.Pet.Magical_RagePacts[AccArray[AccIndex]])
		elseif Magical_TP_RagePacts:contains(spell.english) then
			equip(sets.Midcast.Pet.Magical_TP_RagePacts[AccArray[AccIndex]])
		else
			if buffactive["Aftermath: Lv.3"] then
				equip(sets.Midcast.Pet.Physical_RagePacts[AccArray[AccIndex]].AM)
			else
				equip(sets.Midcast.Pet.Physical_RagePacts[AccArray[AccIndex]])
			end	
		end
	end
	if pet.tp < 1499 and Magical_TP_RagePacts:contains(spell.english) then
		equip(sets.Midcast.Enticers)
	end	
end

function pet_aftercast(spell)
	if not spell.interrupted and message == 'ON' then
		if spell.english == "Ecliptic Howl" then
			if world.moon_pct > 89 then
				send_command('input /p [Ecliptic Howl] ACC +25 | EVA +1')
			elseif world.moon_pct > 74 then
				send_command('input /p [Ecliptic Howl] ACC +21 | EVA +5')
			elseif world.moon_pct > 59 then
				send_command('input /p [Ecliptic Howl] ACC +17 | EVA +9')
			elseif world.moon_pct > 39 then
				send_command('input /p [Ecliptic Howl] ACC +13 | EVA +13')
			elseif world.moon_pct > 24 then
				send_command('input /p [Ecliptic Howl] ACC +9 | EVA +17')
			elseif world.moon_pct > 9 then
				send_command('input /p [Ecliptic Howl] ACC +5 | EVA +21')
			else
				send_command('input /p [Ecliptic Howl] ACC +1 | EVA +25')
			end
		elseif spell.english == "Ecliptic Growl" then
			if world.moon_pct > 89 then
				send_command('input /p [Ecliptic Growl] STR/DEX/VIT 7 | INT/MND/CHR/AGI 1')
			elseif world.moon_pct > 74 then
				send_command('input /p [Ecliptic Growl] STR/DEX/VIT 6 | INT/MND/CHR/AGI 2')
			elseif world.moon_pct > 59 then
				send_command('input /p [Ecliptic Growl] STR/DEX/VIT 5 | INT/MND/CHR/AGI 3')
			elseif world.moon_pct > 39 then
				send_command('input /p [Ecliptic Growl] STR/DEX/VIT 4 | INT/MND/CHR/AGI 4')
			elseif world.moon_pct > 24 then
				send_command('input /p [Ecliptic Growl] STR/DEX/VIT 3 | INT/MND/CHR/AGI 5')
			elseif world.moon_pct > 9 then
				send_command('input /p [Ecliptic Growl] STR/DEX/VIT 2 | INT/MND/CHR/AGI 6')
			else
				send_command('input /p [Ecliptic Growl] STR/DEX/VIT 1 | INT/MND/CHR/AGI 7')
			end   
		elseif spell.english == "Lunar Cry" then
			if world.moon_pct > 89 then
				send_command('input /p [Lunar Cry] Enemy ACC -31 | Enemy EVA -1')
			elseif world.moon_pct > 74 then
				send_command('input /p [Lunar Cry] Enemy ACC -26 | Enemy EVA -6')
			elseif world.moon_pct > 59 then
				send_command('input /p [Lunar Cry] Enemy ACC -21 | Enemy EVA -11')
			elseif world.moon_pct > 39 then
				send_command('input /p [Lunar Cry] Enemy ACC -16 | Enemy EVA -16')
			elseif world.moon_pct > 24 then
				send_command('input /p [Lunar Cry] Enemy ACC -11 | Enemy EVA -21')
			elseif world.moon_pct > 9 then
				send_command('input /p [Lunar Cry] Enemy ACC -6 | Enemy EVA -26')
			else
				send_command('input /p [Lunar Cry] Enemy ACC -1 | Enemy EVA -31')
			end
		elseif spell.english == "Dream Shroud" then
			if world.time <= (0*60) or world.time >= (1*60) then
				send_command('input /p [Dream Shroud] MAB +13 | MDB +1')
			elseif (world.time <= (1*60) or world.time >= (2*60)) or (world.time <= (23*60) or world.time >= (0*60)) then
				send_command('input /p [Dream Shroud] MAB +12 | MDB +2')
			elseif (world.time <= (2*60) or world.time >= (3*60)) or (world.time <= (22*60) or world.time >= (23*60)) then
				send_command('input /p [Dream Shroud] MAB +11 | MDB +3')
			elseif (world.time <= (3*60) or world.time >= (4*60)) or (world.time <= (21*60) or world.time >= (22*60)) then
				send_command('input /p [Dream Shroud] MAB +10 | MDB +4')
			elseif (world.time <= (4*60) or world.time >= (5*60)) or (world.time <= (20*60) or world.time >= (21*60)) then
				send_command('input /p [Dream Shroud] MAB +9 | MDB +5')
			elseif (world.time <= (5*60) or world.time >= (6*60)) or (world.time <= (19*60) or world.time >= (20*60)) then
				send_command('input /p [Dream Shroud] MAB +8 | MDB +6')
			elseif (world.time <= (6*60) or world.time >= (7*60)) or (world.time <= (18*60) or world.time >= (19*60)) then
				send_command('input /p [Dream Shroud] MAB +7 | MDB +7')
			elseif (world.time <= (7*60) or world.time >= (8*60)) or (world.time <= (17*60) or world.time >= (18*60)) then
				send_command('input /p [Dream Shroud] MAB +6 | MDB +8')
			elseif (world.time <= (8*60) or world.time >= (9*60)) or (world.time <= (16*60) or world.time >= (17*60)) then
				send_command('input /p [Dream Shroud] MAB +5 | MDB +9')
			elseif (world.time <= (9*60) or world.time >= (10*60)) or (world.time <= (15*60) or world.time >= (16*60)) then
				send_command('input /p [Dream Shroud] MAB +4 | MDB +10')
			elseif (world.time <= (10*60) or world.time >= (11*60)) or (world.time <= (14*60) or world.time >= (15*60)) then
				send_command('input /p [Dream Shroud] MAB +3 | MDB +11')
			elseif (world.time <= (11*60) or world.time >= (12*60)) or (world.time <= (13*60) or world.time >= (14*60)) then
				send_command('input /p [Dream Shroud] MAB +2 | MDB +12')
			elseif world.time <= (12*60) or world.time >= (13*60) then
				send_command('input /p [Dream Shroud] MAB +1 | MDB +13')
			end
		elseif spell.english == "Sleepga" then
			send_command('wait 30;input /echo Sleep Effect: [WEARING OFF IN 30 SEC.];wait 15;input /echo Sleep Effect: [WEARING OFF IN 15 SEC.];wait 10;input /echo Sleep Effect: [WEARING OFF IN 5 SEC.]')
		end
	end
	status_change(player.status)
end

function pet_change(pet,gain)
	status_change(player.status)
end

-- In Game: //gs c (command), Macro: /console gs c (command), Bind: gs c (command) --
function self_command(command)
	if command == 'C1' then -- BloodPact Accuracy Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		add_to_chat(158,'BloodPact Accuracy Level: '..AccArray[AccIndex])
		status_change(player.status)
	elseif command == 'C2' then -- Kiting Toggle --
		if Kiting == 'ON' then
			Kiting = 'OFF'
			add_to_chat(123,'Kiting Set: [Unlocked]')
		else
			Kiting = 'ON'
			add_to_chat(158,'Kiting Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'C5' then -- Auto Update Gear Toggle --
		status_change(player.status)
		add_to_chat(158,'Auto Update Gear')
	elseif command == 'C7' then
		if Armor == 'PDT' then -- PDT Toggle --
			Armor = 'None'
			add_to_chat(123,'PDT Set: [Unlocked]')
		else
			Armor = 'PDT'
			add_to_chat(158,'PDT Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'petmode' then
		if Pet_Mode == 'None' then -- Pet Mode Toggle --
			Pet_Mode = 'Melee'
			add_to_chat(158,'Pet Mode: [Melee]')
		elseif Pet_Mode == 'Melee' then
			Pet_Mode = 'Regen'
			add_to_chat(158,'Pet Mode: [Regen]')
		elseif Pet_Mode == 'Regen' then
			Pet_Mode = 'Tank'
			add_to_chat(158,'Pet Mode: [Tank]')			
		elseif Pet_Mode == 'Tank' then
			Pet_Mode = 'None'
			add_to_chat(123,'Pet Mode: [Idle]')
		end
		status_change(player.status)		
	elseif command == 'C17' then -- Lock Main Weapon Toggle --
		if Lock_Main == 'ON' then
			Lock_Main = 'OFF'
			add_to_chat(123,'Main Weapon: [Unlocked]')
		else
			Lock_Main = 'ON'
			add_to_chat(158,'Main Weapon: [Locked]')
		end
		status_change(player.status)
	elseif command == 'C9' then -- Message Toggle --
		if message == 'ON' then
			message = 'OFF'
			add_to_chat(123,'Message: [OFF]')
		else
			message = 'ON'
			add_to_chat(158,'Message: [ON]')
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
	elseif command == 'lag' then -- Lag Mode Toffle Toggle --
		if Lag_Mode == 'ON' then
			Lag_Mode = 'OFF'
			add_to_chat(123,'Lag Mode: [OFF]')
		else
			Lag_Mode = 'ON'
			add_to_chat(158,'Lag Mode: [ON]')
		end
		status_change(player.status)		
	elseif command == 'C8' then -- Distance Toggle --
		if player.target.distance then
			target_distance = math.floor(player.target.distance*10)/10
			add_to_chat(158,'Distance: '..target_distance)
		else
			add_to_chat(123,'No Target Selected')
		end
	elseif command == 'C6' then -- Idle Toggle --
		IdleIndex = (IdleIndex % #IdleArray) + 1
		add_to_chat(158,'Idle Set: '..IdleArray[IdleIndex])
		status_change(player.status)
	elseif command:match('^SC%d$') then
		send_command('//' .. sc_map[command])
	end
end

function check_equip_lock() -- Lock Equipment Here --
	if player.equipment.left_ring == "Warp Ring" or player.equipment.left_ring == "Capacity Ring" or player.equipment.right_ring == "Warp Ring" or player.equipment.right_ring == "Capacity Ring" then
		disable('ring1','ring2')
	elseif player.equipment.back == "Mecisto. Mantle" or player.equipment.back == "Aptitude Mantle +1" or player.equipment.back == "Aptitude Mantle" then
		disable('back')
	elseif Lock_Main == 'ON' then
		disable('main','sub')
	else
		enable('main','sub','ring1','ring2','back')
	end
end

function actualCost(originalCost)
	if buffactive["Penury"] then
		return originalCost*.5
	elseif buffactive["Light Arts"] then
		return originalCost*.9
	else
		return originalCost
	end
end

function degrade_spell(spell,degrade_array)
	spell_index = table.find(degrade_array,spell.name)
	if spell_index > 1 then
		new_spell = degrade_array[spell_index - 1]
		change_spell(new_spell,spell.target.raw)
		add_to_chat(8,spell.name..' Canceled: ['..player.mp..'/'..player.max_mp..'MP::'..player.mpp..'%] Casting '..new_spell..' instead.')
	end
end

function change_spell(spell_name,target)
	cancel_spell()
	send_command('//'..spell_name..' '..target)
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

-- Custom macro pages by Avatar casting:

function avatar_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WHM' then
		set_macro_page(3, 7)
	elseif player.sub_job == 'RDM' then
		set_macro_page(3, 7)
	elseif player.sub_job == 'SCH' then
		set_macro_page(3, 7)
	else
		set_macro_page(1, 7)
	end
end


function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WHM' then
		set_macro_page(3, 7)
	elseif player.sub_job == 'RDM' then
		set_macro_page(3, 7)
	elseif player.sub_job == 'SCH' then
		set_macro_page(3, 7)
	else
		set_macro_page(1, 7)
	end
end