function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For Magic. Default ACC Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below --
	IdleIndex = 1
	IdleArray = {"Movement","Alchemy"} -- Default Idle Set Is Movement --
	Armor = 'None'
	StunIndex = 0
	Lock_Main = 'OFF' -- Set Default Lock Main Weapon ON or OFF Here --
	Obi = 'ON' -- Set Default Obi ON or OFF Here --
	Elemental_Staff = 'OFF' -- Set Default Precast Elemental Staff ON or OFF Here --
	LowNuke = 'OFF' -- Set Default Low Tier Nuke ON or OFF Here --
	Burst = 'OFF' -- Set Magic Burst Sets as default or command toggle --
	MB = 'OFF' -- Set Default MB ON or OFF Here --
	target_distance = 5 -- Set Default Distance Here --
	define_geomancy_values()
	select_default_macro_book() -- Change Default Macro Book At The End --
	
	-- Custom Keybinds --
	send_command('bind pageup fillmode') --
	-- LockStyle by Weapon --
	-- Init Settings --
	send_command('wait 1; exec pbrme_settings.txt')	
	send_command('wait 1; exec command_aliases.txt')	
			
	-- JAs --
	
	-- Keybind Swaps --
	send_command('bind f12 gs c C6') -- Idle Toggle
	send_command('bind ^` gs c Z1') -- Auto Lockstyle Update 		
	
	send_command('wait 6;input /lockstyleset 20')

	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II"} -- Curaga Degradation --
	sc_map = {SC1 = "GeoTorpor", SC2 = "GeoLanguor", SC3 = "IndiFocus"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	-- Add or Remove Low Tier Spells Here --
	Low_Tier_Spells = S{
			'Fire','Aero','Water','Blizzard','Stone','Thunder','Fire II','Aero II','Water II',
			'Blizzard II','Stone II','Thunder II'}

	Non_Obi_Spells = S{
			'Burn','Choke','Drown','Frost','Rasp','Shock','Impact','Anemohelix','Cryohelix',
			'Geohelix','Hydrohelix','Ionohelix','Luminohelix','Noctohelix','Pyrohelix'}

	Cities = S{
			"Ru'lude Gardens","Upper Jeuno","Lower Jeuno","Port Jeuno",
			"Port Windurst","Windurst Waters","Windurst Woods","Windurst Walls","Heavens Tower",
			"Port San d'Oria","Northern San d'Oria","Southern San d'Oria",
			"Port Bastok","Bastok Markets","Bastok Mines","Metalworks",
			"Aht Urhgan Whitegate","Nashmau","Tavanazian Safehold",
			"Selbina","Mhaura","Norg","Eastern Adoulin","Western Adoulin","Kazham"}

	sets.Idle = {
		main="Daybreak",
		sub="Genmei Shield",
		range="Dunna",
		head={ name="Merlinic Hood", augments={'Crit. hit damage +1%','Accuracy+2','"Refresh"+2','Accuracy+11 Attack+11','Mag. Acc.+11 "Mag.Atk.Bns."+11',}},
		body="Shamash Robe",
		hands={ name="Bagua Mitaines +3", augments={'Enhances "Curative Recantation" effect',}},
		legs="Assiduity Pants +1",
		feet="Geo. Sandals +3",
		neck="Loricate Torque +1",
		waist="Carrier's sash",
		left_ear="Sanare Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}	
			}

	-- Idle Sets --
	sets.Idle.Refresh = set_combine(sets.Idle,{})
	
	sets.Idle.Movement =  set_combine(sets.Idle,{})
	
	sets.Idle.Alchemy =  set_combine(sets.Idle.Refresh,{
		main="Caduceus",
		sub="Brewer's Shield",
		body="Alchemist's Smock",
		hands="Alchemist's Cuffs",
		neck="Alchemst. Torque",
		left_ring="Orvail Ring",
		right_ring="Craftmaster's Ring",		
			})	

	-- Luopan Idle Set --
	sets.Idle.Luopan =  set_combine(sets.Idle.Refresh,{
		main="Sucellus",
		sub="Genmei Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +3",
		body="Shamash Robe",
		hands="Geo. Mitaines +3",
		legs={ name="Telchine Braconi", augments={'Pet: Mag. Acc.+7','Pet: "Regen"+3','Pet: Damage taken -4%',}},
		feet="Bagua Sandals +3",
		neck="Bagua Charm +2",
		waist="Isa Belt",
		left_ear="Handler's Earring +1",
		right_ear="Genmei Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
	    back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Pet: "Regen"+10','Pet: Damage taken -5%',}}	
			})	
			
	-- Luopan Idle (Refresh) Set --
	sets.Idle.LuopanRefresh =  set_combine(sets.Idle.Luopan,{
		main="Bhima",
		sub="Genmei Shield",
		range="Dunna",
		head="Azimuth Hood +3",
		body="Shamash Robe",
		hands="Geo. Mitaines +3",
		legs="Assiduity Pants +1",
		feet="Bagua Sandals +3",
		neck="Loricate Torque +1",
		waist="Isa Belt",
		left_ear="Sanare Earring",
		right_ear="Handler's Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
	    back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Pet: "Regen"+10','Pet: Damage taken -5%',}}		
			})				
			
	sets.Resting = set_combine(sets.Idle,{})

	-- PDT Set --
	sets.PDT = {}

	-- Sublimation Set --
	sets.Sublimation = {}

	sets.Precast = {}
	
	-- FastCast Set --
	sets.Precast.FastCast = {
		main="Sucellus",
		sub="Genmei Shield",
		range="Dunna",
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Zendik Robe",
		legs="Geomancy Pants +3",
		feet={ name="Merlinic Crackows", augments={'Attack+16','"Fast Cast"+6','"Mag.Atk.Bns."+8',}},
		neck="Voltsurge Torque",
		waist="Witful Belt",
		ear1="Loquacious Earring",
		ear2="Malignance Earring",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}

	-- Geomancy Precast (empty = To Fix Club/Staff Issue) --
	sets.Precast.GeoCast = {}

	-- Elemental Staves --
	sets.Precast.Lightning = {}
	sets.Precast.Water = {}
	sets.Precast.Fire = {}
	sets.Precast.Ice = {}
	sets.Precast.Wind = {}
	sets.Precast.Earth = {}
	sets.Precast.Light = {}
	sets.Precast.Dark = {}

	-- Precast Enhancing Magic --
	sets.Precast['Enhancing Magic'] = set_combine(sets.Precast.FastCast,{waist="Siegel Sash"})

	-- Precast Elemental Magic --
	sets.Precast['Elemental Magic'] = set_combine(sets.Precast.FastCast,{})

	-- Precast Cure Set --
	sets.Precast.Cure = set_combine(sets.Precast.FastCast,{
		sub="Sors Shield",
		legs="Doyen Pants"
			})
			
	-- Precast Dispelga --	
	
	sets.Precast.Dispelga = set_combine(sets.Precast.FastCast,{main="Daybreak"})			

	-- Midcast Base Set --
	sets.Midcast = {}

	-- Midcast Geocolure Set --
	sets.Midcast.Geocolure = {
		main="Idris",
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Azimuth Hood +3",
		body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands="Geo. Mitaines +3",
		legs={ name="Lengo Pants", augments={'INT+10','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Refresh"+1',}},
		feet={ name="Merlinic Crackows", augments={'Attack+16','"Fast Cast"+6','"Mag.Atk.Bns."+8',}},
		neck="Bagua Charm +2",
		waist="Luminary Sash",
		left_ear="Loquac. Earring",
		ear2="Malignance Earring",
		left_ring="Defending Ring",
		right_ring="Stikini Ring +1",
		back="Solemnity Cape"		
			}

	-- Midcast Indicolure Set --
	sets.Midcast.Indicolure = set_combine(sets.Midcast.Geocolure,{
		main="Idris",
		sub="Genmei Shield",
		range="Dunna",
		head="Azimuth Hood +3",
		body="Bagua Tunic +3",
		hands="Geo. Mitaines +3",
		legs="Bagua Pants +3",
		feet="Azimuth Gaiters +3",
		neck="Incanter's Torque",
		waist="Witful Belt",
		ear1="Loquacious Earring",
		ear2="Malignance Earring",		
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}		
			})
			
	-- Midcast Entrust Set --
	sets.Midcast.IndiEntrust = set_combine(sets.Midcast.Geocolure,{
		main={ name="Solstice", augments={'Mag. Acc.+20','Pet: Damage taken -4%','"Fast Cast"+5',}},
		sub="Genmei Shield",
		range="Dunna",
		head="Azimuth Hood +3",
		body="Bagua Tunic +3",
		hands="Geo. Mitaines +3",
		legs="Bagua Pants +3",
		feet="Azimuth Gaiters +3",
		neck="Incanter's Torque",
		waist="Witful Belt",
		ear1="Loquacious Earring",
		ear2="Malignance Earring",		
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}		
			})			

	-- Cure Set --
	sets.Midcast.Cure = {
		main="Daybreak",
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Vanya Hood", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Vanya Cuffs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		legs={ name="Vanya Slops", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Luminary Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Solemnity Cape"
			}

	-- Curaga Set --
	sets.Midcast.Curaga = {
		main="Daybreak",
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Vanya Hood", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Vanya Cuffs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		legs={ name="Vanya Slops", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Luminary Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Solemnity Cape"
			}	

	-- Haste Set --
	sets.Midcast.Haste = set_combine(sets.Precast.FastCast,{
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +6','MND+2','Mag. Acc.+5','"Mag.Atk.Bns."+4','DMG:+8',}},
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +8',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +8',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +9',}},
		feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +9',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			})

	-- Enhancing Set --
	sets.Midcast['Enhancing Magic'] = {
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +6','MND+2','Mag. Acc.+5','"Mag.Atk.Bns."+4','DMG:+8',}},
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Befouled Crown",
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +8',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs="Shedir Seraweels",
		feet="Regal Pumps +1",
		neck="Incanter's Torque",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Andoaa Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}

	-- Stoneskin Set --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast['Enhancing Magic'],{ear2="Earthcry Earring", neck="Nodens Gorget", legs="Shedir Seraweels", waist="Siegel Sash"})

	-- Cursna Set --
	sets.Midcast.Cursna = set_combine(sets.Midcast.Haste,{})
	
	-- Refresh Set --
	sets.Midcast.Refresh = set_combine(sets.Midcast.Haste,{head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}}, feet="Inspirited Boots"})	

	-- Stun Sets --
	sets.Midcast.Stun = {
		main={ name="Rubicundity", augments={'Mag. Acc.+10','"Mag.Atk.Bns."+10','Dark magic skill +10','"Conserve MP"+7',}},
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Geomancy Tunic +3",
		hands="Geo. Mitaines +3",
		legs="Geomancy Pants +3",
		feet="Geo. Sandals +3",
		neck="Erra Pendant",
		waist="Witful Belt",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Nantosuelta's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}	
			}

	sets.Midcast.Stun.MidACC = set_combine(sets.Midcast.Stun,{})
	sets.Midcast.Stun.HighACC = set_combine(sets.Midcast.Stun.MidACC,{})

	-- Dark Magic Sets --
	sets.Midcast['Dark Magic'] = {
		main={ name="Rubicundity", augments={'Mag. Acc.+10','"Mag.Atk.Bns."+10','Dark magic skill +10','"Conserve MP"+7',}},
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Geo. Galero +3",
		body="Geomancy Tunic +3",
		hands="Geo. Mitaines +3",
		legs="Geomancy Pants +3",
		feet="Geo. Sandals +3",
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Digni. Earring",
		ear2="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Midcast['Dark Magic'].MidACC = set_combine(sets.Midcast['Dark Magic'],{})
			
	sets.Midcast['Dark Magic'].HighACC = set_combine(sets.Midcast['Dark Magic'].MidACC,{})

	-- Aspir Set --
	sets.Midcast.Aspir = set_combine(sets.Midcast['Dark Magic'],{
		main={ name="Rubicundity", augments={'Mag. Acc.+10','"Mag.Atk.Bns."+10','Dark magic skill +10','"Conserve MP"+7',}},
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Bagua Galero +3", augments={'Enhances "Primeval Zeal" effect',}},
		body="Geomancy Tunic +3",
		hands="Geo. Mitaines +3",
		legs="Geomancy Pants +3",
		feet={ name="Merlinic Crackows", augments={'Mag. Acc.+18','"Drain" and "Aspir" potency +10','CHR+6','"Mag.Atk.Bns."+9',}},
		neck="Erra Pendant",
		waist="Fucho-no-Obi",
		left_ear="Regal Earring",
		ear2="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Evanescence Ring",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}}	
			})	

	-- Drain Set --
	sets.Midcast.Drain = set_combine(sets.Midcast['Dark Magic'],{
		main={ name="Rubicundity", augments={'Mag. Acc.+10','"Mag.Atk.Bns."+10','Dark magic skill +10','"Conserve MP"+7',}},
		sub="Ammurapi Shield",
		range={ name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head={ name="Bagua Galero +3", augments={'Enhances "Primeval Zeal" effect',}},
		body="Geomancy Tunic +3",
		hands="Geo. Mitaines +3",
		legs="Geomancy Pants +3",
		feet={ name="Merlinic Crackows", augments={'Mag. Acc.+18','"Drain" and "Aspir" potency +10','CHR+6','"Mag.Atk.Bns."+9',}},
		neck="Erra Pendant",
		waist="Fucho-no-Obi",
		left_ear="Regal Earring",
		ear2="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Evanescence Ring",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}}	
			})	

	-- Low Tier Set --
	sets.LowNuke = {}

	-- MB Set --
	sets.MB = {
		main={ name="Bhima", augments={'Path: C',}},
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Azimuth Hood +3",
		body="Azimuth Coat +3",
		hands="Ea Cuffs +1",
		legs="Azimuth Tights +3",
		feet="Azimuth Gaiters +3",
		neck="Mizu. Kubikazari",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Mujin Band",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
			}

	-- Elemental Sets --
	sets.Midcast['Elemental Magic'] = {
		main={ name="Idris", augments={'Path: A',}},
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Azimuth Hood +3",
		body="Azimuth Coat +3",
		hands="Azimuth Gloves +3",
		legs="Azimuth Tights +3",
		feet="Azimuth Gaiters +3",
		neck="Mizu. Kubikazari",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Shiva Ring +1",
		back={ name="Nantosuelta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Midcast['Elemental Magic'].MidACC = set_combine(sets.Midcast['Elemental Magic'],{})
	sets.Midcast['Elemental Magic'].HighACC = set_combine(sets.Midcast['Elemental Magic'].MidACC,{})
	
	-- Elemental Burst Sets --
	sets.Midcast['Elemental Magic'].Burst = {}
	sets.Midcast['Elemental Magic'].MidACC.Burst = set_combine(sets.Midcast['Elemental Magic'],{})
	sets.Midcast['Elemental Magic'].HighACC.Burst = set_combine(sets.Midcast['Elemental Magic'].MidACC,{})	

	-- Enfeebling Sets --
	sets.Midcast['Enfeebling Magic'] = {
		main="Idris",
		sub="Ammurapi Shield",
		range={name="Dunna", augments={'MP+20','Mag. Acc.+10','"Fast Cast"+3',}},
		head="Geo. Galero +3",
		body="Geomancy Tunic +3",
		hands="Geo. Mitaines +3",
		legs="Geomancy Pants +3",
		feet={ name="Bagua Sandals +3", augments={'Enhances "Radial Arcana" effect',}},
		neck="Bagua Charm +2",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Nantosuelta's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}
			
		sets.Midcast['Enfeebling Magic'].MidACC =  set_combine(sets.Midcast['Enfeebling Magic'],{})
		sets.Midcast['Enfeebling Magic'].HighACC = set_combine(sets.Midcast['Enfeebling Magic'].MidACC,{})
			
	-- Impact Set --
	sets.Midcast.Impact = {}
	
	-- Dispelga (Daybreak) Set --			
			
	sets.Midcast.Dispelga = set_combine(sets.Midcast['Enfeebling Magic'],{main="Daybreak"})		

	-- Elemental Obi/Twilight Cape --
	sets.Obi = {}
	sets.Obi.Lightning = {waist="Hachirin-no-Obi"}
	sets.Obi.Water = {waist="Hachirin-no-Obi"}
	sets.Obi.Fire = {waist="Hachirin-no-Obi"}
	sets.Obi.Ice = {waist="Hachirin-no-Obi"}
	sets.Obi.Wind = {waist="Hachirin-no-Obi"}
	sets.Obi.Earth = {waist="Hachirin-no-Obi"}
	sets.Obi.Light = {waist="Hachirin-no-Obi"}
	sets.Obi.Dark = {waist="Hachirin-no-Obi"}

	-- JA Sets --
	sets.JA = {}
	sets.JA['Life Cycle'] = {body="Geomancy Tunic +3",back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}}
	sets.JA['Full Circle'] = {head="Azimuth Hood +3", hands="Bagua Mitaines +3"}
	sets.JA.Bolster = {body="Bagua Tunic +3"}
	sets.JA['Radial Arcana'] = {feet="Bagua Sandals +3"}
	sets.JA['Mending Halation'] = {feet="Bagua Pants +3"}
	sets.JA['Concentric Pulse'] = {feet="Bagua Galero +3"}	

	-- Melee Set --
	sets.Melee = set_combine(sets.Midcast.Haste,{})

	-- WS Base Set --
	sets.WS = {}

	sets.WS.Exudation = {}
	sets.WS["Hexa Strike"] = {}
	sets.WS.Realmrazer = {}
	sets.WS.Shattersoul = {}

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
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
	elseif spell.type == "WeaponSkill" and spell.target.distance > target_distance and player.status == 'Engaged' then -- Cancel WS If You Are Out Of Range --
		cancel_spell()
		add_to_chat(123, spell.name..' Canceled: [Out of Range]')
		return
	elseif spell.english:ifind("Cure") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Cure_Spells)
	elseif spell.english:ifind("Curaga") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Curaga_Spells)
	elseif spell.english:startswith('Geo') and pet.isvalid then -- Change Any Geo Spells To Full Circle If You Have A Luopan Active --
		cancel_spell()
		send_command('input /ja "Full Circle" <me>')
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
			if spell.type == "Geomancy" then
				if Cities:contains(world.area) then
					cancel_spell()
					add_to_chat(123,'Unable To Use Geomancy In Town')
					return
				else
					display_geomancy_info(spell)
					equip(sets.Precast.GeoCast)
				end
			elseif spell.english:startswith('Cur') and spell.english ~= "Cursna" then
				equip(sets.Precast.Cure)
			elseif spell.english == 'Dispelga' then
				equip(sets.Precast.Dispelga)				
			elseif spell.english == "Impact" then
				equip(set_combine(sets.Precast.FastCast,{body="Twilight Cloak"}))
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
	elseif spell.type == "WeaponSkill" and player.tp > 999 then
			if sets.WS[spell.english] then
				equip(sets.WS[spell.english])
			else
				equip(sets.WS)
			end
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
		if spell.type == "Geomancy" then
			if spell.english:startswith('Indi') then
				if buffactive.Entrust then
					equipSet = equipSet.IndiEntrust
				else
					equipSet = equipSet.Indicolure
				end
			else
				equipSet = equipSet.Geocolure
			end
		elseif spell.english:startswith('Cur') and spell.english ~= "Cursna" then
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
		elseif spell.english:startswith('Aspir') then
			equipSet = equipSet.Aspir
		elseif spell.english == "Drain" then
			equipSet = equipSet.Drain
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
		elseif Low_Tier_Spells:contains(spell.english) and LowNuke == 'ON' then
			equipSet = set_combine(equipSet,sets.LowNuke)
		elseif spell.skill == 'Elemental Magic' and MB == 'ON' then
			equipSet = set_combine(equipSet,sets.MB)
		elseif spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:startswith('Blink') then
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
	if (spell.skill == 'Elemental Magic' or spell.english:startswith('Cur') or spell.english:startswith('Bio') or spell.english:startswith('Dia') or spell.english == 'Aspir' or spell.english == 'Drain') and not Non_Obi_Spells:contains(spell.english) and (world.day_element == spell.element or world.weather_element == spell.element) and sets.Obi[spell.element] and Obi == 'ON' and spell.english ~= "Cursna" then -- Use Obi Toggle To Equip Normal Waist Gear --
		equipSet = set_combine(equipSet,sets.Obi[spell.element])
	end	
	equip(equipSet)
	if StunIndex == 1 then
		equip(sets.Midcast.Stun)
	end
end

function aftercast(spell,action)
	if not spell.interrupted then
		if spell.english == "Sleep II" then-- Sleep II Countdown --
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
		if pet.isvalid then
			equipSet = sets.Idle.Luopan
		end		
		if buffactive['Reive Mark'] then -- Equip Arciela's Grace +1 During Reive --
			equipSet = set_combine(equipSet,sets.Reive)
		end
		if world.area:endswith('Adoulin') then
			equipSet = set_combine(equipSet,{body="Councilor's Garb"})
		end
		if player.mp <=700 then
			equipSet = set_combine(equipSet,{waist="Fucho-no-Obi"})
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
	elseif command == 'C2' then -- Stun Toggle --
		if StunIndex == 1 then
			StunIndex = 0
			add_to_chat(123,'Stun Set: [Unlocked]')
		else
			StunIndex = 1
			add_to_chat(158,'Stun Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'C5' then -- Auto Update Gear Toggle --
		status_change(player.status)
		add_to_chat(158,'Auto Update Gear')
	elseif command == 'C3' then -- Obi Toggle --
		if Obi == 'ON' then
			Obi = 'OFF'
			add_to_chat(123,'Obi: [OFF]')
		else
			Obi = 'ON'
			add_to_chat(158,'Obi: [ON]')
		end
		status_change(player.status)
	-- NUKES --	
	-- Fire --
	elseif command == 'F1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire" <t>')
	elseif command == 'F2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire II" <t>')
	elseif command == 'F3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire III" <t>')
	elseif command == 'F4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire IV" <t>')
	elseif command == 'F5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire V" <t>')
	elseif command == 'F6' then 
		send_command('input /ma "Fire" <t>')
	elseif command == 'F7' then 
		send_command('input /ma "Fire II" <t>')
	elseif command == 'F8' then 
		send_command('input /ma "Fire III" <t>')
	elseif command == 'F9' then 
		send_command('input /ma "Fire IV" <t>')
	elseif command == 'F10' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Fire V" <t>')	
	-- Blizzard --
	elseif command == 'B1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard" <t>')
	elseif command == 'B2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard II" <t>')
	elseif command == 'B3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard III" <t>')
	elseif command == 'B4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard IV" <t>')
	elseif command == 'B5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzard V" <t>')
	elseif command == 'B6' then 
		send_command('input /ma "Blizzard" <t>')
	elseif command == 'B7' then 
		send_command('input /ma "Blizzard II" <t>')
	elseif command == 'B8' then 
		send_command('input /ma "Blizzard III" <t>')
	elseif command == 'B9' then 
		send_command('input /ma "Blizzard IV" <t>')
	elseif command == 'B10' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Blizzard V" <t>')
	-- Aero --
	elseif command == 'A1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero" <t>')
	elseif command == 'A2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero II" <t>')
	elseif command == 'A3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero III" <t>')
	elseif command == 'A4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero IV" <t>')
	elseif command == 'A5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aero V" <t>')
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
	-- Stone --
	elseif command == 'S1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone" <t>')
	elseif command == 'S2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone II" <t>')
	elseif command == 'S3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone III" <t>')
	elseif command == 'S4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone IV" <t>')
	elseif command == 'S5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stone V" <t>')
	elseif command == 'S6' then 
		send_command('input /ma "Stone" <t>')
	elseif command == 'S7' then 
		send_command('input /ma "Stone II" <t>')
	elseif command == 'S8' then 
		send_command('input /ma "Stone III" <t>')
	elseif command == 'S9' then 
		send_command('input /ma "Stone IV" <t>')
	elseif command == 'S10' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Stone V" <t>')	
	-- Thunder --
	elseif command == 'T1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder" <t>')
	elseif command == 'T2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder II" <t>')
	elseif command == 'T3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder III" <t>')
	elseif command == 'T4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder IV" <t>')
	elseif command == 'T5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thunder V" <t>')
	elseif command == 'T6' then 
		send_command('input /ma "Thunder" <t>')
	elseif command == 'T7' then 
		send_command('input /ma "Thunder II" <t>')
	elseif command == 'T8' then 
		send_command('input /ma "Thunder III" <t>')
	elseif command == 'T9' then 
		send_command('input /ma "Thunder IV" <t>')
	elseif command == 'T10' then 
		send_command('input /ja "Ebullience" <me>; wait 1.5;input /ma "Thunder V" <t>')		
	-- Water --
	elseif command == 'W1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water" <t>')
	elseif command == 'W2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water II" <t>')
	elseif command == 'W3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water III" <t>')
	elseif command == 'W4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water IV" <t>')
	elseif command == 'W5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water V" <t>')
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
	-- RA Spells --
	-- Fire --
	elseif command == 'fra' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fira" <t>')
	elseif command == 'fra2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fira II" <t>')
	elseif command == 'fra3' then
		send_command('input /assist Akkarinn; wait 1;input /ma "Fira III" <t>') 
	-- Ice --
	elseif command == 'bra' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzara" <t>')
	elseif command == 'bra2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzara II" <t>')
	elseif command == 'bra3' then
		send_command('input /assist Akkarinn; wait 1;input /ma "Blizzara III" <t>') 
	-- Aero --
	elseif command == 'ara' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aera" <t>')
	elseif command == 'ara2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Aera II" <t>')
	elseif command == 'ara3' then
		send_command('input /assist Akkarinn; wait 1;input /ma "Aera III" <t>') 
	-- Stone --
	elseif command == 'sra' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stonera" <t>')
	elseif command == 'sra2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Stonera II" <t>')
	elseif command == 'sra3' then
		send_command('input /assist Akkarinn; wait 1;input /ma "Stonera III" <t>') 	
	-- Thunder --
	elseif command == 'tra' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thundara" <t>')
	elseif command == 'tra2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Thundara II" <t>')
	elseif command == 'tra3' then
		send_command('input /assist Akkarinn; wait 1;input /ma "Thundara III" <t>') 	
	-- Water --
	elseif command == 'wra' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Watera" <t>')
	elseif command == 'wra2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Watera II" <t>')
	elseif command == 'wra3' then
		send_command('input /assist Akkarinn; wait 1;input /ma "Watera III" <t>')		
	-- Casting with BLM Spells --
	-- Fire --
	elseif command == 'sfra' then 
		send_command('input /ma "Fira" <bt>')
	elseif command == 'sfra2' then 
		send_command('input /ma "Fira II" <bt>')
	elseif command == 'sfra3' then
		send_command('input /ma "Fira III" <bt>') 
	-- Ice --
	elseif command == 'sbra' then 
		send_command('input /ma "Blizzara" <bt>')
	elseif command == 'sbra2' then 
		send_command('input /ma "Blizzara II" <bt>')
	elseif command == 'sbra3' then
		send_command('input /ma "Blizzara III" <bt>') 
	-- Aero --
	elseif command == 'sara' then 
		send_command('input /ma "Aera" <bt>')
	elseif command == 'sara2' then 
		send_command('input /ma "Aera II" <bt>')
	elseif command == 'sara3' then
		send_command('input /ma "Aera III" <bt>') 
	-- Stone --
	elseif command == 'ssra' then 
		send_command('input /ma "Stonera" <bt>')
	elseif command == 'ssra2' then 
		send_command('input /ma "Stonera II" <bt>')
	elseif command == 'ssra3' then
		send_command('input /ma "Stonera III" <bt>') 	
	-- Thunder --
	elseif command == 'stra' then 
		send_command('input /ma "Thundara" <bt>')
	elseif command == 'stra2' then 
		send_command('input /ma "Thundara II" <bt>')
	elseif command == 'stra3' then
		send_command('input /ma "Thundara III" <bt>') 	
	-- Water --
	elseif command == 'swra' then 
		send_command('input /ma "Watera" <bt>')
	elseif command == 'swra2' then 
		send_command('input /ma "Watera II" <bt>')
	elseif command == 'swra3' then
		send_command('input /ma "Watera III" <bt>')	
	-- SLEEPS & ENFEEBS --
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
	elseif command == 'blind' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Blind" <t>')
	elseif command == 'blindb' then 
		send_command('input /ma "Blind" <bt>')
	elseif command == 'silence' then 
		send_command('input /ma "Silence" <t>')	
	elseif command == 'dia2' then 
		send_command('input /ma "Dia II" <t>')		
	elseif command == 'C7' then -- PDT Toggle --
		if Armor == 'PDT' then
			Armor = 'None'
			add_to_chat(123,'PDT Set: [Unlocked]')
		else
			Armor = 'PDT'
			add_to_chat(158,'PDT Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'C10' then -- Idris Toggle --
		if Idris == 'ON' then
			Idris = 'OFF'
			add_to_chat(123,'Idris: [OFF]')
		else
			Idris = 'ON'
			add_to_chat(158,'Idris: [ON]')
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
	elseif command == 'C9' then -- MB Toggle --
		if MB == 'ON' then
			MB = 'OFF'
			add_to_chat(123,'MB: [OFF]')
		else
			MB = 'ON'
			add_to_chat(158,'MB: [ON]')
		end
		status_change(player.status)
	elseif command == 'lockmain' then -- Lock Main Weapon Toggle --
		if Lock_Main == 'ON' then
			Lock_Main = 'OFF'
			add_to_chat(123,'Main Weapon: [Unlocked]')
		else
			Lock_Main = 'ON'
			add_to_chat(158,'Main Weapon: [Locked]')
		end
		status_change(player.status)
	elseif command == 'C8' then -- Distance Toggle --
		if player.target.distance then
			target_distance = math.floor(player.target.distance*10)/10
			add_to_chat(158,'Distance: '..target_distance)
		else
			add_to_chat(123,'No Target Selected')
		end
	elseif command == 'warp' then 
		send_command('input /equip ring1 "Warp Ring"; wait 10;input /item "Warp Ring" <me>; wait 30;input /equip ring1 "Defending Ring"')			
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

function define_geomancy_values()
	geomancy = {
		Frailty = {bonus="Defense Down"},
		Torpor = {bonus="Evasion Down"},
		Languor = {bonus="Magic Evasion Down"},
		Focus = {bonus="Magic Accuracy"},
		Malaise = {bonus="Magic Defense Down"},
		Precision = {bonus="Accuracy"},
		Refresh = {bonus="Refresh"},
		Fade = {bonus="Magic Attack Down"},
		Wilt = {bonus="Attack Down"},
		Vex = {bonus="Magic Accuracy Down"},
		Slip = {bonus="Accuracy Down"},
		Acumen = {bonus="Magic Attack"},
		Fend = {bonus="Magic Defense"},
		Fury = {bonus="Attack"},
		Attunement = {bonus="Magic Evasion"},
		Voidance = {bonus="Evasion"},
		Barrier = {bonus="Defense"},
		Haste = {bonus="Haste"}
		}
end

function display_geomancy_info(spell)
	geoType=nil 
	string.gsub(spell.english.."-","-(.-)-",function(geo) geoType=geo end)
	geoInfo = geomancy[geoType]
	if geoInfo then
		add_to_chat(158, spell.english..' = '..tostring(geoInfo.bonus))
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
	if player.sub_job == 'RDM' then
		set_macro_page(2, 2)
	elseif player.sub_job == 'BLM' then
		set_macro_page(2, 2)
	elseif player.sub_job == 'WHM' then
		set_macro_page(2, 2)
	else
		set_macro_page(2, 2)
	end
end