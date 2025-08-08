function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For Magic. Default ACC Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below --
	IdleIndex = 1
	IdleArray = {"Movement","Refresh","DT","Death"} -- Default Idle Set Is Movement --
	Armor = 'None'
	StunIndex = 0
	Lock_Main = 'OFF' -- Set Default Lock Main Weapon ON or OFF Here --
	Obi = 'ON' -- Turn Default Obi ON or OFF Here --
	MP_Recovery_Nukes = 'OFF' -- Controls locking of AF2/3 Body for MP recovery w/ Elemtental and Spell Array --	
	LowNuke = 'ON' -- Set Default Low Tier Nuke ON or OFF Here --
	MB = 'OFF' -- Set Default MB ON or OFF Here --
	Auto_AM = 'OFF' -- Set Default for Auto-AM control --	
	Death_Mode = 'OFF' -- Configure MP Preservation accross sets for Death spam.
	Elemental_Staff = 'OFF' -- Set Default Precast Elemental Staff ON or OFF Here --
	target_distance = 5 -- Set Default Distance Here --
	AM2_Mode = 'OFF'
	Occult_Acumen = 'OFF'
	DT_Mode = 'OFF'
	select_default_macro_book() -- Change Default Macro Book At The End --
	
	send_command('wait 6;input /lockstyleset 10')	
	-- Init Settings --
	send_command('wait 1; exec shypar_settings.txt')
	send_command('wait 1; exec command_aliases.txt')	

	send_command('bind f12 gs c idle') -- AM2/Idle Toggle	
	send_command('bind f11 gs c mb') -- MB Toggle	
	send_command('bind f10 gs c recovery') -- Recovery Toggle
	send_command('bind f9 gs c occult') -- Occult Toggle	

	Low_Tier_Spells = S{
			'Fire','Aero','Water','Blizzard','Stone','Thunder','Fire II','Aero II','Water II',
			'Blizzard II','Stone II','Thunder II'}

	Non_Obi_Spells = S{
			'Burn','Choke','Drown','Frost','Rasp','Shock','Impact','Anemohelix','Cryohelix',
			'Geohelix','Hydrohelix','Ionohelix','Luminohelix','Noctohelix','Pyrohelix'}
			
	EleDebuffs = S{
			'Burn','Choke','Drown','Frost','Rasp','Shock'}	
			
	MP_Recovery_Spells = S{
			'Firaja'}	

	Elemental_WS_List = S{
			'Vidohunir','Earth Crusher','Cataclysm'}				

	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II"} -- Curaga Degradation --
	sc_map = {SC1 = "Stun", SC2 = "ThunderVI", SC3 = "BlizzardVI"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {   
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Wicce Petasos +3",
		body="Wicce Coat +3",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Assid. Pants +1",
		feet="Herald's Gaiters",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Store TP"+10','Phys. dmg. taken-10%',}},
			}
	
	sets.Idle.Movement = set_combine(sets.Idle,{feet="Herald's Gaiters"})
	
	-- Idle Sets --
	sets.Idle.Refresh = {   
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Befouled Crown",
		body="Wicce Coat +3",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Assid. Pants +1",
		feet="Herald's Gaiters",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}
			
	sets.Idle.DT = {   
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Wicce Petasos +3",
		body="Wicce Coat +3",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Assid. Pants +1",
		feet="Wicce Sabots +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Eabani Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Store TP"+10','Phys. dmg. taken-10%',}},
			}			
	
	sets.Idle.Death = set_combine(sets.Idle,{
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Wicce Coat +3",
		hands="Spae. Gloves +3",
		legs="Spae. Tonban +3",
		feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		neck="Sanctity Necklace",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Mephitas's Ring +1",
		right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			})	
			
	sets.Idle.DeathMode = set_combine(sets.Idle,{
		main={ name="Hvergelmir", augments={'Path: A',}},
		sub="Khonsu",		
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Wicce Coat +3",
		hands="Spae. Gloves +3",
		legs="Spae. Tonban +3",
		feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		neck="Sanctity Necklace",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Mephitas's Ring +1",
		right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			})				
	
	sets.Resting = set_combine(sets.Idle.Movement,{})

	-- PDT Set --
	sets.PDT = {}

	-- Sublimation Set --
	sets.Sublimation = {
		ammo="Staunch Tathlum +1",
		head="Befouled Crown",
		body="Wicce Coat +3",
		hands="Volte Gloves",
		legs="Assid. Pants +1",
		feet="Herald's Gaiters",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Eabani Earring",
		right_ear="Etiolation Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}

	sets.Precast = {}

	-- Fastcast Set (empty = To Fix Club/Staff Issue) --
	sets.Precast.FastCast = {
		ammo="Impatiens",
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Zendik Robe",
	    hands="Agwu's Gages",
		legs="Agwu's Slops",
		feet={ name="Merlinic Crackows", augments={'"Fast Cast"+7','MND+7','Mag. Acc.+10',}},
		neck="Voltsurge Torque",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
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

	-- Precast Stoneskin
	sets.Precast.Stoneskin = set_combine(sets.Precast.FastCast,{})

	-- Precast Enhancing Magic
	sets.Precast['Enhancing Magic'] = set_combine(sets.Precast.FastCast,{})

	-- Precast Elemental Magic
	sets.Precast['Elemental Magic'] = set_combine(sets.Precast.FastCast,{
		ammo="Staunch Tathlum +1",
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Shamash Robe",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Agwu's Slops",
		feet="Wicce Sabots +3",
		neck="Voltsurge Torque",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring="Prolix Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			})
			
	sets.Precast['Elemental Magic'].DeathMode = set_combine(sets.Precast.FastCast,{
		main={ name="Hvergelmir", augments={'Path: A',}},
		sub="Khonsu",		
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Wicce Coat +3",
		hands="Spae. Gloves +3",
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		neck="Sanctity Necklace",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Mephitas's Ring +1",
		right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			})

	sets.Precast['Elemental Magic'].DT = set_combine(sets.Precast.FastCast,{	
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Wicce Coat +3",
		hands="Spae. Gloves +3",
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		neck="Sanctity Necklace",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Mephitas's Ring +1",
		right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			})				

	-- Dark Elemental Magic
	sets.Precast['Dark Magic'] = set_combine(sets.Precast.FastCast,{})

	sets.Precast['Dark Magic'].DeathMode = set_combine(sets.Precast.FastCast,{
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Wicce Coat +3",
		hands="Spae. Gloves +3",
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		neck="Voltsurge Torque",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Mephitas's Ring +1",
		right_ring="Prolix Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			})					

	-- Precast Cure Set --
	sets.Precast.Cure = set_combine(sets.Precast.FastCast,{})

	-- Midcast Base Set --
	sets.Midcast = {}

	-- Haste Set --
	sets.Midcast.Haste = set_combine(sets.Precast.FastCast,{0
		ammo="Staunch Tathlum +1",
		head={ name="Telchine Cap", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',}},
		feet={ name="Telchine Pigaches", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			})

	-- Cure Set --
	sets.Midcast.Cure = {
		ammo="Esper Stone +1",
		head={ name="Vanya Hood", augments={'MP+50','"Cure" potency +7%','Enmity-6',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Telchine Gloves", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		legs={ name="Vanya Slops", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Pythia Sash +1",
		left_ear="Meili Earring",
		right_ear="Mendi. Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back="Solemnity Cape"
			}

	-- Curaga Set --
	sets.Midcast.Curaga = {
		ammo="Esper Stone +1",
		head={ name="Vanya Hood", augments={'MP+50','"Cure" potency +7%','Enmity-6',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Telchine Gloves", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		legs={ name="Vanya Slops", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Pythia Sash +1",
		left_ear="Meili Earring",
		right_ear="Mendi. Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back="Solemnity Cape"
			}	

	-- Enhancing Magic Set --
	sets.Midcast['Enhancing Magic'] = {
		ammo="Staunch Tathlum +1",
		head="Umuthi Hat",
		body={ name="Telchine Chas.", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		legs="Shedir Seraweels",
		feet={ name="Telchine Pigaches", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',}},
		neck="Incanter's Torque",
		waist="Olympus Sash",
		left_ear="Mimir Earring",
		right_ear="Andoaa Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Fi Follet Cape +1"
			}

	-- Stoneskin Set --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast.Haste,{ear2="Earthcry Earring", neck="Nodens Gorget", legs="Shedir Seraweels", waist="Siegel Sash"})
	
	sets.Midcast.Refresh = set_combine(sets.Midcast.Haste,{head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},back="Grapevine Cape"})

	-- Aquaveil Set --
	sets.Midcast.Aquaveil = set_combine(sets.Midcast.Haste,{head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}}, waist="Emphatikos Rope", legs="Shedir Seraweels", hands="Regal Cuffs"})		

	-- Dark Magic Sets --
	sets.Midcast['Dark Magic'] = {
		ammo="Pemphredo Tathlum",
		head="Wicce Petasos +3",
		body="Shango Robe",
		hands={ name="Arch. Gloves +3", augments={'Increases Elemental Magic accuracy',}},
		legs="Spae. Tonban +3",
		feet="Spae. Sabots +3",
		neck="Erra Pendant",
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Mani Earring",
		right_ear="Malignance Earring",
		left_ring="Evanescence Ring",
		right_ring="Stikini Ring +1",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			}
			
	sets.Midcast['Dark Magic'].MidACC = set_combine(sets.Midcast['Dark Magic'],{})
	sets.Midcast['Dark Magic'].HighACC = set_combine(sets.Midcast['Dark Magic'].MidACC,{})	
	sets.Midcast['Dark Magic'].DT = set_combine(sets.Midcast['Dark Magic'],{})	
	
	sets.Midcast.Drain = set_combine(sets.Midcast['Dark Magic'],{
		ammo="Pemphredo Tathlum",
		head={ name="Merlinic Hood", augments={'Mag. Acc.+24','"Drain" and "Aspir" potency +10',}},
		body={ name="Merlinic Jubbah", augments={'Mag. Acc.+23','"Drain" and "Aspir" potency +10','"Mag.Atk.Bns."+4',}},
		hands={ name="Merlinic Dastanas", augments={'Mag. Acc.+13 "Mag.Atk.Bns."+13','"Drain" and "Aspir" potency +10','Mag. Acc.+11','"Mag.Atk.Bns."+4',}},
		legs="Spae. Tonban +3",
		feet={ name="Agwu's Pigaches", augments={'Path: A',}},
		neck="Erra Pendant",
		waist="Fucho-no-Obi",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Evanescence Ring",
		right_ring="Archon Ring",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			})		
	
	sets.Midcast.Aspir = set_combine(sets.Midcast['Dark Magic'],{
		ammo="Pemphredo Tathlum",
		head={ name="Merlinic Hood", augments={'Mag. Acc.+24','"Drain" and "Aspir" potency +10',}},
		body={ name="Merlinic Jubbah", augments={'Mag. Acc.+23','"Drain" and "Aspir" potency +10','"Mag.Atk.Bns."+4',}},
		hands={ name="Merlinic Dastanas", augments={'Mag. Acc.+13 "Mag.Atk.Bns."+13','"Drain" and "Aspir" potency +10','Mag. Acc.+11','"Mag.Atk.Bns."+4',}},
		legs="Spae. Tonban +3",
		feet={ name="Agwu's Pigaches", augments={'Path: A',}},
		neck="Erra Pendant",
		waist="Fucho-no-Obi",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Evanescence Ring",
		right_ring="Archon Ring",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			})	

	sets.Midcast.Aspir.DeathMode = set_combine(sets.Midcast['Dark Magic'],{
		main={ name="Hvergelmir", augments={'Path: A',}},
		sub="Khonsu",		
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Spaekona's Coat +3",
		hands="Spae. Gloves +3",
		legs="Spae. Tonban +3",
		feet={ name="Agwu's Pigaches", augments={'Path: A',}},
		neck="Erra Pendant",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Barkaro. Earring",
		left_ring="Evanescence Ring",
		right_ring="Archon Ring",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			})	

	sets.Midcast.Aspir.DT = set_combine(sets.Midcast['Dark Magic'],{
		main={ name="Hvergelmir", augments={'Path: A',}},
		sub="Khonsu",		
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Spaekona's Coat +3",
		hands="Spae. Gloves +3",
		legs="Spae. Tonban +3",
		feet={ name="Agwu's Pigaches", augments={'Path: A',}},
		neck="Erra Pendant",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Barkaro. Earring",
		left_ring="Evanescence Ring",
		right_ring="Archon Ring",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			})			
	
	sets.Midcast['Aspir II'] = set_combine(sets.Midcast.Aspir,{})		
	sets.Midcast['Aspir II'].DeathMode = set_combine(sets.Midcast.Aspir.DeathMode,{})	
	sets.Midcast['Aspir II'].DT = set_combine(sets.Midcast.Aspir.DT,{})
	
	sets.Midcast['Aspir III'] = set_combine(sets.Midcast.Aspir,{})		
	sets.Midcast['Aspir III'].DeathMode = set_combine(sets.Midcast.Aspir.DeathMode,{})	
	sets.Midcast['Aspir III'].DT = set_combine(sets.Midcast.Aspir.DT,{})		
	
	-- Stun Sets --
	sets.Midcast.Stun = set_combine(sets.Midcast['Dark Magic'],{
		ammo="Pemphredo Tathlum",
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Agwu's Robe",
		hands={ name="Agwu's Gages", augments={'Path: A',}},
		legs="Agwu's Slops",
		feet={ name="Agwu's Pigaches", augments={'Path: A',}},
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Lehko's Ring",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			})
	
	sets.Midcast.Stun.MidACC = set_combine(sets.Midcast.Stun,{})	
	sets.Midcast.Stun.HighACC = set_combine(sets.Midcast.Stun.MidACC,{})
	sets.Midcast.Stun.DT = set_combine(sets.Midcast.Stun,{})	

	-- Low Tier Set --
	sets.LowNuke = {
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Wicce Petasos +3",
		body="Wicce Coat +3",
		hands="Wicce Gloves +3",
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck="Saevus Pendant +1",
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Crematio Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
			}

	-- MB Sets --
	sets.MB = {
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Ea Hat +1",
		body="Wicce Coat +3",
		hands={ name="Agwu's Gages", augments={'Path: A',}},
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
			}
			
	-- MB Sets --
	sets.MB.DT = set_combine(sets.MB,{})			
			
	sets.MB.Recovery = {
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Ea Hat +1",
		body="Spaekona's Coat +3",
		hands={ name="Agwu's Gages", augments={'Path: A',}},
		legs="Wicce Chausses +3",
		feet="Agwu's Pigaches",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
			}	
			
	sets.MB.Recovery.DT = set_combine(sets.MB.Recovery,{})			

	--  Death Set --
	sets.Midcast.Death = {
		ammo="Hasty Pinion +1",
		head="Wicce Petasos +3",
		body="Wicce Coat +3",
		hands="Wicce Gloves +3",
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck="Saevus Pendant +1",
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Crematio Earring",
		left_ring="Archon Ring",
		right_ring="Lehko's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}		

	--  Death MB Set --
	sets.Midcast.Death.MB = {
		main={ name="Hvergelmir", augments={'Path: A',}},
		sub="Khonsu",	
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Pixie Hairpin +1",
		body="Wicce Coat +3",
		hands={ name="Agwu's Gages", augments={'Path: A',}},
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Archon Ring",
		right_ring="Lehko's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}	

	--  Comet Set --
	sets.Midcast.Comet = {
		main={ name="Laevateinn", augments={'Path: A',}},
		sub="Khonsu",
		ammo="Sroda Tathlum",
		head="Pixie Hairpin +1",
		body="Wicce Coat +3",
		hands="Wicce Gloves +3",
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist="Hachirin-no-Obi",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Archon Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
			}		

	--  Comet MB Set --
	sets.Midcast.Comet.MB = {
		main={ name="Laevateinn", augments={'Path: A',}},
		sub="Khonsu",	
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Pixie Hairpin +1",
		body="Wicce Coat +3",
		hands={ name="Agwu's Gages", augments={'Path: A',}},
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Barkaro. Earring",
		left_ring="Archon Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
			}	

	--  Klimaform Set --
	sets.Midcast.Klimaform = {
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Wicce Petasos +3",
		body="Wicce Coat +3",
		hands="Spae. Gloves +3",
		legs="Spae. Tonban +3",
		feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		neck="Sanctity Necklace",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Janniston Ring",
		right_ring="Lebeche Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}	
					
	-- Elemental Sets --
	sets.Midcast['Elemental Magic'] = {
		ammo="Sroda Tathlum",
		head="Wicce Petasos +3",
		body="Wicce Coat +3",
		hands="Wicce Gloves +3",
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
			}
		
	sets.Midcast['Elemental Magic'].MidACC = set_combine(sets.Midcast['Elemental Magic'],{})	
	sets.Midcast['Elemental Magic'].HighACC = set_combine(sets.Midcast['Elemental Magic'].MidACC,{})
	sets.Midcast['Elemental Magic'].DT = set_combine(sets.Midcast['Elemental Magic'],{})	

	-- Set to hold AF2/3 Body only for MP_Recovery_Nukes rules
	sets.Midcast.Recovery = {body="Spaekona's Coat +3"}
	
	-- Empy Legs for JA spells
	sets.Midcast.JaSpell = {
		legs="Wicce Chausses +3",
		body="Spaekona's Coat +3"
		}
		
	-- Occult Acumen Tings
	sets.Midcast.OccultAcumen = {
		ammo="Seraphic Ampulla",
		head={ name="Merlinic Hood", augments={'"Occult Acumen"+11','Mag. Acc.+14','"Mag.Atk.Bns."+10',}},
		body="Spaekona's Coat +3",
		hands={ name="Merlinic Dastanas", augments={'"Mag.Atk.Bns."+4','"Occult Acumen"+11','CHR+1','Mag. Acc.+14',}},
		legs="Perdition Slops",
		feet={ name="Merlinic Crackows", augments={'"Mag.Atk.Bns."+10','"Occult Acumen"+11','INT+2','Mag. Acc.+11',}},
		neck="Lissome Necklace",
		waist="Oneiros Rope",
		left_ear="Telos Earring",
		right_ear="Dedition Earring",
		left_ring="Chirich Ring +1",
		right_ring="Lehko's Ring",
		back={ name="Taranus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Store TP"+10','Phys. dmg. taken-10%',}},	
			}
			
	sets.Midcast.ImpactOccultAcumen =  set_combine(sets.Midcast.OccultAcumen,{head="",body="Twilight Cloak"})			
		
	-- Enfeebling Sets --
	sets.Midcast['Enfeebling Magic'] = {
		ammo="Pemphredo Tathlum",
		head="Spae. Petasos +3",
		body="Spaekona's Coat +3",
		hands="Regal Cuffs",
		legs="Spae. Tonban +3",
		feet="Spae. Sabots +3",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Kishar Ring",
		right_ring="Stikini Ring +1",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			}
			
	sets.Midcast['Enfeebling Magic'].MidACC =  set_combine(sets.Midcast['Enfeebling Magic'],{})
	sets.Midcast['Enfeebling Magic'].HighACC = set_combine(sets.Midcast['Enfeebling Magic'].MidACC,{})

		-- Enfeebling Sets --
	sets.Midcast.EleDebuff = {
		ammo="Pemphredo Tathlum",
		head="Wicce Petasos +3",
		body="Spaekona's Coat +3",
		hands="Spae. Gloves +3",
		legs={ name="Arch. Tonban +3", augments={'Increases Elemental Magic debuff time and potency',}},
		feet={ name="Arch. Sabots +3", augments={'Increases Aspir absorption amount',}},
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			}
		
	sets.Midcast.EleDebuff.MidACC =  set_combine(sets.Midcast.EleDebuff,{})	
	sets.Midcast.EleDebuff.HighACC = set_combine(sets.Midcast.EleDebuff.MidACC,{})	
	sets.Midcast.EleDebuff.DT =  set_combine(sets.Midcast.EleDebuff,{})

	-- Impact Set --
	sets.Midcast.Impact = {
		ammo="Pemphredo Tathlum",
		body="Twilight Cloak",
		hands="Spae. Gloves +3",
		legs="Wicce Chausses +3",
		feet="Spae. Sabots +3",
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Aurist's Cape +1", augments={'Path: A',}},
			}

	-- Meteor Set --
	sets.Midcast.Meteor = {}

	-- Elemental Obi/Twilight Cape --
	sets.Obi = {}
	sets.Obi.Lightning = {waist="Hachirin-no-Obi"}
	sets.Obi.Water = {waist="Hachirin-no-Obi"}
	sets.Obi.Fire = {waist="Hachirin-no-Obi"}
	sets.Obi.Ice = {waist="Hachirin-no-Obi"}
	sets.Obi.Wind = {waist="Hachirin-no-Obi"}
	sets.Obi.Earth = {waist="Hachirin-no-Obi"}
	sets.Obi.Light = {waist="Korin Obi"}
	sets.Obi.Dark = {waist="Hachirin-no-Obi"}

	sets.JA = {}
	-- JA Sets --
	sets.JA.Manafont = {body="Arch. Coat +3"}
	
	sets.JA['Mana Wall'] = {feet="Wicce Sabots +3", back="Taranus's Cape"}

	-- Melee Set --
	sets.Melee = set_combine(sets.Midcast.Haste,{
		ammo="Hasty Pinion +1",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Gazu Bracelets +1", augments={'Path: A',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Lissome Necklace",
		waist="Olseni Belt",
		left_ear="Telos Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Taranus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})

	-- WS Base Set --
	sets.WS = {}
	
	sets.WS.Myrkr = {
		ammo="Psilomene",
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands="Spae. Gloves +3",
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet={ name="Psycloth Boots", augments={'MP+50','INT+7','"Conserve MP"+6',}},
		neck="Dualism Collar +1",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Moonshade Earring",
		right_ear="Nehalennia Earring",
		left_ring="Mephitas's Ring +1",
		right_ring="Mephitas's Ring",
		back="Bane Cape",
			}	

	sets.WS.Shattersoul = {	
		ammo="Hasty Pinion +1",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Rep. Plat. Medal",
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Mache Earring +1",
		left_ring="Rufescent Ring",
		right_ring="Shukuyu Ring",
		back={ name="Taranus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},	
			}
	
	sets.WS.Vidohunir = {	
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Pixie Hairpin +1",
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Wicce Chausses +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','Weapon skill damage +10%',}},
			}
			
	sets.WS.Cataclysm = {	
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head="Pixie Hairpin +1",
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs="Wicce Chausses +3",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','Weapon skill damage +10%',}},
			}	

	sets.WS["Earth Crusher"] = {	
		ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','Weapon skill damage +10%',}},
			}			
			
	sets.WS["Full Swing"] = {	
		ammo="Oshasha's Treatise",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Rep. Plat. Medal",
		waist="Prosilio Belt +1",
		left_ear={ name="Moonshade Earring", augments={'MP+25','TP Bonus +250',}},
		right_ear="Mache Earring +1",
		left_ring="Rufescent Ring",
		right_ring="Shukuyu Ring",
		back={ name="Taranus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}	

	sets.WS["Shell Crusher"] = {	
		ammo="Hasty Pinion +1",
		head="Wicce Petasos +3",
		body="Wicce Coat +3",
		hands="Wicce Gloves +3",
		legs="Wicce Chausses +3",
		feet="Wicce Sabots +3",
		neck="Sanctity Necklace",
		waist="Grunfeld Rope",
		left_ear="Telos Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Taranus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}				
	
	sets.WS["Gate of Tartarus"] = {
			}
	
	sets.WS["Spiral Hell"] = {
		ammo="Oshasha's Treatise",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Rep. Plat. Medal",
		waist="Prosilio Belt +1",
		left_ear="Moonshade Earring",
		right_ear="Kuwunga Earring",
		left_ring="Ifrit Ring +1",
		right_ring="Shukuyu Ring",
		back={ name="Taranus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},	
			}	

	-- Idle Reive Set --
	sets.Reive = {}
	
end

function pretarget(spell,action)
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' and Auto_AM == 'ON' then		
-- Mythic Auto-AM controls
		if Auto_AM == 'ON' then
			if spell.english == "Vidohunir" and not buffactive["Aftermath: Lv.3"] then
				if player.tp <3000 then
					cancel_spell()
					add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
					return
				end
			elseif spell.english == "Cataclysm" and not buffactive["Aftermath: Lv.3"] then
				if player.tp <3000 then
					cancel_spell()
					add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
					return
				elseif player.tp >2999 then
					cancel_spell()
					send_command('input /ws "Vidohunir" <t>')
				return					
				end	
			end
		end			
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' then
		if not (spell.english == 'Myrkr' or spell.english =='Starlight') and spell.target.distance > target_distance then -- Cancel WS If You Are Out Of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Out of Range]')
			return
		end	
		if player.tp <1000 then
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Not enough TP...]')
			return
		end
	elseif spell.english:ifind("Cure") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Cure_Spells)
	elseif spell.english:ifind("Curaga") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Curaga_Spells)
	elseif spell.english == "Meteor" and not buffactive['Elemental Seal'] then -- Auto Elemental Seal When You Use Meteor --
		cancel_spell()
		send_command('input /ja "Elemental Seal" <me>;wait 1.5;input /ma "Meteor" <t>')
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
	if spell.action_type == 'Magic' then
		if buffactive.silence or spell.target.distance > 16+target_distance then -- Cancel Magic or Ninjutsu If You Are Silenced or Out of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Silenced or Out of Casting Range]')
			return
		else
			if spell.english:startswith('Cur') and spell.english ~= "Cursna" then
				equip(sets.Precast.Cure)
			elseif spell.english == "Stoneskin" then
				equip(sets.Precast[spell.english])
			elseif spell.english == "Impact" then
				equip(set_combine(sets.Precast.FastCast,{body="Twilight Cloak"}))
			elseif DeathMode == 'ON' and (spell.skill == 'Elemental Magic' or spell.skill == 'Dark Magic') then
				equip(sets.Precast[spell.skill].DeathMode)
			elseif DT_Mode == 'ON' and (spell.skill == 'Elemental Magic' or spell.skill == 'Dark Magic') then
				equip(sets.Precast[spell.skill].DT)				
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
				if DT_Mode == 'ON' then
					equip(sets.Precast.FastCast.DT)
				else
					equip(sets.Precast.FastCast)
				end
			end
		end
	elseif spell.type == "WeaponSkill" then
		if player.status ~= 'Engaged' and spell.english ~= "Myrkr" and spell.english ~= "Starlight" and spell.english ~= "Vidohunir" and spell.english ~= "Shell Crusher" then -- Cancel WS If You Are Not Engaged. Can Delete It If You Don't Need It --
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Disengaged]')
			return
		else
			equipSet = sets.WS
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end		
			if Elemental_WS_List:contains(spell.english) then
				if world.day_element == spell.element or world.weather_element == spell.element then			
					equipSet = set_combine(equipSet,sets.Obi[spell.element])
				end
			end							
		end	
		equip(equipSet)
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
			equip(sets.JA[spell.english])
		end
	elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
	end
	if sets.Precast[spell.element] and Elemental_Staff == 'ON' then
		equip(sets.Precast[spell.element])
	end
	if StunIndex == 1 then
		equip(sets.Midcast.Stun)
	end
end

function midcast(spell,action)
	equipSet = {}
	if spell.action_type == 'Magic' then
		equipSet = sets.Midcast
		if spell.english:startswith('Cur') and spell.english ~= "Cursna" then
			if spell.english:startswith('Cure') then
				equipSet = equipSet.Cure
			elseif spell.english:startswith('Cura') then
				equipSet = equipSet.Curaga
			end
			if world.day_element == spell.element or world.weather_element == spell.element then
				equipSet = set_combine(equipSet,{back="Twilight Cape",waist="Hachirin-no-Obi"})
			end
		elseif spell.english:startswith('Banish') then
			equipSet = set_combine(equipSet.Haste,{ring1="Fenian Ring"})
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
		elseif spell.english == "Impact" then
			equipSet = set_combine(equipSet,sets.Midcast.Impact)
		elseif spell.english  == "Death" or spell.english == "Comet" then
			if MB == 'ON' then
				equipSet = equipSet[spell.english].MB
			else
				equipSet = equipSet[spell.english]
			end	
		elseif spell.english:startswith('Aspir') and DeathMode == 'ON' then
			equipSet = equipSet[spell.english].DeathMode
		elseif EleDebuffs:contains(spell.english) then
			equipSet = set_combine(equipSet,sets.Midcast.EleDebuff)					
		elseif Low_Tier_Spells:contains(spell.english) and LowNuke == 'ON' and MB == 'OFF' then
			equipSet = set_combine(equipSet,sets.LowNuke)
		elseif spell.skill == 'Elemental Magic' and MB == 'ON' then
			equipSet = set_combine(equipSet,sets.MB)
		elseif spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then
				send_command('@wait 1.7;cancel Copy Image*')
			end
			equipSet = equipSet.Haste
		elseif spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:startswith('Blink') or spell.english:endswith('storm') then
			equipSet = equipSet.Haste						
		elseif spell.english == 'Monomi: Ichi' then
			if buffactive['Sneak'] then
				send_command('@wait 1.7;cancel sneak')
			end
			equipSet = equipSet.Haste
		else
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end
			if equipSet[spell.skill] then
				equipSet = equipSet[spell.skill]
			end
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
			if equipSet[spell.type] then
				equipSet = equipSet[spell.type]
			end
		end
	elseif equipSet[spell.english] then
		equipSet = equipSet[spell.english]
	end
	if MP_Recovery_Spells:contains(spell.english) or spell.skill == 'Elemental Magic' and MP_Recovery_Nukes == 'ON' and spell.english ~= "Impact" and not EleDebuffs:contains(spell.english) then
		if MB == 'ON' then
			equipSet = set_combine(equipSet,sets.MB.Recovery)
		else
			equipSet = set_combine(equipSet,sets.Midcast.Recovery)
		end
	end
	if (spell.skill == 'Elemental Magic' or spell.english:startswith('Cur') or spell.english:startswith('Bio') or spell.english:startswith('Dia') or spell.english:startswith('Aspir') or spell.english == 'Drain') and not Non_Obi_Spells:contains(spell.english) and (world.day_element == spell.element or world.weather_element == spell.element) and sets.Obi[spell.element] and Obi == 'ON' and spell.english ~= "Cursna" then -- Use Obi Toggle To Equip Normal Waist Gear --
		equipSet = set_combine(equipSet,sets.Obi[spell.element])
	end	
	if spell.english:endswith('ja') then
		equipSet = set_combine(equipSet,sets.Midcast.JaSpell)
	end
	if Occult_Acumen == 'ON' and spell.english ~= 'Death' and spell.english ~= 'Myrkr' and spell.skill == 'Elemental Magic' then
		if spell.english == 'Impact' then
			equipSet = set_combine(equipSet,sets.Midcast.ImpactOccultAcumen)
		else
			equipSet = set_combine(equipSet,sets.Midcast.OccultAcumen)
		end
	end
	if DT_Mode == 'ON' and equipSet.DT then
		equipSet = equipSet.DT
	end
	equip(equipSet)
	if StunIndex == 1 then
		equip(sets.Midcast.Stun)
	end	
end

function aftercast(spell,action)
	if not spell.interrupted then
        if spell.english == "Vidohunir" then-- Vidohunir Debuff Timer --
            send_command('input /party ~:: Vidohunir --> :: <t> :: [MDB Down] ::~')
            send_command('wait 150;input /echo Vidohunir: [WEARING OFF IN 30 SEC.];wait 20;input /echo Vidohunir: [WEARING OFF IN 10 SEC.];wait 10;input /echo Vidohunir : [OFF]')
            send_command('timers create "Vidohunir Debuff" 180 down') 	
		elseif spell.english == 'Mana Wall' and player.equipment.feet == "Wicce Sabots +3" then
			disable('feet')
		elseif spell.english == "Sleep II" or spell.english == "Sleepga II" then -- Sleep II & Sleepga II Countdown --
			send_command('wait 60;input /echo Sleep Effect: [WEARING OFF IN 30 SEC.];wait 15;input /echo Sleep Effect: [WEARING OFF IN 15 SEC.];wait 10;input /echo Sleep Effect: [WEARING OFF IN 5 SEC.]')
		elseif spell.english == "Sleep" or spell.english == "Sleepga" then -- Sleep & Sleepga Countdown --
			send_command('wait 30;input /echo Sleep Effect: [WEARING OFF IN 30 SEC.];wait 15;input /echo Sleep Effect: [WEARING OFF IN 15 SEC.];wait 10;input /echo Sleep Effect: [WEARING OFF IN 5 SEC.]')
		elseif spell.english == "Banish II" then -- Banish II Countdown --
			send_command('wait 20;input /echo Banish Effect: [WEARING OFF IN 10 SEC.]')
		end
	end	
	status_change(player.status)
end

function status_change(new,old)
	check_equip_lock()
	if Armor == 'PDT' then
		equip(sets.PDT)
	elseif buffactive["Sublimation: Activated"] then
		equip(sets.Sublimation)
	elseif new == 'Engaged' then
		equip(sets.Melee)
	elseif new == 'Idle' then
		equipSet = sets.Idle
		if equipSet[IdleArray[IdleIndex]] then
			equipSet = equipSet[IdleArray[IdleIndex]]
		end
		if DeathMode == 'ON' then
			equipSet = sets.Idle.DeathMode
		end
		if buffactive['Reive Mark'] then -- Equip Arciela's Grace +1 During Reive --
			equipSet = set_combine(equipSet,sets.Reive)
		end
		if AM2_Mode == 'ON' and player.tp >= 2900 then
			equipSet = set_combine(equipSet,{neck="Chrys. Torque"})
		end
		equip(equipSet)
	elseif new == 'Resting' then
		equip(sets.Resting)
	end
	if StunIndex == 1 then
		equip(sets.Midcast.Stun)
	end
end

function buff_change(buff,gain)
	buff = string.lower(buff)
	if buff == "mana wall" and not gain then
		enable('feet')
	elseif buff == "aftermath: lv.3" then -- AM3 Timer/Countdown --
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
	if not midaction() then
		status_change(player.status)
	end
end

-- In Game: //gs c (command), Macro: /console gs c (command), Bind: gs c (command) --
function self_command(command)
	if command == 'C1' then -- Magic Accuracy Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		add_to_chat(158,'Magic Accuracy Level: ' .. AccArray[AccIndex])
		status_change(player.status)
	elseif command == 'C5' then -- Auto Update Gear Toggle --
		status_change(player.status)
		add_to_chat(158,'Auto Update Gear')
	elseif command == 'C2' then -- Stun Toggle --
		if StunIndex == 1 then
			StunIndex = 0
			add_to_chat(123,'Stun Set: [Unlocked]')
		else
			StunIndex = 1
			add_to_chat(158,'Stun Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'Obi' then -- Obi Toggle --
		if Obi == 'ON' then
			Obi = 'OFF'
			add_to_chat(123,'Obi: [OFF]')
		else
			Obi = 'ON'
			add_to_chat(158,'Obi: [ON]')
		end
		status_change(player.status)
	elseif command == 'C7' then -- PDT Toggle --
		if Armor == 'PDT' then
			Armor = 'None'
			add_to_chat(123,'PDT Set: [Unlocked]')
		else
			Armor = 'PDT'
			add_to_chat(158,'PDT Set: [Locked]')
		end
		status_change(player.status)	
	elseif command == 'recovery' then -- MP_Recovery_Nukes AF2/3 Body Toggle --
		if MP_Recovery_Nukes == 'ON' then
			MP_Recovery_Nukes = 'OFF'
			add_to_chat(123,'MP Recovery Casting: [OFF]')
		else
			MP_Recovery_Nukes = 'ON'
			add_to_chat(158,'MP Recovery Casting: [ON]')
		end
		status_change(player.status)		
	elseif command == 'C15' then -- LowNuke Toggle --
		if LowNuke == 'ON' then
			LowNuke = 'OFF'
			add_to_chat(123,'Low Nuke: [OFF]')
		else
			LowNuke = 'ON'
			add_to_chat(158,'Low Nuke: [ON]')
		end
		status_change(player.status)
	elseif command == 'mb' then -- MB Toggle --
		if MB == 'ON' then
			MB = 'OFF'
			add_to_chat(123,'MB: [OFF]')
		else
			MB = 'ON'
			add_to_chat(158,'MB: [ON]')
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
	elseif command == 'autoam' then -- Auto-aftermath Toggle --
		if Auto_AM == 'ON' then
			Auto_AM = 'OFF'
			add_to_chat(123,'Auto-aftermath: [Disabled]')
		else
			Auto_AM = 'ON'
			add_to_chat(158,'Auto-aftermath: [Enabled]')
		end
		status_change(player.status)	
	elseif command == 'am2' then -- AM2 TP Control Toggle --
		if AM2_Mode == 'ON' then
			AM2_Mode = 'OFF'
			add_to_chat(123,'AM2 Mode: [Disabled]')
		else
			AM2_Mode = 'ON'
			add_to_chat(158,'AM2 Mode: [Enabled]')
		end
		status_change(player.status)	
	elseif command == 'dtmode' then -- DT Override for all casting Toggle --
		if DT_Mode == 'ON' then
			DT_Mode = 'OFF'
			add_to_chat(123,'DT Mode: [Disabled]')
		else
			DT_Mode = 'ON'
			add_to_chat(158,'DT Mode: [Enabled]')
		end
		status_change(player.status)		
	elseif command == 'death' then -- Toggle Death Mode --
		if DeathMode == 'ON' then
			DeathMode = 'OFF'
			add_to_chat(123,'Death Mode: [Disabled]')
		else
			DeathMode = 'ON'
			add_to_chat(158,'Death Mode: [Enabled]')
		end
		status_change(player.status)
	elseif command == 'occult' then -- Toggle Death Mode --
		if Occult_Acumen == 'ON' then
			Occult_Acumen = 'OFF'
			add_to_chat(123,'Occult Mode: [Disabled]')
		else
			Occult_Acumen = 'ON'
			add_to_chat(158,'Occult Mode: [Enabled]')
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
		add_to_chat(158,'Idle Set: '..IdleArray[IdleIndex])
		status_change(player.status)
	-- JAs/WS --
	elseif command == 'ES' then 
		send_command('input /ja "Elemental Seal" <me>')	
	elseif command == 'mpws' then 
		send_command('input /ws "Myrkr" <me>')			
	-- Fire --
	elseif command == 'F1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Firaja" <t>')
	elseif command == 'F2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire III" <t>')
	elseif command == 'F3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire IV" <t>')
	elseif command == 'F4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire V" <t>')
	elseif command == 'F5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire VI" <t>')
	elseif command == 'F6' then 
		send_command('input /ma "Fire" <t>')
	elseif command == 'F7' then 
		send_command('input /ma "Fire II" <t>')
	elseif command == 'F8' then 
		send_command('input /ma "Fire III" <t>')
	elseif command == 'F9' then 
		send_command('input /ma "Fire IV" <t>')
	elseif command == 'F10' then 
		send_command('input /ma "Fire V" <t>')	
	elseif command == 'F11' then 
		send_command('input /ma "Fire VI" <t>')
	elseif command == 'F12' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Firaja" <t>')	
	elseif command == 'FDOT' then 
		send_command('input /ma "Burn" <t>')		
	-- Blizzard --
	elseif command == 'B1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzaja" <t>')
	elseif command == 'B2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard III" <t>')
	elseif command == 'B3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard IV" <t>')
	elseif command == 'B4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard V" <t>')
	elseif command == 'B5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard VI" <t>')
	elseif command == 'B6' then 
		send_command('input /ma "Blizzard" <t>')
	elseif command == 'B7' then 
		send_command('input /ma "Blizzard II" <t>')
	elseif command == 'B8' then 
		send_command('input /ma "Blizzard III" <t>')
	elseif command == 'B9' then 
		send_command('input /ma "Blizzard IV" <t>')
	elseif command == 'B10' then 
		send_command('input /ma "Blizzard V" <t>')
	elseif command == 'B11' then 
		send_command('input /ma "Blizzard VI" <t>')
	elseif command == 'B12' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Blizzaja" <t>')		
	-- Aero --
	elseif command == 'A1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aeroja" <t>')
	elseif command == 'A2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero III" <t>')
	elseif command == 'A3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero IV" <t>')
	elseif command == 'A4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero V" <t>')
	elseif command == 'A5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero VI" <t>')
	elseif command == 'A6' then 
		send_command('input /ma "Aero" <t>')
	elseif command == 'A7' then 
		send_command('input /ma "Aero II" <t>')
	elseif command == 'A8' then 
		send_command('input /ma "Aero III" <t>')
	elseif command == 'A9' then 
		send_command('input /ma "Aero IV" <t>')
	elseif command == 'A10' then 
		send_command('input /ma "Aero V" <t>')	
	elseif command == 'A11' then 
		send_command('input /ma "Aero VI" <t>')	
	elseif command == 'A12' then 
		send_command('input /ma "Aeroja" <t>')			
	-- Stone --
	elseif command == 'S1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stoneja" <t>')
	elseif command == 'S2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone III" <t>')
	elseif command == 'S3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone IV" <t>')
	elseif command == 'S4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone V" <t>')
	elseif command == 'S5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone VI" <t>')
	elseif command == 'S6' then 
		send_command('input /ma "Stone" <t>')
	elseif command == 'S7' then 
		send_command('input /ma "Stone II" <t>')
	elseif command == 'S8' then 
		send_command('input /ma "Stone III" <t>')
	elseif command == 'S9' then 
		send_command('input /ma "Stone IV" <t>')
	elseif command == 'S10' then 
		send_command('input /ma "Stone V" <t>')		
	elseif command == 'S11' then 
		send_command('input /ma "Stone VI" <t>')	
	elseif command == 'S12' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Stoneja" <t>')	
	elseif command == 'S13' then 
		send_command('input /ma "Stoneja" <t>')			
	-- Thunder --
	elseif command == 'T1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thundaja" <t>')
	elseif command == 'T2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder III" <t>')
	elseif command == 'T3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder IV" <t>')
	elseif command == 'T4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder V" <t>')
	elseif command == 'T5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder VI" <t>')
	elseif command == 'T6' then 
		send_command('input /ma "Thunder" <t>')
	elseif command == 'T7' then 
		send_command('input /ma "Thunder II" <t>')
	elseif command == 'T8' then 
		send_command('input /ma "Thunder III" <t>')
	elseif command == 'T9' then 
		send_command('input /ma "Thunder IV" <t>')
	elseif command == 'T10' then 
		send_command('input /ma "Thunder V" <t>')	
	elseif command == 'T11' then 
		send_command('input /ma "Thunder VI" <t>')	
	elseif command == 'T12' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Thundaja" <t>')			
	-- Water --
	elseif command == 'W1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Waterja" <t>')
	elseif command == 'W2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water III" <t>')
	elseif command == 'W3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water IV" <t>')
	elseif command == 'W4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water V" <t>')
	elseif command == 'W5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water VI" <t>')
	elseif command == 'W6' then 
		send_command('input /ma "Water" <t>')
	elseif command == 'W7' then 
		send_command('input /ma "Water II" <t>')
	elseif command == 'W8' then 
		send_command('input /ma "Water III" <t>')
	elseif command == 'W9' then 
		send_command('input /ma "Water IV" <t>')
	elseif command == 'W10' then 
		send_command('input /ma "Water V" <t>')
	elseif command == 'W11' then 
		send_command('input /ma "Water VI" <t>')
	elseif command == 'W12' then 
		send_command('input /ma "Waterja" <t>')		
	-- SLEEPS & ENFEEBS --
	elseif command == 'klima' then
		send_command('input /ja "Manifestation" Shypar;wait 1;input /ma "Klimaform" Shypar')	
	elseif command == 'mwimpact' then
		send_command('input /ja "Manawell" Shypar;wait 1;input /ma "Impact" <t>')
	elseif command == 'esburn' then
		send_command('input /ja "Elemental Seal" Shypar;wait 1;input /ma "Burn" <t>')			
	elseif command == 'E1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Dia II" <t>')
	elseif command == 'E2' then 
		send_command('input /ma "Dia II" <bt>')			
	elseif command == 'E3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Silence" <t>')
	elseif command == 'E4' then 
		send_command('input /ma "Silence" <bt>')	
	elseif command == 'E5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Slow" <t>')
	elseif command == 'E6' then 
		send_command('input /ma "Slow" <bt>')
	elseif command == 'E7' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Paralyze" <t>')
	elseif command == 'E8' then 
		send_command('input /ma "Paralyze" <bt>')
	elseif command == 'E9' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Distract" <t>')
	elseif command == 'E10' then 
		send_command('input /ma "Distract" <bt>')	
	elseif command == 'E11' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Frazzle" <t>')
	elseif command == 'E12' then 
		send_command('input /ma "Frazzle" <bt>')		
	elseif command == 'dispa' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Dispel" <t>')
	elseif command == 'E14' then 
		send_command('input /ma "Dispel" <bt>')	
	elseif command == 'E15' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Drain" <t>')
	elseif command == 'E16' then 
		send_command('input /ma "Drain" <bt>')	
	elseif command == 'E17' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aspir III" <t>')
	elseif command == 'E18' then 
		send_command('input /ma "Aspir III" <bt>')	
	elseif command == 'E19' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Sleep" <t>')
	elseif command == 'E20' then 
		send_command('input /ma "Sleep" <bt>')
	elseif command == 'E21' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Sleep II" <t>')
	elseif command == 'E22' then 
		send_command('input /ma "Sleep II" <bt>')
	elseif command == 'E23' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Sleepga" <t>')
	elseif command == 'E24' then 
		send_command('input /ma "Sleepga" <bt>')	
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

function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WHM' then
		set_macro_page(2, 7)
	elseif player.sub_job == 'RDM' then
		set_macro_page(2, 7)
	elseif player.sub_job == 'SCH' then
		set_macro_page(2, 7)
	elseif player.sub_job == 'DNC' then
		set_macro_page(2, 7)
	elseif player.sub_job == 'NIN' then
		set_macro_page(2, 7)
	else
		set_macro_page(2, 7)
	end
end