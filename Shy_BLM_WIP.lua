texts = require('texts')
	local hud = texts.new()
	hud:pos(400, 400) -- Adjust position as needed
	hud:font('Arial') -- Change to desired font
	hud:size(12) -- Change to desired font size
	hud:color(255, 255, 255)
	hud:bg_alpha(0) -- Transparent background
	hud:visible(true)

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
	update_hud()	
	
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
	sets.Midcast.Haste = set_combine(sets.Precast.FastCast,{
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
		feet="Agwu's pigaches",
--		feet="Wicce Sabots +3",
		neck="Quanpur necklace",
--		neck={ name="Src. Stole +2", augments={'Path: A',}},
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
		hands="Wicce Gloves +3",
		legs={ name="Arch. Tonban +3", augments={'Increases Elemental Magic debuff time and potency',}},
		feet={ name="Arch. Sabots +3", augments={'Increases Aspir absorption amount',}},
		neck={ name="Src. Stole +2", augments={'Path: A',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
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
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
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

--###### PRE-TARGET ######--

function pretarget(spell, action)
    if handle_silence(spell) then return end
    if handle_auto_am(spell) then return end
    if handle_ws_range_and_tp(spell) then return end
    if handle_mp_depletion(spell) then return end
    if handle_meteor(spell) then return end
    if handle_light_arts(spell) then return end
    if handle_dark_arts(spell) then return end
end

function handle_silence(spell)
    if spell.action_type == 'Magic' and buffactive.silence then
        cancel_spell()
        send_command('input /item "Echo Drops" <me>')
        return true
    end
    return false
end

function handle_auto_am(spell)
    if spell.type == 'WeaponSkill' and player.status == 'Engaged' and Auto_AM == 'ON' then
        if (spell.english == "Vidohunir" or spell.english == "Cataclysm") and not buffactive["Aftermath: Lv.3"] then
            if player.tp < 3000 then
                cancel_spell()
                add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
                return true
            elseif spell.english == "Cataclysm" and player.tp >= 3000 then
                cancel_spell()
                send_command('input /ws "Vidohunir" <t>')
                return true
            end
        end
    end
    return false
end

function handle_ws_range_and_tp(spell)
    if spell.type == 'WeaponSkill' and player.status == 'Engaged' then
        if not (spell.english == 'Myrkr' or spell.english == 'Starlight') and spell.target.distance > target_distance then
            cancel_spell()
            add_to_chat(123, spell.name..' Canceled: [Out of Range]')
            return true
        end
        if player.tp < 1000 then
            cancel_spell()
            add_to_chat(123, 'Unable To Use WeaponSkill: [Not enough TP...]')
            return true
        end
    end
    return false
end

function handle_mp_depletion(spell)
    if spell.english:ifind("Cure") and player.mp < actualCost(spell.mp_cost) then
        degrade_spell(spell, Cure_Spells)
        return true
    elseif spell.english:ifind("Curaga") and player.mp < actualCost(spell.mp_cost) then
        degrade_spell(spell, Curaga_Spells)
        return true
    end
    return false
end

function handle_meteor(spell)
    if spell.english == "Meteor" and not buffactive['Elemental Seal'] then
        cancel_spell()
        send_command('input /ja "Elemental Seal" <me>;wait 1.5;input /ma "Meteor" <t>')
        return true
    end
    return false
end

function handle_light_arts(spell)
    if buffactive['Light Arts'] or buffactive['Addendum: White'] then
        local spell_to_ja = {
            ["Light Arts"] = "Addendum: White",
            ["Manifestation"] = "Accession",
            ["Alacrity"] = "Celerity",
            ["Parsimony"] = "Penury",
            ["Ebullience"] = "Rapture"			
        }
        if spell_to_ja[spell.english] and (spell.english ~= "Light Arts" or not buffactive['Addendum: White']) then
            cancel_spell()
            send_command('input /ja "'..spell_to_ja[spell.english]..'" <me>')
            return true
        end
    end
    return false
end

function handle_dark_arts(spell)
    if buffactive['Dark Arts'] or buffactive['Addendum: Black'] then
        local spell_to_ja = {
            ["Dark Arts"] = "Addendum: Black",
            ["Accession"] = "Manifestation",
            ["Celerity"] = "Alacrity",
            ["Penury"] = "Parsimony",
            ["Rapture"] = "Ebullience"			
        }
        if spell_to_ja[spell.english] and (spell.english ~= "Dark Arts" or not buffactive['Addendum: Black']) then
            cancel_spell()
            send_command('input /ja "'..spell_to_ja[spell.english]..'" <me>')
            return true
        end
    end
    return false
end

function actualCost(originalCost)
    if buffactive["Penury"] then
        return originalCost * 0.5
    elseif buffactive["Light Arts"] then
        return originalCost * 0.9
    else
        return originalCost
    end
end

function degrade_spell(spell, degrade_array)
    local spell_index = table.find(degrade_array, spell.name)
    if spell_index > 1 then
        local new_spell = degrade_array[spell_index - 1]
        change_spell(new_spell, spell.target.raw)
        add_to_chat(8, spell.name..' Canceled: ['..player.mp..'/'..player.max_mp..'MP::'..player.mpp..'%] Casting '..new_spell..' instead.')
    end
end

function change_spell(spell_name, target)
    cancel_spell()
    send_command('//'..spell_name..' '..target)
end

--###### PRECAST ######--

function precast(spell, action)
    if spell.action_type == 'Magic' then
        handle_magic_precast(spell)
    elseif spell.type == "WeaponSkill" then
        handle_weaponskill_precast(spell)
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

function handle_magic_precast(spell)
    if buffactive.silence or spell.target.distance > 16 + target_distance then
        cancel_spell()
        add_to_chat(123, spell.name .. ' Canceled: [Silenced or Out of Casting Range]')
        return
    end

    if spell.english:startswith('Cur') and spell.english ~= "Cursna" then
        equip(sets.Precast.Cure)
    elseif spell.english == "Stoneskin" then
        equip(sets.Precast.Stoneskin)
    elseif spell.english == "Impact" then
        equip(set_combine(sets.Precast.FastCast, {body = "Twilight Cloak"}))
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

function handle_weaponskill_precast(spell)
    if player.status ~= 'Engaged' and spell.english ~= "Myrkr" and spell.english ~= "Starlight" and spell.english ~= "Vidohunir" then
        cancel_spell()
        add_to_chat(123, 'Unable To Use WeaponSkill: [Disengaged]')
        return
    end

    local equipSet = sets.WS
    if equipSet[spell.english] then
        equipSet = equipSet[spell.english]
    end

    if Elemental_WS_List:contains(spell.english) then
        if world.day_element == spell.element or world.weather_element == spell.element then
            equipSet = set_combine(equipSet, sets.Obi[spell.element])
        end
    end

    equip(equipSet)
end

--###### MIDCAST ######--

function midcast(spell, action)
    local equipSet = sets.Midcast or {}

    if spell.action_type == 'Magic' then
        if spell.english:startswith('Cur') and spell.english ~= "Cursna" then
            if spell.english:startswith('Cure') then
                equipSet = sets.Midcast.Cure
            elseif spell.english:startswith('Curaga') then
                equipSet = sets.Midcast.Curaga
            end
            if world.day_element == spell.element or world.weather_element == spell.element then
                equipSet = set_combine(equipSet, {back="Twilight Cape", waist="Hachirin-no-Obi"})
            end
        elseif spell.english == "Stoneskin" then
            if buffactive.Stoneskin then
                send_command('@wait 2.8;cancel stoneskin')
            end
            equipSet = sets.Midcast.Stoneskin
        elseif spell.english == "Sneak" then
            if spell.target.name == player.name and buffactive['Sneak'] then
                send_command('cancel sneak')
            end
            equipSet = sets.Midcast.Haste
        elseif spell.english == "Impact" then
            equipSet = set_combine(sets.Midcast, sets.Midcast.Impact)
        elseif spell.english == "Death" or spell.english == "Comet" then
            equipSet = MB == 'ON' and sets.Midcast[spell.english].MB or sets.Midcast[spell.english]
        elseif spell.english:startswith('Aspir') and DeathMode == 'ON' then
            equipSet = sets.Midcast[spell.english].DeathMode
        elseif EleDebuffs:contains(spell.english) then
            equipSet = set_combine(sets.Midcast, sets.Midcast.EleDebuff)
        elseif Low_Tier_Spells:contains(spell.english) and LowNuke == 'ON' and MB == 'OFF' then
            equipSet = set_combine(sets.Midcast, sets.LowNuke)
        elseif spell.skill == 'Elemental Magic' and not EleDebuffs:contains(spell.english) then
            equipSet = sets.Midcast[spell.skill]
            if Occult_Acumen == 'ON' and spell.english ~= 'Death' and spell.english ~= 'Myrkr' then
                equipSet = set_combine(equipSet, sets.Midcast.OccultAcumen)
            elseif MB == 'ON' then
                equipSet = set_combine(equipSet, sets.MB)
            end
        elseif spell.english:startswith('Utsusemi') then
            if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then
                send_command('@wait 1.7;cancel Copy Image*')
            end
            equipSet = sets.Midcast.Haste
        elseif spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:startswith('Blink') or spell.english:endswith('storm') then
            equipSet = sets.Midcast.Haste
        elseif spell.english == 'Monomi: Ichi' then
            if buffactive['Sneak'] then
                send_command('cancel sneak')
            end
            equipSet = sets.Midcast.Haste
        else
            if sets.Midcast[spell.english] then
                equipSet = sets.Midcast[spell.english]
            elseif sets.Midcast[spell.skill] then
                equipSet = sets.Midcast[spell.skill]
            elseif sets.Midcast[AccArray[AccIndex]] then
                equipSet = sets.Midcast[AccArray[AccIndex]]
            elseif sets.Midcast[spell.type] then
                equipSet = sets.Midcast[spell.type]
            end
        end
    end

    if MP_Recovery_Spells:contains(spell.english) or (spell.skill == 'Elemental Magic' and MP_Recovery_Nukes == 'ON' and spell.english ~= "Impact" and not EleDebuffs:contains(spell.english)) then
        equipSet = MB == 'ON' and set_combine(equipSet, sets.MB.Recovery) or set_combine(equipSet, sets.Midcast.Recovery)
    end

    if (spell.skill == 'Elemental Magic' or spell.english:startswith('Cur') or spell.english:startswith('Bio') or spell.english:startswith('Dia') or spell.english:startswith('Aspir') or spell.english == 'Drain') and not Non_Obi_Spells:contains(spell.english) and (world.day_element == spell.element or world.weather_element == spell.element) and sets.Obi[spell.element] and Obi == 'ON' and spell.english ~= "Cursna" then
        equipSet = set_combine(equipSet, sets.Obi[spell.element])
    end

    if spell.english:endswith('ja') then
        equipSet = set_combine(equipSet, sets.Midcast.JaSpell)
    end

    if DT_Mode == 'ON' and equipSet.DT then
        equipSet = equipSet.DT
    end

    equip(equipSet)

    if StunIndex == 1 then
        equip(sets.Midcast.Stun)
    end
end

--###### AFTERCAST ######--

function aftercast(spell, action)
    if not spell.interrupted then
        handle_aftercast_spell(spell)
    end
    status_change(player.status)
end

function handle_aftercast_spell(spell)
    if spell.english == "Vidohunir" then
        -- Vidohunir Debuff Timer --
        send_command('@timers c "Magic Def. Down" 60 up')
    elseif spell.english == "Myrkr" then
        -- Myrkr MP Recovery --
        add_to_chat(122, "Myrkr: "..tostring(player.mpp).."% MP")
    elseif spell.english == "Dread Spikes" then
        -- Dread Spikes Duration Timer --
        send_command('@timers c "Dread Spikes" 180 down')
    end
end

function status_change(new, old)
    check_equip_lock()
    
    local equipSet

    if Armor == 'PDT' then
        equipSet = sets.PDT
    elseif buffactive["Sublimation: Activated"] then
        equipSet = sets.Sublimation
    elseif new == 'Engaged' then
        equipSet = sets.Melee
    elseif new == 'Idle' then
        equipSet = sets.Idle[IdleArray[IdleIndex]] or sets.Idle
        if DeathMode == 'ON' then
            equipSet = sets.Idle.DeathMode
        end
        if buffactive['Reive Mark'] then
            equipSet = set_combine(equipSet, sets.Reive)
        end
        if AM2_Mode == 'ON' and player.tp == 3000 then
            equipSet = set_combine(equipSet, {neck="Chrys. Torque"})
        end
    elseif new == 'Resting' then
        equipSet = sets.Resting
    end

    if StunIndex == 1 then
        equipSet = set_combine(equipSet or {}, sets.Midcast.Stun)
    end

    if equipSet then
        equip(equipSet)
    end
end

function buff_change(buff, gain)
    buff = string.lower(buff)
    
    if buff == "mana wall" and not gain then
        enable('feet')
    elseif buff == "aftermath: lv.3" then
        handle_aftermath_lv3(gain)
    elseif buff == 'weakness' then
        handle_weakness(gain)
    end
    
    if not midaction() then
        status_change(player.status)
    end
end

function handle_aftermath_lv3(gain)
    if gain then
        send_command('timers create "Aftermath: Lv.3" 180 down;wait 150;input /echo Aftermath: Lv.3 [WEARING OFF IN 30 SEC.];wait 15;input /echo Aftermath: Lv.3 [WEARING OFF IN 15 SEC.];wait 5;input /echo Aftermath: Lv.3 [WEARING OFF IN 10 SEC.]')
    else
        send_command('timers delete "Aftermath: Lv.3"')
        add_to_chat(123, 'AM3: [OFF]')
    end
end

function handle_weakness(gain)
    if gain then
        send_command('timers create "Weakness" 300 up')
    else
        send_command('timers delete "Weakness"')
    end
end

function self_command(command)
    local toggleCommands = {
        C1 = toggle_magic_accuracy,
        C5 = auto_update_gear,
        C2 = toggle_stun,
        Obi = toggle_obi,
        C7 = toggle_pdt,
        recovery = toggle_mp_recovery,
        C15 = toggle_low_nuke,
        mb = toggle_mb,
        C17 = toggle_lock_main,
        autoam = toggle_auto_am,
        am2 = toggle_am2,
        dtmode = toggle_dt_mode,
        death = toggle_death_mode,
        occult = toggle_occult_acumen,
        C8 = toggle_distance,
        idle = toggle_idle
    }

    if toggleCommands[command] then
        toggleCommands[command]()
    else
        handle_special_commands(command)
    end
end

function toggle_magic_accuracy()
    AccIndex = (AccIndex % #AccArray) + 1
    add_to_chat(158, 'Magic Accuracy Level: ' .. AccArray[AccIndex])
    status_change(player.status)
end

function auto_update_gear()
    status_change(player.status)
    add_to_chat(158, 'Auto Update Gear')
end

function toggle_stun()
    StunIndex = 1 - StunIndex
    add_to_chat(StunIndex == 1 and 158 or 123, 'Stun Set: [' .. (StunIndex == 1 and 'Locked' or 'Unlocked') .. ']')
    status_change(player.status)
end

function toggle_obi()
    Obi = (Obi == 'ON') and 'OFF' or 'ON'
    add_to_chat(Obi == 'ON' and 158 or 123, 'Obi: [' .. Obi .. ']')
    status_change(player.status)
end

function toggle_pdt()
    Armor = (Armor == 'PDT') and 'None' or 'PDT'
    add_to_chat(Armor == 'PDT' and 158 or 123, 'PDT Set: [' .. (Armor == 'PDT' and 'Locked' or 'Unlocked') .. ']')
    status_change(player.status)
end

function toggle_mp_recovery()
    MP_Recovery_Nukes = (MP_Recovery_Nukes == 'ON') and 'OFF' or 'ON'
    add_to_chat(MP_Recovery_Nukes == 'ON' and 158 or 123, 'MP Recovery Casting: [' .. MP_Recovery_Nukes .. ']')
    status_change(player.status)
end

function toggle_low_nuke()
    LowNuke = (LowNuke == 'ON') and 'OFF' or 'ON'
    add_to_chat(LowNuke == 'ON' and 158 or 123, 'Low Nuke: [' .. LowNuke .. ']')
    status_change(player.status)
end

function toggle_mb()
    MB = (MB == 'ON') and 'OFF' or 'ON'
    add_to_chat(MB == 'ON' and 158 or 123, 'MB: [' .. MB .. ']')
    status_change(player.status)
end

function toggle_lock_main()
    Lock_Main = (Lock_Main == 'ON') and 'OFF' or 'ON'
    add_to_chat(Lock_Main == 'ON' and 158 or 123, 'Main Weapon: [' .. Lock_Main .. ']')
    status_change(player.status)
end

function toggle_auto_am()
    Auto_AM = (Auto_AM == 'ON') and 'OFF' or 'ON'
    add_to_chat(Auto_AM == 'ON' and 158 or 123, 'Auto-aftermath: [' .. Auto_AM .. ']')
    status_change(player.status)
end

function toggle_am2()
    AM2_Mode = (AM2_Mode == 'ON') and 'OFF' or 'ON'
    add_to_chat(AM2_Mode == 'ON' and 158 or 123, 'AM2 Mode: [' .. AM2_Mode .. ']')
    status_change(player.status)
end

function toggle_dt_mode()
    DT_Mode = (DT_Mode == 'ON') and 'OFF' or 'ON'
    add_to_chat(DT_Mode == 'ON' and 158 or 123, 'DT Mode: [' .. DT_Mode .. ']')
    status_change(player.status)
end

function toggle_death_mode()
    DeathMode = (DeathMode == 'ON') and 'OFF' or 'ON'
    add_to_chat(DeathMode == 'ON' and 158 or 123, 'Death Mode: [' .. DeathMode .. ']')
    status_change(player.status)
end

function toggle_occult_acumen()
    Occult_Acumen = (Occult_Acumen == 'ON') and 'OFF' or 'ON'
    add_to_chat(Occult_Acumen == 'ON' and 158 or 123, 'Occult Mode: [' .. Occult_Acumen .. ']')
    status_change(player.status)
end

function toggle_distance()
    if player.target.distance then
        target_distance = math.floor(player.target.distance * 10) / 10
        add_to_chat(158, 'Distance: ' .. target_distance)
    else
        add_to_chat(123, 'No Target Selected')
    end
end

function toggle_idle()
    IdleIndex = (IdleIndex % #IdleArray) + 1
    add_to_chat(158, 'Idle Set: ' .. IdleArray[IdleIndex])
    status_change(player.status)
end

function handle_special_commands(command)
    local specialCommands = {
        ES = 'input /ja "Elemental Seal" <me>',
        mpws = 'input /ws "Myrkr" <me>'
    }

    local commandActions = {
        -- Fire
        F1 = 'input /assist Akkarinn; wait 1;input /ma "Firaja" <t>',
        F2 = 'input /assist Akkarinn; wait 1;input /ma "Fire III" <t>',
        F3 = 'input /assist Akkarinn; wait 1;input /ma "Fire IV" <t>',
        F4 = 'input /assist Akkarinn; wait 1;input /ma "Fire V" <t>',
        F5 = 'input /assist Akkarinn; wait 1;input /ma "Fire VI" <t>',
        F6 = 'input /ma "Fire" <t>',
        F7 = 'input /ma "Fire II" <t>',
        F8 = 'input /ma "Fire III" <t>',
        F9 = 'input /ma "Fire IV" <t>',
        F10 = 'input /ma "Fire V" <t>',
        F11 = 'input /ma "Fire VI" <t>',
        F12 = 'input /ja "Ebullience" <me>; wait 1.5;input /ma "Firaja" <t>',
        FDOT = 'input /ma "Burn" <t>',
        -- Blizzard
        B1 = 'input /assist Akkarinn; wait 1;input /ma "Blizzaja" <t>',
        B2 = 'input /assist Akkarinn; wait 1;input /ma "Blizzard III" <t>',
        B3 = 'input /assist Akkarinn; wait 1;input /ma "Blizzard IV" <t>',
        B4 = 'input /assist Akkarinn; wait 1;input /ma "Blizzard V" <t>',
        B5 = 'input /assist Akkarinn; wait 1;input /ma "Blizzard VI" <t>',
        B6 = 'input /ma "Blizzard" <t>',
        B7 = 'input /ma "Blizzard II" <t>',
        B8 = 'input /ma "Blizzard III" <t>',
        B9 = 'input /ma "Blizzard IV" <t>',
        B10 = 'input /ma "Blizzard V" <t>',
        B11 = 'input /ma "Blizzard VI" <t>',
        B12 = 'input /ja "Ebullience" <me>; wait 1.5;input /ma "Blizzaja" <t>',
        -- Aero
        A1 = 'input /assist Akkarinn; wait 1;input /ma "Aeroja" <t>',
        A2 = 'input /assist Akkarinn; wait 1;input /ma "Aero III" <t>',
        A3 = 'input /assist Akkarinn; wait 1;input /ma "Aero IV" <t>',
        A4 = 'input /assist Akkarinn; wait 1;input /ma "Aero V" <t>',
        A5 = 'input /assist Akkarinn; wait 1;input /ma "Aero VI" <t>',
        A6 = 'input /ma "Aero" <t>',
        A7 = 'input /ma "Aero II" <t>',
        A8 = 'input /ma "Aero III" <t>',
        A9 = 'input /ma "Aero IV" <t>',
        A10 = 'input /ma "Aero V" <t>',
        A11 = 'input /ma "Aero VI" <t>',
        A12 = 'input /ma "Aeroja" <t>',
        -- Stone
        S1 = 'input /assist Akkarinn; wait 1;input /ma "Stoneja" <t>',
        S2 = 'input /assist Akkarinn; wait 1;input /ma "Stone III" <t>',
        S3 = 'input /assist Akkarinn; wait 1;input /ma "Stone IV" <t>',
        S4 = 'input /assist Akkarinn; wait 1;input /ma "Stone V" <t>',
        S5 = 'input /assist Akkarinn; wait 1;input /ma "Stone VI" <t>',
        S6 = 'input /ma "Stone" <t>',
        S7 = 'input /ma "Stone II" <t>',
        S8 = 'input /ma "Stone III" <t>',
        S9 = 'input /ma "Stone IV" <t>',
        S10 = 'input /ma "Stone V" <t>',
        S11 = 'input /ma "Stone VI" <t>',
        S12 = 'input /ja "Ebullience" <me>; wait 1.5;input /ma "Stoneja" <t>',
        S13 = 'input /ma "Stoneja" <t>',
        -- Thunder
        T1 = 'input /assist Akkarinn; wait 1;input /ma "Thundaja" <t>',
        T2 = 'input /assist Akkarinn; wait 1;input /ma "Thunder III" <t>',
        T3 = 'input /assist Akkarinn; wait 1;input /ma "Thunder IV" <t>',
        T4 = 'input /assist Akkarinn; wait 1;input /ma "Thunder V" <t>',
        T5 = 'input /assist Akkarinn; wait 1;input /ma "Thunder VI" <t>',
        T6 = 'input /ma "Thunder" <t>',
        T7 = 'input /ma "Thunder II" <t>',
        T8 = 'input /ma "Thunder III" <t>',
        T9 = 'input /ma "Thunder IV" <t>',
        T10 = 'input /ma "Thunder V" <t>',
        T11 = 'input /ma "Thunder VI" <t>',
        T12 = 'input /ja "Ebullience" <me>; wait 1.5;input /ma "Thundaja" <t>',
        -- Water
        W1 = 'input /assist Akkarinn; wait 1;input /ma "Waterja" <t>',
        W2 = 'input /assist Akkarinn; wait 1;input /ma "Water III" <t>',
        W3 = 'input /assist Akkarinn; wait 1;input /ma "Water IV" <t>',
        W4 = 'input /assist Akkarinn; wait 1;input /ma "Water V" <t>',
        W5 = 'input /assist Akkarinn; wait 1;input /ma "Water VI" <t>',
        W6 = 'input /ma "Water" <t>',
        W7 = 'input /ma "Water II" <t>',
        W8 = 'input /ma "Water III" <t>',
        W9 = 'input /ma "Water IV" <t>',
        W10 = 'input /ma "Water V" <t>',
        W11 = 'input /ma "Water VI" <t>',
        W12 = 'input /ma "Waterja" <t>',
        -- SLEEPS & ENFEEBS
        klima = 'input /ja "Manifestation" Shypar;wait 1;input /ma "Klimaform" Shypar',
        mwimpact = 'input /ja "Manawell" Shypar;wait 1;input /ma "Impact" <t>',
        esburn = 'input /ja "Elemental Seal" Shypar;wait 1;input /ma "Burn" <t>',
        E1 = 'input /assist Akkarinn; wait 1;input /ma "Dia II" <t>',
        E2 = 'input /ma "Dia II" <bt>',
        E3 = 'input /assist Akkarinn; wait 1;input /ma "Silence" <t>',
        E4 = 'input /ma "Silence" <bt>',
        E5 = 'input /assist Akkarinn; wait 1;input /ma "Slow" <t>',
        E6 = 'input /ma "Slow" <bt>',
        E7 = 'input /assist Akkarinn; wait 1;input /ma "Paralyze" <t>',
        E8 = 'input /ma "Paralyze" <bt>',
        E9 = 'input /assist Akkarinn; wait 1;input /ma "Distract" <t>',
        E10 = 'input /ma "Distract" <bt>',
        E11 = 'input /assist Akkarinn; wait 1;input /ma "Frazzle" <t>',
        E12 = 'input /ma "Frazzle" <bt>',
        dispa = 'input /assist Akkarinn; wait 1;input /ma "Dispel" <t>',
        E14 = 'input /ma "Dispel" <bt>',
        E15 = 'input /assist Akkarinn; wait 1;input /ma "Drain" <t>',
        E16 = 'input /ma "Drain" <bt>',
        E17 = 'input /assist Akkarinn; wait 1;input /ma "Aspir III" <t>',
        E18 = 'input /ma "Aspir III" <bt>',
        E19 = 'input /assist Akkarinn; wait 1;input /ma "Sleep" <t>',
        E20 = 'input /ma "Sleep" <bt>',
        E21 = 'input /assist Akkarinn; wait 1;input /ma "Sleep II" <t>',
        E22 = 'input /ma "Sleep II" <bt>',
        E23 = 'input /assist Akkarinn; wait 1;input /ma "Sleepga" <t>',
        E24 = 'input /ma "Sleepga" <bt>'
    }

    if specialCommands[command] then
        send_command(specialCommands[command])
    elseif commandActions[command] then
        send_command(commandActions[command])
    elseif command:match('^SC%d$') then
        send_command('//' .. sc_map[command])
    end
end

function check_equip_lock()
    local locked_rings = S{"Warp Ring", "Capacity Ring"}
    local locked_backs = S{"Mecisto. Mantle", "Aptitude Mantle +1", "Aptitude Mantle"}

    if locked_rings:contains(player.equipment.left_ring) or locked_rings:contains(player.equipment.right_ring) then
        disable('ring1', 'ring2')
    elseif locked_backs:contains(player.equipment.back) then
        disable('back')
    elseif Lock_Main == 'ON' then
        disable('main', 'sub')
    else
        enable('main', 'sub', 'ring1', 'ring2', 'back')
    end
end

function set_macro_page(set, book)
    if not tonumber(set) or set < 1 or set > 10 then
        add_to_chat(123, 'Error setting macro page: Set must be a number between 1 and 10 ('..tostring(set)..').')
        return
    end

    if book then
        if not tonumber(book) or book < 1 or book > 20 then
            add_to_chat(123, 'Error setting macro page: Book must be a number between 1 and 20 ('..tostring(book)..').')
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

--###### HUD STUFF WIP ######--

-- Initialize HUD on load
windower.register_event('load', function()
    update_hud()
end)

-- Also update HUD on job change to ensure it displays correctly
windower.register_event('job change', function()
    update_hud()
end)

function update_hud()
    local text = ''
    text = text .. 'Recovery: ' .. tostring(MP_Recovery_Nukes) .. '\\n\\n'
    text = text .. 'MB Mode: ' .. tostring(MB) .. '\\n\\n'
    text = text .. 'AM2 Mode: ' .. tostring(AM2_Mode) .. '\\n\\n'
    text = text .. 'Occult Acumen: ' .. tostring(Occult_Acumen) .. '\\n\\n'

    hud:text(text)
    print("HUD Updated: " .. text) -- Debug message
end