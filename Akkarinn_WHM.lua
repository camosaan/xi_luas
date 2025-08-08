 function get_sets()
	IdleIndex = 1
	IdleArray = {"Movement","Refresh","Safety"} -- Default Idle Set Is Movement --
	Armor = 'None'
	canceled = false
	DC = false
	Lock_Main = 'OFF' -- Set Default Lock Main Weapon ON or OFF Here --
	Enmity = 'OFF' -- Set Default Enmity Set ON or OFF Here --
	Kiting = 'OFF' -- Set Default Sublimation Kiting ON or OFF Here --
	DT_Mode = 'OFF' -- DT super safe casting mode --	
	Elemental_Staff = 'ON' -- Set Default Precast Elemental Staff ON or OFF Here --
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --

	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV","Cure V","Cure VI"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II","Curaga III","Curaga IV","Curaga V"} -- Curaga Degradation --
	Na_Spells = S{"Paralyna","Silena","Poisona","Blindna","Viruna","Stona","Erase"} -- For Yagrush --
	Conserve_Spells = S{"Raise","Raise II","Raise III","Arise","Reraise","Reraise II","Reraise III","Reraise IV"} -- Conserve MP spell list --		
	sc_map = {SC1 = "LightArts", SC2 = "Celerity", SC3 = "Accession"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --
	
	-- Custom Windower4 init:
	send_command('wait 1; exec akkarinn_settings.txt')	
	send_command('wait 1; exec command_aliases.txt')	
	
	-- Custom Keybinds --
	send_command('bind pageup fillmode') -- 	
	send_command('bind f12 gs c idle') -- Idle Toggle	
	send_command('bind f9 gs c kite') -- Kite Toggle [Heralds in Sublmation Charging]		
	
	send_command('wait 6;input /lockstyleset 15')	
	
	--send_command('bind ^b input /attack <t>; wait 0.1;input //sat youattack shypar; wait 0.1; input //sat youattack bleupup' )
	--send_command('bind ^b input //sat youattack shypar; wait 0.1; input //sat youattack bleupup; wait 0.1; input //sat youattack tizerr' )	
	send_command('bind ^b input //sat youattack shypar; wait 0.1; input //sat youattack bleupup' )	
	
	
	sets.Idle = {
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head={ name="Chironic Hat", augments={'Attack+28','CHR+1','"Refresh"+1','Accuracy+3 Attack+3','Mag. Acc.+12 "Mag.Atk.Bns."+12',}},
		body="Ebers Bliaut +3",
		hands={ name="Chironic Gloves", augments={'Accuracy+1 Attack+1','Mag. Acc.+18','"Refresh"+1','Mag. Acc.+12 "Mag.Atk.Bns."+12',}},
		legs={ name="Assid. Pants +1", augments={'Path: A',}},
		feet={ name="Chironic Slippers", augments={'AGI+3','Pet: STR+6','"Refresh"+2','Accuracy+3 Attack+3','Mag. Acc.+14 "Mag.Atk.Bns."+14',}},
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Sanare Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Alaunus's Cape", augments={'Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Phys. dmg. taken-10%',}},
			}
			
	-- Refresh Set --
	sets.Idle.Refresh = set_combine(sets.Idle,{
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head={ name="Chironic Hat", augments={'Attack+28','CHR+1','"Refresh"+1','Accuracy+3 Attack+3','Mag. Acc.+12 "Mag.Atk.Bns."+12',}},
		body="Ebers Bliaut +3",
		hands={ name="Chironic Gloves", augments={'Accuracy+1 Attack+1','Mag. Acc.+18','"Refresh"+1','Mag. Acc.+12 "Mag.Atk.Bns."+12',}},
		legs={ name="Assid. Pants +1", augments={'Path: A',}},
		feet={ name="Chironic Slippers", augments={'AGI+3','Pet: STR+6','"Refresh"+2','Accuracy+3 Attack+3','Mag. Acc.+14 "Mag.Atk.Bns."+14',}},
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Sanare Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring={name="Stikini Ring +1",bag="Wardrobe 4"},
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Phys. dmg. taken-10%',}},	
			})

	-- Movement Set --
	sets.Idle.Movement = set_combine(sets.Idle,{feet="Herald's Gaiters"})
	
	sets.Idle.Safety = set_combine(sets.Idle,{
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head="Inyanga Tiara +2",
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs="Assiduity Pants +1",
		feet={ name="Chironic Slippers", augments={'AGI+3','Pet: STR+6','"Refresh"+2','Accuracy+3 Attack+3','Mag. Acc.+14 "Mag.Atk.Bns."+14',}},
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Sanare Earring",
		right_ear="Eabani Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Alaunus's Cape", augments={'Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Phys. dmg. taken-10%',}}
			})	

	sets.Idle.DT = set_combine(sets.Idle,{
		main="Malignance Pole",
		sub="Mensch Strap +1",
		ammo="Staunch Tathlum +1",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body="Ebers Bliaut +3",
		hands={ name="Chironic Gloves", augments={'Accuracy+1 Attack+1','Mag. Acc.+18','"Refresh"+1','Mag. Acc.+12 "Mag.Atk.Bns."+12',}},
		legs={ name="Assid. Pants +1", augments={'Path: A',}},
		feet={ name="Chironic Slippers", augments={'AGI+3','Pet: STR+6','"Refresh"+2','Accuracy+3 Attack+3','Mag. Acc.+14 "Mag.Atk.Bns."+14',}},
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Carrier's Sash",
		left_ear="Sanare Earring",
		right_ear="Eabani Earring",
		left_ring="Defending Ring",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Phys. dmg. taken-10%',}},
			})				

	-- Resting Set --
	sets.Resting = {}

	-- PDT Set --
	sets.PDT = {}

	-- Sublimation Set --
	sets.Sublimation = {
		main="Daybreak",
		sub="Thuellaic Ecu +1",
		ammo="Charitoni Sling",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body="Ebers Bliaut +3",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet="Herald's Gaiters",
		neck="Elite Royal Collar",
		waist="Embla Sash",
		left_ear="Etiolation Earring",
		right_ear="Eabani Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back="Moonlight Cape",
			}
			
	-- Sublimation DT Set --
	sets.Sublimation.DT = set_combine(sets.Sublimation,{
		feet={ name="Nyame Sollerets", augments={'Path: B',}},	
			})			

	sets.Precast = {}

	-- Fastcast Set --	
	sets.Precast.FastCast = {
		main="Oranyan",
		sub="Mensch Strap +1",
		ammo="Incantor Stone",
		head="Bunzi's Hat",
		body="Inyanga Jubbah +2",
		hands={ name="Fanatic Gloves", augments={'MP+50','Healing magic skill +8','"Conserve MP"+5','"Fast Cast"+5',}},
		legs="Aya. Cosciales +2",
		feet={ name="Chironic Slippers", augments={'"Fast Cast"+7','CHR+9',}},
		neck={ name="Clr. Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}

	-- Fastcast DT Set --
	sets.Precast.FastCast.DT = set_combine(sets.Precast.FastCast,{})			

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
	
	sets.Precast['Healing Magic'] = set_combine(sets.Precast.FastCast,{legs="Ebers Pant. +3"})

	sets.Precast.Stoneskin = set_combine(sets.Precast.FastCast,{waist="Siegel Sash"})

	-- Cure Precast Set --
	sets.Precast.Cure = {
		main="Oranyan",
		sub="Mensch Strap +1",
		ammo="Incantor Stone",
		head="Bunzi's Hat",
		body="Inyanga Jubbah +2",
		hands={ name="Fanatic Gloves", augments={'MP+50','Healing magic skill +8','"Conserve MP"+5','"Fast Cast"+5',}},
		legs="Aya. Cosciales +2",
		feet={ name="Chironic Slippers", augments={'"Fast Cast"+7','CHR+9',}},
		neck={ name="Clr. Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}
				
	-- Precast Dispelga --	
	sets.Precast.Dispelga = set_combine(sets.Precast.FastCast,{main="Daybreak"})			

	-- Midcast Base Set --
	sets.Midcast = {}

	-- Haste Set --
	sets.Midcast.Haste = set_combine(sets.Precast.FastCast,{
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +5','MND+7',}},
		sub="Ammurapi Shield",
		ammo="Staunch Tathlum +1",
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Magnetic Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})
			
	sets.Midcast.Haste.DT = set_combine(sets.Midcast.Haste,{
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +5','MND+7',}},
		sub="Ammurapi Shield",
		ammo="Staunch Tathlum +1",
		head="Bunzi's Hat",
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands="Bunzi's Gloves",
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Magnetic Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})			
			
	-- Conserve MP Set -- (83% as /SCH)
	sets.Midcast.ConserveMP = set_combine(sets.Precast.FastCast,{
		main="Sucellus",
		sub="Thuellaic Ecu +1",
		ammo="Pemphredo Tathlum",
		head={ name="Vanya Hood", augments={'MND+10','Spell interruption rate down +15%','"Conserve MP"+6',}},
		body="Bunzi's Robe",
		hands={ name="Fanatic Gloves", augments={'MP+50','Healing magic skill +8','"Conserve MP"+5','"Fast Cast"+5',}},
		legs={ name="Vanya Slops", augments={'MND+10','Spell interruption rate down +15%','"Conserve MP"+6',}},
		feet={ name="Kaykaus Boots +1", augments={'Mag. Acc.+20','"Cure" potency +6%','"Fast Cast"+4',}},
		neck="Incanter's Torque",
		waist="Austerity Belt",
		left_ear="Magnetic Earring",
		right_ear="Mendi. Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Fi Follet Cape +1", augments={'Path: A',}},	
			})	

	sets.Midcast.ConserveMP.DT = set_combine(sets.Midcast.ConserveMP,{})				

	-- Cure Set --
	sets.Midcast.Cure = {
		main={ name="Queller Rod", augments={'Healing magic skill +15','"Cure" potency +10%','"Cure" spellcasting time -7%',}},
		sub="Thuellaic Ecu +1",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body="Ebers Bliaut +3",
		hands="Theophany Mitts +3",
		legs="Ebers Pant. +3",
		feet={ name="Kaykaus Boots +1", augments={'Mag. Acc.+20','"Cure" potency +6%','"Fast Cast"+4',}},
		neck={ name="Clr. Torque +1", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear="Magnetic Earring",
		right_ear="Mendi. Earring",
		left_ring="Naji's Loop",
		right_ring="Lebeche Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}

	-- Cure Enmity Set --
	sets.Midcast.Cure.Enmity = set_combine(sets.Midcast.Cure,{})
	
	-- Cure DT Set --
	sets.Midcast.Cure.DT = set_combine(sets.Midcast.Cure,{
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head="Bunzi's Hat",
		body="Ebers Bliaut +3",
		hands={ name="Chironic Gloves", augments={'"Cure" potency +11%','Mag. Acc.+11','"Mag.Atk.Bns."+1',}},
		legs="Ebers Pant. +3",
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Plat. Mog. Belt",
		left_ear="Magnetic Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring="Freke Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Spell interruption rate down-10%',}},
			})	
	
	-- Cure w/ Weather Set --
	sets.Midcast.CureWeather = {
		main="Chatoyant Staff",
		sub="Achaq Grip",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body="Ebers Bliaut +3",
		hands="Theophany Mitts +3",
		legs="Ebers Pant. +3",
		feet={ name="Kaykaus Boots +1", augments={'Mag. Acc.+20','"Cure" potency +6%','"Fast Cast"+4',}},
		neck={ name="Clr. Torque +1", augments={'Path: A',}},
		waist="Hachirin-no-Obi",
		left_ear="Magnetic Earring",
		right_ear="Mendi. Earring",
		left_ring="Naji's Loop",
		right_ring="Lebeche Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Spell interruption rate down-10%',}},
			}

	-- Cure w/ Weather DT Set --	
	sets.Midcast.CureWeather.DT = set_combine(sets.Midcast.CureWeather,{
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head="Bunzi's Hat",
		body="Ebers Bliaut +3",
		hands={ name="Chironic Gloves", augments={'"Cure" potency +11%','Mag. Acc.+11','"Mag.Atk.Bns."+1',}},
		legs="Ebers Pant. +3",
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Hachirin-no-Obi",
		left_ear="Magnetic Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring="Freke Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Spell interruption rate down-10%',}},
			})	

	-- Curaga Set --
	sets.Midcast.Curaga = {
		main={ name="Queller Rod", augments={'Healing magic skill +15','"Cure" potency +10%','"Cure" spellcasting time -7%',}},
		sub="Thuellaic Ecu +1",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body="Theo. Bliaut +3",
		hands="Theophany Mitts +3",
		legs="Ebers Pant. +3",
		feet={ name="Kaykaus Boots +1", augments={'Mag. Acc.+20','"Cure" potency +6%','"Fast Cast"+4',}},
		neck={ name="Clr. Torque +1", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear="Magnetic Earring",
		right_ear="Mendi. Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Spell interruption rate down-10%',}},
			}

	-- Curaga Enmity Set --
	sets.Midcast.Curaga.Enmity = set_combine(sets.Midcast.Curaga,{})
	
	-- Curaga DT Set --
	sets.Midcast.Curaga.DT = set_combine(sets.Midcast.Curaga,{
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head="Bunzi's Hat",
		body="Theo. Bliaut +3",
		hands={ name="Chironic Gloves", augments={'"Cure" potency +11%','Mag. Acc.+11','"Mag.Atk.Bns."+1',}},
		legs="Ebers Pant. +3",
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Plat. Mog. Belt",
		left_ear="Magnetic Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring="Freke Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Spell interruption rate down-10%',}},
			})	
	
	-- Curaga w/ Weather Set --
	sets.Midcast.CuragaWeather = {
		main="Chatoyant Staff",
		sub="Achaq Grip",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body="Theo. Bliaut +3",
		hands="Theophany Mitts +3",
		legs="Ebers Pant. +3",
		feet={ name="Kaykaus Boots +1", augments={'Mag. Acc.+20','"Cure" potency +6%','"Fast Cast"+4',}},
		neck={ name="Clr. Torque +1", augments={'Path: A',}},
		waist="Hachirin-no-Obi",
		left_ear="Magnetic Earring",
		right_ear="Mendi. Earring",
		left_ring="Naji's Loop",
		right_ring="Menelaus's Ring",
		back="Twilight Cape",
			}		

	-- Curaga w/ Weather DT Set --
	sets.Midcast.CuragaWeather.DT = set_combine(sets.Midcast.CuragaWeather,{
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head="Bunzi's Hat",
		body="Theo. Bliaut +3",
		hands={ name="Chironic Gloves", augments={'"Cure" potency +11%','Mag. Acc.+11','"Mag.Atk.Bns."+1',}},
		legs="Ebers Pant. +3",
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Hachirin-no-Obi",
		left_ear="Magnetic Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring="Freke Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Spell interruption rate down-10%',}},
			})	

	-- Enhancing Set --
	sets.Midcast['Enhancing Magic'] = {
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +5','MND+7',}},
		sub="Ammurapi Shield",
		ammo="Staunch Tathlum +1",
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Mimir Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}

	-- Enhancing DT Set --
	sets.Midcast['Enhancing Magic'].DT = set_combine(sets.Midcast['Enhancing Magic'],{
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +5','MND+7',}},
		sub="Ammurapi Shield",
		ammo="Staunch Tathlum +1",
		head="Bunzi's Hat",
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands="Bunzi's Gloves",
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet="Theo. Duckbills +3",
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Mimir Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})			

	-- Barspell Set --
	sets.Midcast.Bar = {
		main="Beneficus",
		sub="Ammurapi Shield",
		ammo="Staunch Tathlum +1",
		head="Ebers Cap +3",
		body="Ebers Bliaut +3",
		hands="Ebers Mitts +3",
		legs={ name="Piety Pantaln. +3", augments={'Enhances "Afflatus Misery" effect',}},
		feet="Ebers Duckbills +3",
		neck="Elite Royal Collar",
		waist="Embla Sash",
		left_ear="Magnetic Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}

	-- Barspell DT Set --
	sets.Midcast.Bar.DT = set_combine(sets.Midcast.Bar,{})
			
	-- Regen Set --
	sets.Midcast.Regen = set_combine(sets.Midcast.Haste,{main="Bolelabunga", head="Inyanga Tiara +2", body="Piety Bliaut +3", hands="Ebers Mitts +3", legs="Th. Pant. +3"})
	
	-- Regen DT Set --
	sets.Midcast.Regen.DT = set_combine(sets.Midcast.Regen,{})	

	-- Stoneskin Set --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast.Haste,{neck="Nodens Gorget", waist="Siegel Sash", legs="Shedir Seraweels", ear2="Earthcry Earring"})
	
	-- Aquaveil Set --
	sets.Midcast.Aquaveil = set_combine(sets.Midcast.Haste,{head="Chironic Hat", legs="Shedir Seraweels", waist="Emphatikos Rope"})
	
	-- Aquaveil DT Set --
	sets.Midcast.Aquaveil.DT = set_combine(sets.Midcast.Haste,{
		head="Chironic Hat", legs="Shedir Seraweels", waist="Emphatikos Rope"
			})	

	-- Na Set --
	sets.Midcast.Na = set_combine(sets.Midcast.Haste,{
		main="Yagrush",
		sub="Thuellaic Ecu +1",
		ammo="Incantor Stone",
		head="Ebers Cap +3",
		body="Inyanga Jubbah +2",
		hands="Ebers Mitts +3",
		legs="Ebers Pant. +3",
		feet={ name="Chironic Slippers", augments={'"Fast Cast"+7','CHR+9',}},
		neck={ name="Clr. Torque +1", augments={'Path: A',}},
		waist="Witful Belt",
		left_ear="Magnetic Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring={ name="Gelatinous Ring +1", augments={'Path: A',}},
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})
	
	-- Na DT Set --
	sets.Midcast.Na.DT = set_combine(sets.Midcast.Na,{})	

	-- Cursna Set --
	sets.Midcast.Cursna = set_combine(sets.Midcast.Haste,{
		main="Yagrush",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head={ name="Vanya Hood", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		body="Ebers Bliaut +3",
		hands={ name="Fanatic Gloves", augments={'MP+50','Healing magic skill +8','"Conserve MP"+5','"Fast Cast"+5',}},
		legs="Th. Pant. +3",
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Debilis Medallion",
		waist="Bishop's Sash",
		left_ear="Meili Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Haoma's Ring",
		right_ring="Menelaus's Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})
			
	-- Cursna DT Set --
	sets.Midcast.Cursna.DT = set_combine(sets.Midcast.Cursna,{
		main="Yagrush",
		sub="Genmei Shield",
		ammo="Staunch Tathlum +1",
		head="Bunzi's Hat",
		body="Bunzi's Robe",
		hands={ name="Fanatic Gloves", augments={'MP+50','Healing magic skill +8','"Conserve MP"+5','"Fast Cast"+5',}},
		legs="Th. Pant. +3",
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Debilis Medallion",
		waist="Plat. Mog. Belt",
		left_ear="Meili Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Haoma's Ring",
		right_ring="Menelaus's Ring",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})			

	-- Divine Set --
	sets.Midcast['Divine Magic'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Ebers Cap +3",
		body="Theo. Bliaut +3",
		hands="Inyan. Dastanas +2",
		legs="Th. Pant. +3",
		feet="Ebers Duckbills +3",
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}

	-- Banish Set --
	sets.Midcast.Banish = set_combine(sets.Midcast['Divine Magic'],{})

	-- Holy Set --
	sets.Midcast.Holy = set_combine(sets.Midcast['Divine Magic'],{
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Bunzi's Hat",
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
		neck="Baetyl Pendant",
		waist="Orpheus's Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})
			
	sets.Midcast['Holy II'] = set_combine(sets.Midcast['Divine Magic'],{})			
	
	-- Enfeebling Set --
	sets.Midcast['Enfeebling Magic'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Ebers Cap +3",
		body="Theo. Bliaut +3",
		hands="Ebers Mitts +3",
		legs={ name="Chironic Hose", augments={'Mag. Acc.+30','Spell interruption rate down -1%','MND+9',}},
		feet="Theo. Duckbills +3",
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}
			
	-- Enfeebling DT Set --
	sets.Midcast['Enfeebling Magic'].DT = set_combine(sets.Midcast['Enfeebling Magic'],{
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Ebers Cap +3",
		body="Theo. Bliaut +3",
		hands="Ebers Mitts +3",
		legs={ name="Chironic Hose", augments={'Mag. Acc.+30','Spell interruption rate down -1%','MND+9',}},
		feet="Theo. Duckbills +3",
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			})			

	-- Dark Magic Set --
	sets.Midcast['Dark Magic'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Ebers Cap +3",
		body="Theo. Bliaut +3",
		hands="Inyan. Dastanas +2",
		legs="Th. Pant. +3",
		feet="Theo. Duckbills +3",
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}
			
	-- Elemental  Magic Set --
	sets.Midcast['Elemental Magic'] = {
		main="Bunzi's Rod",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Bunzi's Hat",
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
		neck="Sibyl Scarf",
		waist="Orpheus's Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Shiva Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}			

	-- Impact Set --
	sets.Midcast.Impact = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		body="Twilight Cloak",
		hands="Inyan. Dastanas +2",
		legs="Th. Pant. +3",
		feet="Theo. Duckbills +3",
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear={ name="Ebers Earring +1", augments={'System: 1 ID: 1676 Val: 0','Accuracy+14','Mag. Acc.+14','Damage taken-5%',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Alaunus's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10',}},
			}
	
	-- Dispelga (Daybreak) Set --			
			
	sets.Midcast.Dispelga = set_combine(sets.Midcast['Enfeebling Magic'],{main="Daybreak",sub="Ammurapi Shield"})		

	-- JA Sets --
	sets.JA = {}
	sets.JA.Benediction = {body="Piety Bliaut +3"}
	sets.JA.Martyr = {}
	sets.JA.Devotion = {head="Piety Cap +1"}

	-- Divine Caress Set --
	sets['Divine Caress'] = {
		hands="Ebers Mitts +3",
		back="Mending Cape"
			}

	-- Melee Set --
	sets.Melee = set_combine(sets.Midcast.Haste,{
		ammo="Staunch Tathlum +1",
		head={ name="Blistering Sallet +1", augments={'Path: A',}},
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs="Aya. Cosciales +2",
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear="Eabani Earring",
		left_ring="Chirich Ring +1",
		right_ring="Hetairoi Ring",
		back="Moonlight Cape",	
			})

	-- WS Base Set --
	sets.WS = {}
	sets.WS['Hexa Strike'] = {}
	
	sets.WS['Mystic Boon'] = {
		ammo="Crepuscular Pebble",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Rep. Plat. Medal",
		waist="Grunfeld Rope",
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Malignance Earring",
		left_ring="Epaminondas's Ring",
		right_ring="Karieyh Ring",
		back="Moonlight Cape",
			}
			
	sets.WS.Dagan = {}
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
	if midaction() then
		canceled = true
		return
	elseif spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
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
	elseif Na_Spells:contains(spell.english) then -- Auto Divine Caress --
		if windower.ffxi.get_ability_recasts()[32] < 1 and (spell.target.type == 'PLAYER' or spell.target.name == player.name) and not buffactive.amnesia and not buffactive.charm and spell.english ~= "Erase" then
			cancel_spell()
			send_command('input /ja "Divine Caress" <me>;wait 1.7;input /ma "'..spell.english..'" '..spell.target.name)
		end
	elseif buffactive['Light Arts'] or buffactive['Addendum: White'] then
		if spell.english == 'Light Arts' and not buffactive['Addendum: White'] then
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
		if spell.english == 'Dark Arts' and not buffactive['Addendum: Black'] then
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
	if canceled then
		return
	elseif spell.action_type == 'Magic' then
		if buffactive.silence or spell.target.distance > 16+target_distance then -- Cancel Magic or Ninjutsu If You Are Silenced or Out of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Silenced or Out of Casting Range]')
			return
		else
			if spell.english:startswith('Cur') and spell.english ~= "Cursna" then
				equip(sets.Precast.Cure)
			elseif spell.english == 'Dispelga' then
				equip(sets.Precast.Dispelga)					
			elseif spell.english == "Stoneskin" then
				equip(sets.Precast[spell.english])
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
			if DT_Mode == 'ON' then
				equip(sets.Precast.FastCast.DT)
			end
		end
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
			equip(sets.JA[spell.english])
		end
	elseif spell.type == "WeaponSkill" then
		if player.status ~= 'Engaged' then -- Cancel WS If You Are Not Engaged. Can Delete It If You Don't Need It --
			cancel_spell()
			add_to_chat(123,'Unable To Use WeaponSkill: [Disengaged]')
			return
		else
			if sets.WS[spell.english] then
				equip(sets.WS[spell.english])
			end
		end
	elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
	end
end

function midcast(spell,action)
	equipSet = {}
	if spell.action_type == 'Magic' then
		equipSet = sets.Midcast
		if Na_Spells:contains(spell.english) then
			equipSet = equipSet.Na
			if DC then
				equipSet = set_combine(equipSet,sets['Divine Caress'])
			end
		elseif Conserve_Spells:contains(spell.english) or spell.english:startswith('Teleport') or spell.english:startswith('Recall') then
			equipSet = equipSet.ConserveMP			
		elseif spell.english:startswith('Cur') and spell.english ~= "Cursna" then
			if spell.english:startswith('Cure') then
				if Enmity == 'ON' then
					equipSet = equipSet.Cure.Enmity
				else
					equipSet = equipSet.Cure
				end
			elseif spell.english:startswith('Cura') then
				if Enmity == 'ON' then
					equipSet = equipSet.Curaga.Enmity
				else
					equipSet = equipSet.Curaga
				end
			end
			if world.day_element == spell.element then
				equipSet = set_combine(equipSet,{waist="Hachirin-no-obi"})				
			end
			if world.weather_element == spell.element then
				if spell.english:startswith('Cure') and spell.english ~= "Cursna" then
					equipSet = set_combine(equipSet,sets.Midcast.CureWeather)	
				elseif spell.english:startswith('Cura') and spell.english ~= "Cursna" then
					equipSet = set_combine(equipSet,sets.Midcast.CuragaWeather)	
				end	
			end	
		elseif spell.english == "Auspice" then -- Equip AF3 feet for enhanced Auspice --
			equipSet = set_combine(equipSet,{feet="Ebers Duckbills +3"})			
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
		elseif spell.english:startswith('Bar') then
			equipSet = equipSet.Bar
		elseif spell.english:startswith('Regen') then
			equipSet = equipSet.Regen
		elseif spell.english:startswith('Banish') then
			equipSet = equipSet.Banish
			if world.day_element == spell.element or world.weather_element == spell.element then
				equipSet = set_combine(equipSet,{back="Twilight Cape",waist="Hachirin-no-obi"})
			end
		elseif spell.english:startswith('Holy') then
			equipSet = equipSet.Holy
			if world.day_element == spell.element or world.weather_element == spell.element then
				equipSet = set_combine(equipSet,{back="Twilight Cape",waist="Hachirin-no-obi"})
			end
		elseif spell.english:startswith('Reraise') then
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
		elseif spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:startswith('Blink') or spell.english:endswith('storm') then
			equipSet = equipSet.Haste						
		else
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end 
			if equipSet[spell.skill] then
				equipSet = equipSet[spell.skill]
			end
			if equipSet[spell.type] then
				equipSet = equipSet[spell.type]
			end
		end
	elseif equipSet[spell.english] then
		equipSet = equipSet[spell.english]
	end 
	if DT_Mode == 'ON' and equipSet.DT then
		equipSet = equipSet.DT
	end
	equip(equipSet)
end

function aftercast(spell,action)
	if canceled then
		canceled = false
		return
	else
		if not spell.interrupted then
			if spell.type == "WeaponSkill" then
				send_command('wait 0.2;gs c TP')
			elseif spell.english == "Repose" or spell.english == "Sleep II" then -- Repose & Sleep II Countdown --
				send_command('wait 60;input /echo Sleep Effect: [WEARING OFF IN 30 SEC.];wait 15;input /echo Sleep Effect: [WEARING OFF IN 15 SEC.];wait 10;input /echo Sleep Effect: [WEARING OFF IN 5 SEC.]')
			elseif spell.english == "Sleep" or spell.english == "Sleepga" then -- Sleep & Sleepga Countdown --
				send_command('wait 30;input /echo Sleep Effect: [WEARING OFF IN 30 SEC.];wait 15;input /echo Sleep Effect: [WEARING OFF IN 15 SEC.];wait 10;input /echo Sleep Effect: [WEARING OFF IN 5 SEC.]')
			elseif spell.english == 'Asylum' then
				send_command('input /party ~:: [Asylum Active] ::~')
				send_command('wait 25; input /party ~:: [Asylum off in 5 SECONDS] <call15> ::~; wait 5; input /party ~:: [Asylum OFF] ::~')
				send_command('timers create "Asylum" 30 down')		
			elseif spell.english == "Banish III" then -- Banish III Countdown --
				send_command('wait 35;input /echo Banish Effect: [WEARING OFF IN 10 SEC.]')
			end
		end
		status_change(player.status)
	end
end

function status_change(new,old)
	check_equip_lock()
	if Armor == 'PDT' then
		equip(sets.PDT)
	elseif new == 'Engaged' then
		equip(sets.Melee)
	elseif new == 'Idle' then
		equipSet = sets.Idle
		if equipSet[IdleArray[IdleIndex]] then
			equipSet = equipSet[IdleArray[IdleIndex]]
		end
		if buffactive['Reive Mark'] then -- Equip Arciela's Grace +1 During Reive --
			equipSet = set_combine(equipSet,{})
		end
		if DT_Mode == 'ON' then
			equipSet = sets.Idle.DT
		end
		if buffactive["Sublimation: Activated"] then
			if DT_Mode == 'ON' then
				equipSet = sets.Sublimation.DT
			else		
				equipSet = sets.Sublimation
			end	
			if Kiting == 'ON' then
				equipSet = set_combine(equipSet,{"Herald's Gaiters"})
			end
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
	elseif buff == 'divine caress' then
		DC = gain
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
	if command == 'C1' then -- Enmity Toggle --
		if Enmity == 'ON' then
			Enmity = 'OFF'
			add_to_chat(123,'Enmity Set: [OFF]')
		else
			Enmity = 'ON'
			add_to_chat(158,'Enmity Set: [ON]')
		end
		status_change(player.status)
	elseif command == 'kite' then -- Kiting Toggle --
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
	elseif command == 'lockmain' then -- Lock Main Weapon Toggle --
		if Lock_Main == 'ON' then
			Lock_Main = 'OFF'
			add_to_chat(123,'Main Weapon: [Unlocked]')
		else
			Lock_Main = 'ON'
			add_to_chat(158,'Main Weapon: [Locked]')
		end
		status_change(player.status)
	elseif command == 'dtmode' then -- DT Mode --
		if DT_Mode == 'ON' then
			DT_Mode = 'OFF'
			add_to_chat(123,'DT Mode: [Disabled]')
		else
			DT_Mode = 'ON'
			add_to_chat(158,'DT Mode: [Enabled]')
		end
		status_change(player.status)		
	elseif command == 'C8' then -- Distance Toggle --
		if player.target.distance then
			target_distance = math.floor(player.target.distance*10)/10
			add_to_chat(158,'Distance: '..target_distance)
		else
			add_to_chat(123,'No Target Selected')
		end
	elseif command == 'idle' then -- Idle Toggle
		IdleIndex = (IdleIndex % #IdleArray) + 1
		add_to_chat(158,'Idle Set: '..IdleArray[IdleIndex])
		status_change(player.status)
	elseif command == 'TP' then
		add_to_chat(158,'TP Return: '..tostring(player.tp))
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
	elseif buffactive["Light Arts"] or buffactive["Addendum: White"] then
		return originalCost*.9
	elseif buffactive["Dark Arts"] or buffactive["Addendum: Black"] then
		return originalCost*1.1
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
	if player.sub_job == 'SCH' then
		set_macro_page(3, 5)
	elseif player.sub_job == 'BLM' then
		set_macro_page(3, 5)
	elseif player.sub_job == 'RDM' then
		set_macro_page(3, 5)
	elseif player.sub_job == 'DNC' then
		set_macro_page(3, 5)
	elseif player.sub_job == 'NIN' then
		set_macro_page(3, 5)
	else
		set_macro_page(3, 5)
	end
end