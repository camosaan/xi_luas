function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For Magic. Default ACC Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below --
	IdleIndex = 1
	IdleArray = {"Movement","Refresh"} -- Default Idle Set Is Movement --
	Armor = 'None'
	StunIndex = 0
	Lock_Main = 'OFF' -- Set Default Lock Main Weapon ON or OFF Here --
	Obi = 'ON' -- Turn Default Obi ON or OFF Here --
	LowNuke = 'OFF' -- Set Default Low Tier Nuke ON or OFF Here --
	MB = 'OFF' -- Set Default MB ON or OFF Here --
	Vag_Mode = 'OFF' -- Controls Vagury specific sets for objectives --
	Elemental_Staff = 'ON' -- Set Default Precast Elemental Staff ON or OFF Here --
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --

	-- AutoExec Loader by Job:
	send_command('ae load shypar_sch')
	send_command('wait 1; exec eliissa_settings.txt')
	send_command('wait 1; exec command_aliases.txt')
	
	Na_Spells = S{"Paralyna","Cursna","Silena","Poisona","Blindna","Viruna","Stona","Erase"}	
	
	Low_Tier_Spells = S{
			'Fire','Aero','Water','Blizzard','Stone','Thunder','Fire II','Aero II','Water II',
			'Blizzard II','Stone II','Thunder II'}
			
	send_command('wait 6;input /lockstyleset 6')			

	Non_Obi_Spells = S{
			'Burn','Choke','Drown','Frost','Rasp','Shock','Impact','Anemohelix','Cryohelix',
			'Geohelix','Hydrohelix','Ionohelix','Luminohelix','Noctohelix','Pyrohelix'}

	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II"} -- Curaga Degradation --
	sc_map = {SC1 = "LightArts", SC2 = "Perpetuance", SC3 = "Accession"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {}
	
	-- Idle Sets --
	sets.Idle.Refresh = {
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Homiliary",
		head={ name="Chironic Hat", augments={'CHR+7','"Dual Wield"+2','"Refresh"+2','Accuracy+6 Attack+6',}},
		body="Jhakri Robe +2",
		hands="Volte Gloves",
		legs="Assid. Pants +1",
		feet={ name="Chironic Slippers", augments={'Attack+4','MND+5','"Refresh"+2','Mag. Acc.+18 "Mag.Atk.Bns."+18',}},
		neck="Loricate Torque +1",
		waist="Fucho-no-Obi",
		left_ear="Sanare Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','Latent effect: "Refresh"+1',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			}
	
	sets.Idle.Movement = set_combine(sets.Idle.Refresh,{})
	
	sets.Resting = set_combine(sets.Idle.Movement,{})

	-- PDT Set --
	sets.PDT = {}

	-- Sublimation Set --
	sets.Sublimation = {
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Homiliary",
		head={ name="Chironic Hat", augments={'CHR+7','"Dual Wield"+2','"Refresh"+2','Accuracy+6 Attack+6',}},
		body="Jhakri Robe +2",
		hands="Volte Gloves",
		legs="Assid. Pants +1",
		feet={ name="Chironic Slippers", augments={'Attack+4','MND+5','"Refresh"+2','Mag. Acc.+18 "Mag.Atk.Bns."+18',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Sanare Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','Latent effect: "Refresh"+1',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			}

	sets.Precast = {}
	-- Fastcast Set (empty = To Fix Club/Staff Issue) --
	sets.Precast.FastCast = {
		main="Sucellus",
		sub="Chanter's Shield",
		ammo="Sapience Orb",
		head="Nahtirah Hat",
		body={ name="Merlinic Jubbah", augments={'STR+5','"Fast Cast"+7','Mag. Acc.+17 "Mag.Atk.Bns."+17',}},
		hands={ name="Gende. Gages +1", augments={'Phys. dmg. taken -4%','Magic dmg. taken -3%','Song spellcasting time -5%',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Merlinic Crackows", augments={'Mag. Acc.+9','"Fast Cast"+6','CHR+2','"Mag.Atk.Bns."+7',}},
		neck="Voltsurge Torque",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Kishar Ring",
		right_ring="Stikini Ring +1",
		back={ name="Fi Follet Cape +1", augments={'Path: A',}},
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

	-- Precast Enhancing Magic --
	sets.Precast['Enhancing Magic'] = set_combine(sets.Precast.FastCast,{})

	-- Precast Cure Set --
	sets.Precast.Cure = set_combine(sets.Precast.FastCast,{})

	-- Midcast Base Set --
	sets.Midcast = {}

	-- Haste Set --
	sets.Midcast.Haste = set_combine(sets.Precast.FastCast,{
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +6','Mag. Acc.+19',}},
		sub="Ammurapi Shield",
		ammo="Sapience Orb",
		head={ name="Telchine Cap", augments={'"Cure" potency +6%','Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'"Conserve MP"+3','Enh. Mag. eff. dur. +10',}},
		feet="Peda. Loafers +1",
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Fi Follet Cape +1", augments={'Path: A',}},
			})

	-- Cure Set --
	sets.Midcast.Cure = {
		main="Daybreak",
		sub="Sors Shield",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Sacro Cord",
		left_ear="Meili Earring",
		right_ear="Mendi. Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back="Tempered Cape +1",
			}
			
	-- Cure Set --
	sets.Midcast.CureWeather = {
		main="Chatoyant Staff",
		sub="Achaq Grip",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Debilis Medallion",
		waist="Korin Obi",
		left_ear="Meili Earring",
		right_ear="Mendi. Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back="Twilight Cape",
			}			

	-- Curaga Set --
	sets.Midcast.Curaga = {
		main="Daybreak",
		sub="Sors Shield",
		ammo="Esper Stone +1",
		head={ name="Telchine Cap", augments={'"Cure" potency +6%','Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		neck="Debilis Medallion",
		waist="Korin Obi",
		left_ear="Meili Earring",
		right_ear="Mendi. Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back="Twilight Cape",
			}	

	-- Curaga Set --
	sets.Midcast.CuragaWeather = {
		main="Chatoyant Staff",
		sub="Achaq Grip",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		neck="Debilis Medallion",
		waist="Korin Obi",
		left_ear="Meili Earring",
		right_ear="Mendi. Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back="Twilight Cape",
			}	
			
	-- Enhancing Magic --
	sets.Midcast['Enhancing Magic'] = {
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +6','Mag. Acc.+19',}},
		sub="Ammurapi Shield",
		ammo="Sapience Orb",
		head={ name="Telchine Cap", augments={'"Cure" potency +6%','Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs="Shedir Seraweels",
		feet={ name="Telchine Pigaches", augments={'DEF+19','Song spellcasting time -6%','Enh. Mag. eff. dur. +9',}},
		neck="Incanter's Torque",
		waist="Embla Sash",
		left_ear="Mimir Earring",
		right_ear="Andoaa Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Fi Follet Cape +1", augments={'Path: A',}},
			}

	-- Dispelga (Daybreak) Set --				
	sets.Midcast.Dispelga = set_combine(sets.Midcast['Enfeebling Magic'],{main="Daybreak"})		

	-- Stoneskin Set --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast.Haste,{ear2="Earthcry Earring", neck="Nodens Gorget", legs="Shedir Seraweels", waist="Siegel Sash"})
	
	-- Aquaveil Set --
	sets.Midcast.Aquaveil = set_combine(sets.Midcast.Haste,{head={ name="Chironic Hat", augments={'CHR+7','"Dual Wield"+2','"Refresh"+2','Accuracy+6 Attack+6',}}, waist="Emphatikos Rope", legs="Shedir Seraweels"})	

	-- Refresh Set --
	sets.Midcast.Refresh = set_combine(sets.Midcast.Haste,{feet="Inspirited Boots"})	

	-- Cursna Set --
	sets.Midcast.Cursna = set_combine(sets.Midcast.Haste,{
		main={ name="Gada", augments={'Enh. Mag. eff. dur. +6','Mag. Acc.+19',}},
		sub="Chanter's Shield",
		ammo="Esper Stone +1",
		head={ name="Vanya Hood", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands={ name="Vanya Cuffs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		legs={ name="Vanya Slops", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Debilis Medallion",
		waist="Bishop's Sash",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Haoma's Ring",
		right_ring="Menelaus's Ring",
		back="Tempered Cape +1",
			})

	-- Regen Set --
	sets.Midcast.Regen = {
		main={ name="Pedagogy Staff", augments={'Path: C',}},
		sub="Enki Strap",
		ammo="Sapience Orb",
		head="Arbatel Bonnet +1",
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'"Conserve MP"+3','Enh. Mag. eff. dur. +10',}},
		feet={ name="Telchine Pigaches", augments={'DEF+19','Song spellcasting time -6%','Enh. Mag. eff. dur. +9',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Bookworm's Cape", augments={'INT+3','MND+4','Helix eff. dur. +20','"Regen" potency+10',}},
			}
			
	-- Healing Set --
	sets.Midcast['Healing Magic']= {
		 main="Akademos",
		sub="Clemency Grip",
		range="Angel Lyre",
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		body="Zendik Robe",
		hands={ name="Gende. Gages +1", augments={'Phys. dmg. taken -4%','Song spellcasting time -5%',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Chironic Slippers", augments={'Mag. Acc.+13','"Fast Cast"+7',}},
		neck="Voltsurge Torque",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}	

	-- Na Set --
	sets.Midcast.Na = set_combine(sets.Midcast.Haste,{ main="Akademos", sub="Clemency Grip"})				

	-- Stun Sets --
	sets.Midcast.Stun = {
		main={ name="Rubicundity", augments={'Mag. Acc.+6','"Mag.Atk.Bns."+7','Dark magic skill +7',}},
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Mallquis chapeau +2",
		body="Jhakri Robe +2",
		hands="Geo. Mitaines +2",
		legs="Azimuth Tights +1",
		feet="Jhakri Pigaches +2",
		back={ name="Nantosuelta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Fast Cast"+10','Phys. dmg. taken-6%',}},
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Evanescence Ring"
			}
			
	sets.Midcast.Stun.MidACC = set_combine(sets.Midcast.Stun,{})
	
	sets.Midcast.Stun.HighACC = set_combine(sets.Midcast.Stun.MidACC,{})

	-- Dark Magic Sets --
	sets.Midcast['Dark Magic'] = {
		main={ name="Rubicundity", augments={'Mag. Acc.+6','"Mag.Atk.Bns."+7','Dark magic skill +7',}},
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Mall. Chapeau +2",
		body="Jhakri Robe +2",
		hands="Mallquis Cuffs +2",
		legs="Mallquis Trews +2",
		feet="Mallquis Clogs +2",
		neck="Erra Pendant",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Evanescence Ring",
		back="Shadow Mantle"
			}

	sets.Midcast['Dark Magic'].MidACC = set_combine(sets.Midcast['Dark Magic'],{})
	
	sets.Midcast['Dark Magic'].HighACC = set_combine(sets.Midcast['Dark Magic'].MidACC,{})

	-- Low Tier Set --
	sets.LowNuke = {}

	-- MB Set --
	sets.MB = {
		main="Bunzi's Rod",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head={ name="Peda. M.Board +3", augments={'Enh. "Altruism" and "Focalization"',}},
		body="Agwu's Robe",
		hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		legs="Agwu's Slops",
		feet="Agwu's Pigaches",
		neck={ name="Argute Stole +1", augments={'Path: A',}},
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Mujin Band",
		back={ name="Bookworm's Cape", augments={'INT+3','MND+4','Helix eff. dur. +20','"Regen" potency+10',}},
			}

	-- Helix's Set --
	sets.Helix = {
		main="Bunzi's Rod",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head={ name="Peda. M.Board +3", augments={'Enh. "Altruism" and "Focalization"',}},
		body="Agwu's Robe",
		hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		legs="Agwu's Slops",
		feet="Agwu's Pigaches",
		neck={ name="Argute Stole +1", augments={'Path: A',}},
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Mujin Band",
		back={ name="Bookworm's Cape", augments={'INT+3','MND+4','Helix eff. dur. +20','"Regen" potency+10',}},
			}

	-- Helix's MB Set --
	sets.MB.Helix = {
		main="Bunzi's Rod",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head={ name="Peda. M.Board +3", augments={'Enh. "Altruism" and "Focalization"',}},
		body="Agwu's Robe",
		hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		legs="Agwu's Slops",
		feet="Agwu's Pigaches",
		neck={ name="Argute Stole +1", augments={'Path: A',}},
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Mujin Band",
		back={ name="Bookworm's Cape", augments={'INT+3','MND+4','Helix eff. dur. +20','"Regen" potency+10',}},
			}			

	-- Elemental Sets --
	sets.Midcast['Elemental Magic'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head={ name="Peda. M.Board +3", augments={'Enh. "Altruism" and "Focalization"',}},
		body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet={ name="Amalric Nails +1", augments={'Mag. Acc.+20','"Mag.Atk.Bns."+20','"Conserve MP"+7',}},
		neck={ name="Argute Stole +1", augments={'Path: A',}},
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Shiva Ring +1",
		back={ name="Bookworm's Cape", augments={'INT+3','MND+4','Helix eff. dur. +20','"Regen" potency+10',}},
			}
						
	sets.Midcast['Elemental Magic'].MidACC = set_combine(sets.Midcast['Elemental Magic'],{})
	
	sets.Midcast['Elemental Magic'].HighACC = set_combine(sets.Midcast['Elemental Magic'].MidACC,{})
	
	-- Vagury Sets --			
	sets.Midcast.Vag = {
		main="Prelatic Pole",
		sub="Achaq Grip",
		ammo="Esper Stone +1",
		head="Shedir Turban",
		body={ name="Peda. Gown +1", augments={'Enhances "Enlightenment" effect',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		legs="Shedir Seraweels",
		feet="Battlecast Gaiters",
		neck="Loricate Torque +1",
		waist="Carrier's Sash",
		left_ear="Sanare Earring",
		right_ear="Genmei Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back="Shadow Mantle"
			}	

	-- Enfeebling Sets --
	sets.Midcast['Enfeebling Magic'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Jhakri Coronal +2",
		body="Mallquis Saio +2",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet="Mallquis Clogs +2",
		neck="Erra Pendant",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			}
	
	sets.Midcast['Enfeebling Magic'].MidACC =  set_combine(sets.Midcast['Enfeebling Magic'],{})
	
	sets.Midcast['Enfeebling Magic'].HighACC = set_combine(sets.Midcast['Enfeebling Magic'].MidACC,{})

	-- Impact --
	sets.Midcast.Impact = {
			body="Twilight Cloak"}

	-- Elemental Obi/Twilight Cape --
	sets.Obi = {waist="Hachirin-no-Obi"}
	sets.Obi.Lightning = {waist="Hachirin-no-Obi"}
	sets.Obi.Water = {waist="Hachirin-no-Obi"}
	sets.Obi.Fire = {waist="Hachirin-no-Obi"}
	sets.Obi.Ice = {waist="Hachirin-no-Obi"}
	sets.Obi.Wind = {waist="Hachirin-no-Obi"}
	sets.Obi.Earth = {waist="Hachirin-no-Obi"}
	sets.Obi.Light = {waist="Korin Obi"}
	sets.Obi.Dark = {waist="Anrin Obi"}

	-- JA Sets --
	sets.JA = {}
	sets.JA['Tabula Rasa'] = {legs="Peda. Pants +1"}

	-- Perpetuance --
	sets.Perpetuance = {hands="Arbatel Bracers +1"}

	-- Alacrity --
	sets.Alacrity = {feet="Peda. Loafers +1"}

	-- Rapture --
	sets.Rapture = {head="Arbatel Bonnet +1"}

	-- Melee Set --
	sets.Melee = set_combine(sets.Midcast.Haste,{})

	-- WS Base Set --
	sets.WS = {}
	sets.WS.Shattersoul = {}
	sets.WS.Myrkr = {}
	sets.WS.Omniscience = {}

	-- Idle Reive Set --
	sets.Reive = {}
end

function pretarget(spell,action)
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' then
		if not spell.english == 'Myrkr' and spell.target.distance > target_distance then -- Cancel WS If You Are Out Of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Out of Range]')
			return
		end
	elseif spell.english:ifind("Cure") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Cure_Spells)
	elseif spell.english:ifind("Curaga") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Curaga_Spells)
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
			if buffactive.Rapture then -- Equip Arbatel Bonnet +1 When Rapture Is Up For Curaga Spells --
				equipSet = set_combine(equipSet,sets.Rapture)
			end
			if world.day_element == spell.element then
				equipSet = set_combine(equipSet,{waist="Korin Obi"})				
			end
			if world.weather_element == spell.element then
				if spell.english:startswith('Cure') and spell.english ~= "Cursna" then
					equipSet = set_combine(equipSet,sets.Midcast.CureWeather)	
				elseif spell.english:startswith('Cura') and spell.english ~= "Cursna" then
					equipSet = set_combine(equipSet,sets.Midcast.CuragaWeather)	
				end	
			end	
		elseif Na_Spells:contains(spell.english) then
			equipSet = equipSet.Na				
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
		elseif spell.english:startswith('Regen') then -- Equip Arbatel Bonnet +1 When You Cast Regen Spells --
			equipSet = equipSet.Regen
		elseif spell.english:startswith('Banish') then
			equipSet = set_combine(equipSet.Haste,{ring1="Fenian Ring"})
		elseif spell.english == "Stun" and buffactive.Alacrity and world.weather_element == 'Thunder' then -- Equip Peda. Loafers +1 When Alacrity Is Up And Thunder Weather --
			equipSet = set_combine(equipSet,sets.Alacrity)
		elseif spell.english:contains('helix') and then
			if MB == 'ON' then
				equipSet = set_combine(equipSet,sets.MB.Helix)
			else
				equipSet = set_combine(equipSet,sets.Helix)
			end
		elseif Low_Tier_Spells:contains(spell.english) and LowNuke == 'ON' then
			equipSet = set_combine(equipSet,sets.LowNuke)
		elseif spell.skill == 'Elemental Magic' and MB == 'ON' then
			equipSet = set_combine(equipSet,sets.MB)
		elseif spell.skill == 'Elemental Magic' and Vag_Mode == 'ON' and buffactive.Immanence then
			equipSet = set_combine(equipSet,sets.Midcast.Vag)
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
		elseif spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:startswith('Blink') or spell.english:startswith('Adlo') or spell.english:startswith('Animus') or spell.english:startswith('Refresh') or spell.english:endswith('storm') or spell.english:endswith('storm II') then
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
			if (spell.skill == 'Elemental Magic' or spell.english:startswith('Cur') or spell.english:startswith('Bio') or spell.english:startswith('Dia') or spell.english == 'Aspir' or spell.english == 'Drain') and not Non_Obi_Spells:contains(spell.english) and (world.day_element == spell.element or world.weather_element == spell.element) and sets.Obi[spell.element] and Obi == 'ON' and spell.english ~= "Cursna" then -- Use Obi Toggle To Equip Normal Waist Gear --
				equipSet = set_combine(equipSet,sets.Obi[spell.element])
			end
		end
	end
	if buffactive.Perpetuance and spell.skill == "Enhancing Magic" then -- Equip Arbatel Bracers +1 When You Cast Enhancing Spells --
		equipSet = set_combine(equipSet,sets.Perpetuance)
	elseif equipSet[spell.english] then
		equipSet = equipSet[spell.english]
	end
	equip(equipSet)
	if StunIndex == 1 then
		equip(sets.Midcast.Stun)
	end
end

function aftercast(spell,action)
	if not spell.interrupted then
		if spell.english == "Sleep II" then -- Sleep II Countdown --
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
		if buffactive['Reive Mark'] then -- Equip Arciela's Grace +1 During Reive --
			equipSet = set_combine(equipSet,sets.Reive)
		end
		if world.area:endswith('Adoulin') then
			equipSet = set_combine(equipSet,{body="Councilor's Garb"})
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
	elseif command == 'C3' then -- Obi Toggle --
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
	elseif command == 'C6' then -- Idle Toggle --
		IdleIndex = (IdleIndex % #IdleArray) + 1
		add_to_chat(158,'Idle Set: '..IdleArray[IdleIndex])
		status_change(player.status)
	-- Vagury Controls --
	elseif command == 'vag' then -- Toggle Vag mode --
		if Vag_Mode == 'ON' then
			Vag_Mode = 'OFF'
			add_to_chat(123,'Vagury Mode: [Disabled]')
		else
			Vag_Mode = 'ON'
			add_to_chat(158,'Vagury Mode: [Enabled]')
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
		send_command('input /ma "Fire" <bt>')
	elseif command == 'F7' then 
		send_command('input /ma "Fire II" <bt>')
	elseif command == 'F8' then 
		send_command('input /ma "Fire III" <bt>')
	elseif command == 'F9' then 
		send_command('input /ma "Fire IV" <bt>')
	elseif command == 'F10' then 
		send_command('input /ma "Fire V" <bt>')	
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
		send_command('input /ma "Blizzard" <bt>')
	elseif command == 'B7' then 
		send_command('input /ma "Blizzard II" <bt>')
	elseif command == 'B8' then 
		send_command('input /ma "Blizzard III" <bt>')
	elseif command == 'B9' then 
		send_command('input /ma "Blizzard IV" <bt>')
	elseif command == 'B10' then 
		send_command('input /ma "Blizzard V" <bt>')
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
		send_command('input /ma "Aero" <bt>')
	elseif command == 'A7' then 
		send_command('input /ma "Aero II" <bt>')
	elseif command == 'A8' then 
		send_command('input /ma "Aero III" <bt>')
	elseif command == 'A9' then 
		send_command('input /ma "Aero IV" <bt>')
	elseif command == 'A10' then 
		send_command('input /ma "Aero V" <bt>')		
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
		send_command('input /ma "Stone" <bt>')
	elseif command == 'S7' then 
		send_command('input /ma "Stone II" <bt>')
	elseif command == 'S8' then 
		send_command('input /ma "Stone III" <bt>')
	elseif command == 'S9' then 
		send_command('input /ma "Stone IV" <bt>')
	elseif command == 'S10' then 
		send_command('input /ma "Stone V" <bt>')		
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
		send_command('input /ma "Thunder" <bt>')
	elseif command == 'T7' then 
		send_command('input /ma "Thunder II" <bt>')
	elseif command == 'T8' then 
		send_command('input /ma "Thunder III" <bt>')
	elseif command == 'T9' then 
		send_command('input /ma "Thunder IV" <bt>')
	elseif command == 'T10' then 
		send_command('input /ma "Thunder V" <bt>')		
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
		send_command('input /ma "Water" <bt>')
	elseif command == 'W7' then 
		send_command('input /ma "Water II" <bt>')
	elseif command == 'W8' then 
		send_command('input /ma "Water III" <bt>')
	elseif command == 'W9' then 
		send_command('input /ma "Water IV" <bt>')
	elseif command == 'W10' then 
		send_command('input /ma "Water V" <bt>')		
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
	elseif command == 'E13' then 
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
	-- Helix --		
	elseif command == 'stnh' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Geohelix II" <t>')
	elseif command == 'wath' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Hydrohelix II" <t>')
	elseif command == 'aerh' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Anemohelix II" <t>')
	elseif command == 'firh' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Pyrohelix II" <t>')
	elseif command == 'blzh' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Cryohelix II" <t>')
	elseif command == 'thuh' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Ionohelix II" <t>')
	elseif command == 'drkh' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Noctohelix II" <t>')
	elseif command == 'lith' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Luminohelix II" <t>')	
	-- Skillchains --
	elseif command == 'scission' then 
		send_command('input /assist Akkarinn; wait 1; input /ja "Immanence" <me>; input /p ~:: OPEN: Scission on >> <t> << ::~; wait 1; input /ma "Fire" <t>; wait 4; input /ja "Immanence" <me>; wait 1; input /p ~:: CLOSE: Scission on >> <t> << ::~; input /ma "Stone" <t>')
	elseif command == 'fragmentation' then 
		send_command('input /assist Akkarinn; wait 1; input /ja "Immanence" <me>; input /p ~:: OPEN: Fragmentation on >> <t> << ::~; wait 1; input /ma "Blizzard" <t>; wait 4; input /ja "Immanence" <me>; wait 1; input /p ~:: CLOSE: Fragmentation on >> <t> << ::~; input /ma "Water" <t>')	
	elseif command == 'fusion' then 
		send_command('input /assist Akkarinn; wait 1; input /ja "Immanence" <me>; input /p ~:: OPEN: Fusion on >> <t> << ::~; wait 1; input /ma "Fire" <t>; wait 4; input /ja "Immanence" <me>; wait 1; input /p ~:: CLOSE: Fusion on >> <t> << ::~; input /ma "Thunder" <t>')
	elseif command == 'distortion' then 
		send_command('input /assist Akkarinn; wait 1; input /ja "Immanence" <me>; input /p ~:: OPEN: Distortion on >> <t> << ::~; wait 1; input /ma "Luminohelix" <t>; wait 5; input /ja "Immanence" <me>; wait 1; input /p ~:: CLOSE: Distortion on >> <t> << ::~; input /ma "Stone" <t>')		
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
		add_to_chat(8,spell.name..' Canceled: [Current MP = ' .. player.mp .. ' | ' .. player.mpp .. '%] Using '..new_spell..' instead.')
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
	if player.sub_job == 'RDM' then
		set_macro_page(2, 4)
	elseif player.sub_job == 'BLM' then
		set_macro_page(2, 4)
	elseif player.sub_job == 'WHM' then
		set_macro_page(2, 4)
	else
		set_macro_page(2, 4)
	end
end