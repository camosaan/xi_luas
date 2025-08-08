function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For TP/WS. First Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below --
	IdleIndex = 1
	IdleArray = {"Movement","Refresh","Safety","Fishing"} -- Default Idle Set Is Movement --
	Armor = 'None'
	timer_reg = {}
	pianissimo_cycle = false
	Daurdabla = 'OFF' -- Set Default Lock Daurdabla ON or OFF Here --
	Elemental_Staff = 'OFF' -- Set Default Precast Elemental Staves ON or OFF Here --
	Lock_Main = 'OFF' -- Set Default Lock Main Weapon ON or OFF Here --
	Auto_AM = 'OFF' -- Set Default for Auto-AM control --
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --
	
	-- AutoExec Loader by Job:
	send_command('ae load Bleupup_brd')		
	-- Custom Keybinds --
	send_command('bind pageup fillmode') --	
	-- LockStyle --
	send_command('wait 6;input /lockstyleset 1')
	-- Init Settings --
	send_command('wait 1; exec Bleupup_settings.txt')
	send_command('wait 1; exec command_aliases.txt')	
	-- Keybind Swaps --
	send_command('bind f12 gs c idle') -- Idle Toggle
	send_command('bind ^` gs c Z1') -- Auto Lockstyle Update
	send_command('bind f10 gs c autoam') -- Auto-AM Toggle

	-- Daurdabla Trigger Songs: Use The Following Songs or Daurdabla Toggle To Equip Daurdabla, Add or Remove Daurdabla Songs --
	DaurdSongs = S{"Army's Paeon","Army's Paeon II","Shining Fantasia","Herb Pastoral","Goblin Gavotte","Knight\'s Minne","Knight\'s Minne II"}

	Na_Spells = S{"Paralyna","Cursna","Silena","Poisona","Blindna","Viruna","Stona","Erase"}		
	
	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II"} -- Curaga Degradation --
	sc_map = {SC1 = "ChocoboMazurka", SC2 = "HerbPastoral", SC3 = "GoblinGavotte"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {}
			
	-- Idle Sets --
	sets.Idle.Movement = set_combine(sets.Idle,{
		main="Daybreak",
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head={ name="Chironic Hat", augments={'Rng.Atk.+24','Weapon Skill Acc.+13','"Refresh"+2','Accuracy+13 Attack+13',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		hands={ name="Chironic Gloves", augments={'Pet: Crit.hit rate +4','Magic Damage +10','"Refresh"+2','Accuracy+17 Attack+17',}},
		legs="Assid. Pants +1",
		feet="Fili Cothurnes +2",
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		left_ear="Sanare Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity-10','Phys. dmg. taken-10%',}}
			})
			
	sets.Idle.Refresh = set_combine(sets.Idle,{
		main="Daybreak",
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head={ name="Chironic Hat", augments={'Rng.Atk.+24','Weapon Skill Acc.+13','"Refresh"+2','Accuracy+13 Attack+13',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		hands={ name="Chironic Gloves", augments={'Pet: Crit.hit rate +4','Magic Damage +10','"Refresh"+2','Accuracy+17 Attack+17',}},
		legs="Assid. Pants +1",
		feet={ name="Chironic Slippers", augments={'Rng.Atk.+19','Pet: Accuracy+7 Pet: Rng. Acc.+7','"Refresh"+2','Mag. Acc.+6 "Mag.Atk.Bns."+6',}},
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		left_ear="Sanare Earring",
		right_ear="Etiolation Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Intarabus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity-10','Phys. dmg. taken-10%',}},
			})
			
	sets.Idle.Safety = set_combine(sets.Idle,{
		main="Daybreak",
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head="Inyanga Tiara +2",
		body="Inyanga Jubbah +2",
		hands="Inyan. Dastanas +2",
		legs="Assid. Pants +1",
		feet="Inyan. Crackows +2",
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		left_ear="Sanare Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		ring2="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity-10','Phys. dmg. taken-10%',}}
			})			
	
	sets.Idle.Fishing = set_combine(sets.Idle,{})

	sets.Resting = set_combine(sets.Idle,{})

	-- PDT Set --
	sets.PDT = {}
	
	sets.Precast = {}
	
	-- Elemental Staves --
	sets.Precast.Lightning = {}
	sets.Precast.Water = {}
	sets.Precast.Fire = {}
	sets.Precast.Ice = {}
	sets.Precast.Wind = {}
	sets.Precast.Earth = {}
	sets.Precast.Light = {}
	sets.Precast.Dark = {}	
	
	-- Song Precast Set (empty = To Fix Club/Staff Issue) --
	sets.Precast.SongCast = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head="Fili Calot +3",
		body="Inyanga Jubbah +2",
		hands={ name="Gende. Gages +1", augments={'Phys. dmg. taken -4%','Song spellcasting time -5%',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Telchine Pigaches", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',}},
		neck="Voltsurge Torque",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}

	-- Precast Honor March --
	
	sets.Precast.Honor = set_combine(sets.Precast.SongCast,{range="Marsyas"})	
	
	-- Precast Daurdabla Set --
	sets.Precast.Daurdabla = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Genmei Shield",
		range="Daurdabla",
		head="Fili Calot +3",
		body="Inyanga Jubbah +2",
		hands={ name="Gende. Gages +1", augments={'Phys. dmg. taken -4%','Song spellcasting time -5%',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Telchine Pigaches", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',}},
		neck="Voltsurge Torque",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}

	-- Fastcast Set --
	sets.Precast.FastCast = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Genmei Shield",
		ammo="Impatiens",
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		body="Inyanga Jubbah +2",
		hands={ name="Gende. Gages +1", augments={'Phys. dmg. taken -4%','Song spellcasting time -5%',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Chironic Slippers", augments={'Attack+7','"Fast Cast"+7','MND+4',}},
		neck="Voltsurge Torque",
		waist="Witful Belt",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}	

	-- Cure Precast Set --
	sets.Precast.Cure = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub={ name="Genbu's Shield", augments={'"Cure" potency +1%','"Cure" spellcasting time -4%',}},
		ammo="Impatiens",
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		body="Inyanga Jubbah +2",
		hands={ name="Gende. Gages +1", augments={'Phys. dmg. taken -4%','Song spellcasting time -5%',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Chironic Slippers", augments={'Attack+7','"Fast Cast"+7','MND+4',}},
		neck="Voltsurge Torque",
		waist="Witful Belt",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}

	-- Precast Dispelga --	
	
	sets.Precast.Dispelga = set_combine(sets.Precast.FastCast,{main="Daybreak"})			

	-- Midcast Base Set --
	sets.Midcast = {}
	
	-- Enhancing Set --
	sets.Midcast['Enhancing Magic'] = set_combine(sets.Precast.FastCast,{
		main="Pukulatmuj +1",
		sub="Ammurapi Shield",
		ammo="Impatiens",
		head="Umuthi Hat",
		body={ name="Telchine Chas.", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		hands="Inyan. Dastanas +2",
		legs="Shedir Seraweels",
		feet={ name="Kaykaus Boots", augments={'MP+60','Spell interruption rate down +10%','"Cure" spellcasting time -5%',}},
		neck="Incanter's Torque",
		waist="Olympus Sash",
		left_ear="Mimir Earring",
		right_ear="Andoaa Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Fi Follet Cape +1"
			})

	-- Song Debuff Set --
	sets.Midcast.Wind = {
		main={ name="Carnwenhan", augments={'Path: A',}},
		sub="Ammurapi Shield",
		range="Gjallarhorn",
		head="Brioso Roundlet +3",
		body="Brioso Justau. +3",
		hands="Fili Manchettes +3",
		legs="Brioso Cannions +3",
		feet="Brioso Slippers +3",
		neck="Mnbw. Whistle +1",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Digni. Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}
	
	-- Dummy Buff Set --
	sets.Midcast.Dummy = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Genmei Shield",
		range="Daurdabla",
		head="Brioso Roundlet +3",
		body="Ashera Harness",
		hands="Fili Manchettes +3",
		legs="Fili Rhingrave +3",
		feet={ name="Chironic Slippers", augments={'Attack+7','"Fast Cast"+7','MND+4',}},
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}	
	
	-- Song Buff Set --
	sets.Midcast.WindBuff = {
		main="Carnwenhan",
		sub="Genmei Shield",
		range="Gjallarhorn",
		head="Brioso Roundlet +3",
		body="Fili Hongreline +3",
		hands="Fili Manchettes +3",
		legs="Inyanga Shalwar +2",
		feet="Brioso Slippers +3",
		neck="Mnbw. Whistle +1",
		waist="Flume Belt +1",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Defending Ring",
		ring2="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}

	sets.Midcast.March = {hands="Fili Manchettes +3"}
	
	sets.Midcast.Minuet = {body="Fili Hongreline +3"}
	
	sets.Midcast.Madrigal = {head="Fili Calot +3", back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}}
	
	sets.Midcast.Ballad = {legs="Fili Rhingrave +3", range="Blurred Harp +1"}
	
	sets.Midcast.Prelude = {back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}}	
	
	sets.Midcast.Scherzo = {feet="Fili Cothurnes +2"}
	
	sets.Midcast.Mazurka = {legs="Fili Rhingrave +3"}
	
	sets.Midcast.Paeon = {head="Brioso Roundlet +3"}
	
	sets.Midcast.Minne = {legs="Mou. Seraweels +1"}	
	
	sets.Midcast.Etude = {head="Mousai Turban +1"}	
	
	sets.Midcast.Mambo = {}	
	
	sets.Midcast.Finale = {legs="Fili Rhingrave +3"}
	
	sets.Midcast.Carol = {hands="Mousai Gages +1"}
	
	sets.Midcast.Lullaby = {hands="Brioso Cuffs +3", legs="Inyanga Shalwar +2"}
	
	sets.Midcast.Threnody = {body="Mou. Manteel +1",hands="Brioso Cuffs +3", legs="Inyanga Shalwar +2"}
	
	sets.Midcast.Horde = {range="Blurred Harp +1", hands="Brioso Cuffs +3", legs="Inyanga Shalwar +2"}
	
	sets.Midcast.HordeII = { 
		range="Blurred Harp +1",
		hands="Brioso Cuffs +3",
		legs="Inyanga Shalwar +2",
			}
	
	sets.Midcast.Honor = {range="Marsyas", hands="Fili Manchettes +3"}

	-- Cure Set --
	sets.Midcast.Cure = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		hands="Inyan. Dastanas +2",
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Pythia Sash +1",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back={ name="Intarabus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','Enmity-10','Phys. dmg. taken-10%',}},
			}
			
	-- Curaga Set --
	sets.Midcast.Curaga = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		hands="Inyan. Dastanas +2",
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Pythia Sash +1",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back={ name="Intarabus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','Enmity-10','Phys. dmg. taken-10%',}},
			}
				
	-- Cure w/ Weather Set --
	sets.Midcast.CureWeather = {
		main="Chatoyant Staff",
		sub="Achaq Grip",
		ammo="Esper Stone +1",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Incanter's Torque",
		waist="Korin Obi",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Janniston Ring",
		right_ring="Menelaus's Ring",
		back="Twilight Cape"
			}		

	-- Haste Set --
	sets.Midcast.Haste = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Ammurapi Shield",
		range="Angel Lyre",
		head={ name="Telchine Cap", augments={'"Fast Cast"+3','Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'"Fast Cast"+3','Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +8',}},
		feet={ name="Telchine Pigaches", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		ring2="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}			
			
	-- Healing Set --
	sets.Midcast['Healing Magic']= {
		main="Prelatic Pole",
		sub="Clemency Grip",
		range="Angel Lyre",
		head={ name="Vanya Hood", augments={'MP+50','"Fast Cast"+10','Haste+2%',}},
		body="Inyanga Jubbah +2",
		hands={ name="Gende. Gages +1", augments={'Phys. dmg. taken -4%','Song spellcasting time -5%',}},
		legs="Aya. Cosciales +2",
		feet="Aya. Gambieras +2",
		neck="Voltsurge Torque",
		waist="Witful Belt",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}			

	-- Cursna Set --
	sets.Midcast.Cursna = {
		main="Prelatic Pole",
		sub="Curatio Grip",
		range="Angel Lyre",
		head={ name="Vanya Hood", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		body={ name="Vanya Robe", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		hands="Inyan. Dastanas +2",
		legs={ name="Vanya Slops", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Debilis Medallion",
		waist="Bishop's Sash",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Haoma's Ring",
		right_ring="Menelaus's Ring",
		back="Oretan. Cape +1"
			}
			
	-- Enfeebling Magic Set --
	sets.Midcast['Enfeebling Magic']= {
		main={ name="Carnwenhan", augments={'Path: A',}},
		sub="Ammurapi Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head="Brioso Roundlet +3",
		body="Brioso Justau. +3",
		hands="Inyan. Dastanas +2",
		legs={ name="Chironic Hose", augments={'"Mag.Atk.Bns."+6','"Fast Cast"+7','Mag. Acc.+2',}},
		feet="Brioso Slippers +3",
		neck="Mnbw. Whistle +1",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Digni. Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
			}	

	-- Dispelga (Daybreak) Set --			
			
	sets.Midcast.Dispelga = set_combine(sets.Midcast['Enfeebling Magic'],{main="Daybreak"})		

	-- Stoneskin Set --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast.Haste,{ear2="Earthcry Earring", neck="Stone Gorget", legs="Shedir Seraweels", waist="Siegel Sash"})

	-- Regen Set --
	sets.Midcast.Regen = set_combine(sets.Midcast.Haste,{head="Inyanga Tiara +2"})	
	
	-- Aquaveil Set --
	sets.Midcast.Aquaveil = set_combine(sets.Midcast.Haste,{head="Chironic Hat", waist="Emphatikos Rope", legs="Shedir Seraweels"})	
	
	-- Na Set --
	sets.Midcast.Na = set_combine(sets.Midcast.Haste,{main="Prelatic Pole", sub="Clemency Grip"})	

	-- Waltz --
	sets.Midcast.Shadows = {
		range="Angel Lyre",
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Aya. Manopolas +2",
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet="Aya. Gambieras +2",
		neck="Loricate Torque +1",
		waist="Witful Belt",
		left_ear="Loquac. Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Prolix Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}	
	
	-- JA Sets --
	sets.JA = {}
	sets.JA.Nightingale = {feet="Bihu Slippers +3"}
	sets.JA.Troubadour = {body="Bihu Jstcorps. +3"}
	sets.JA["Soul Voice"] = {legs="Bihu Cannions +3"}

	-- Waltz --
	sets.Waltz = {}

	-- Melee Sets --
	sets.Melee = {
		range={ name="Linos", augments={'Accuracy+9','"Store TP"+3','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Bunzi's Gloves",
		legs="Aya. Cosciales +2",
		feet="Volte Spats",
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Reiki Yotai",
		left_ear="Telos Earring",
		right_ear="Eabani Earring",
		left_ring="Chirich Ring +1",
		right_ring="Petrov Ring",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Melee.MidACC = set_combine(sets.Melee,{
		range={ name="Linos", augments={'Accuracy+9','"Store TP"+3','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Bunzi's Gloves",
		legs="Aya. Cosciales +2",
		feet="Volte Spats",
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Reiki Yotai",
		left_ear="Telos Earring",
		right_ear="Eabani Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			})
	
	sets.Melee.HighACC = set_combine(sets.Melee.MidACC,{})
	
	-- Melee AM Sets --
	sets.Melee.AM = {
		range={ name="Linos", augments={'Accuracy+9','"Store TP"+3','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Volte Mittens",
		legs="Aya. Cosciales +2",
		feet="Volte Spats",
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Reiki Yotai",
		left_ear="Telos Earring",
		right_ear="Eabani Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Melee.MidACC.AM = set_combine(sets.Melee.AM,{})
	
	sets.Melee.HighACC.AM = set_combine(sets.Melee.MidACC.AM,{})	
	
	-- Hybrid Sets --
	sets.Hybrid = {
		range={ name="Linos", augments={'Accuracy+9','"Store TP"+3','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Volte Mittens",
		legs="Aya. Cosciales +2",
		feet="Aya. Gambieras +2",
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Kentarch Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Chirich Ring +1",
		right_ring="Petrov Ring",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Hybrid.MidACC = set_combine(sets.Hybrid,{})
	
	sets.Hybrid.HighACC = set_combine(sets.Hybrid.MidACC,{})
	
	-- Hybrid AM Sets --
	sets.Hybrid.AM = {
		range={ name="Linos", augments={'Accuracy+9','"Store TP"+3','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Volte Mittens",
		legs="Aya. Cosciales +2",
		feet="Aya. Gambieras +2",
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Kentarch Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Hybrid.MidACC.AM = set_combine(sets.Hybrid,{})
	
	sets.Hybrid.HighACC.AM = set_combine(sets.Hybrid.MidACC,{})	

	-- WS Base Set --
	sets.WS = {
		range={ name="Linos", augments={'Attack+14','Weapon skill damage +2%','STR+5 DEX+5',}},
		head={ name="Lustratio Cap +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Lustr. Mittens +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet={ name="Lustra. Leggings +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Rufescent Ring",
		right_ring="Shukuyu Ring",
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}		
			}

	sets.WS.Exenterator = {
		range={ name="Linos", augments={'Attack+14','Weapon skill damage +2%','STR+5 DEX+5',}},
		head={ name="Lustratio Cap +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Lustr. Mittens +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet={ name="Lustra. Leggings +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Rufescent Ring",
		right_ring="Shukuyu Ring",
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}		
			}
			
	sets.WS.Exenterator.MidACC = set_combine(sets.WS.Exenterator,{})
	sets.WS.Exenterator.HighACC = set_combine(sets.WS.Exenterator.MidACC,{})

	sets.WS.Evisceration = {
		range={ name="Linos", augments={'Attack+14','Weapon skill damage +2%','STR+5 DEX+5',}},
		head={ name="Lustratio Cap +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Lustr. Mittens +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet={ name="Lustra. Leggings +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Rufescent Ring",
		right_ring="Shukuyu Ring",
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}
			
	sets.WS.Evisceration.MidACC = set_combine(sets.WS.Evisceration,{})
	sets.WS.Evisceration.HighACC = set_combine(sets.WS.Evisceration.MidACC,{})

	sets.WS["Mercy Stroke"] = {
		range={ name="Linos", augments={'Attack+14','Weapon skill damage +2%','STR+5 DEX+5',}},
		head={ name="Lustratio Cap +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Lustr. Mittens +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet={ name="Lustra. Leggings +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Rufescent Ring",
		right_ring="Shukuyu Ring",
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}
			
	sets.WS["Mercy Stroke"].MidACC = set_combine(sets.WS["Mercy Stroke"],{})
	sets.WS["Mercy Stroke"].HighACC = set_combine(sets.WS["Mercy Stroke"].MidACC,{})

	sets.WS["Rudra's Storm"] = {
		range={ name="Linos", augments={'Attack+14','Weapon skill damage +2%','STR+5 DEX+5',}},
		head={ name="Lustratio Cap +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Lustr. Mittens +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet={ name="Lustra. Leggings +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Ilabrat Ring",
		right_ring="Shukuyu Ring",
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}
			
	sets.WS["Rudra's Storm"].MidACC = set_combine(sets.WS["Rudra's Storm"],{})
	sets.WS["Rudra's Storm"].HighACC = set_combine(sets.WS["Rudra's Storm"].MidACC,{})

	sets.WS["Mordant Rime"] = {
		range={ name="Linos", augments={'Attack+14','Weapon skill damage +2%','STR+5 DEX+5',}},
		head={ name="Bihu Roundlet +3", augments={'Enhances "Con Anima" effect',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Bihu Cuffs +3", augments={'Enhances "Con Brio" effect',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet={ name="Bihu Slippers +3", augments={'Enhances "Nightingale" effect',}},
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Ilabrat Ring",
		right_ring="Shukuyu Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Accuracy+20 Attack+20','CHR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}
		
	sets.WS["Mordant Rime"].MidACC = set_combine(sets.WS["Mordant Rime"],{})
	sets.WS["Mordant Rime"].HighACC = set_combine(sets.WS["Mordant Rime"].MidACC,{})

	sets.WS["Savage Blade"] = {
		range={ name="Linos", augments={'Attack+14','Weapon skill damage +2%','STR+5 DEX+5',}},
		head={ name="Lustratio Cap +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Lustr. Mittens +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet={ name="Lustra. Leggings +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		neck={ name="Bard's Charm +1", augments={'Path: A',}},
		waist="Prosilio Belt +1",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Ilabrat Ring",
		right_ring="Shukuyu Ring",
		back={ name="Intarabus's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}	
			}
		
	sets.WS["Savage Blade"].MidACC = set_combine(sets.WS["Savage Blade"],{})
	sets.WS["Savage Blade"].HighACC = set_combine(sets.WS["Savage Blade"].MidACC,{})	
			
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
    elseif spell.name ~= 'Ranged' and spell.type ~= 'WeaponSkill' and spell.name ~= 'Accession' and spell.name ~= 'Manifestation' then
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
	elseif spell.type == "WeaponSkill" and spell.target.distance > target_distance and player.status == 'Engaged' then -- Cancel WS If You Are Out Of Range --
		cancel_spell()
		add_to_chat(123, spell.name..' Canceled: [Out of Range]')
		return
	elseif spell.type == 'WeaponSkill' and player.status == 'Engaged' then		
-- Mythic Auto-AM controls
		if Auto_AM == 'ON' then
			if spell.english == "Mordant Rime" and not buffactive["Aftermath: Lv.3"] then
				if player.tp <3000 then
					cancel_spell()
					add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
					return
				end
			elseif spell.english == "Rudra's Storm" and not buffactive["Aftermath: Lv.3"] then
				if player.tp <3000 then
					cancel_spell()
					add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
					return
				elseif player.tp >2999 then
					cancel_spell()
					send_command('input /ws "Mordant Rime" <t>')
				return					
				end	
			end
		end
	elseif spell.english:ifind("Cure") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Cure_Spells)
	elseif spell.english:ifind("Curaga") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Curaga_Spells)
	end
	if spell.name ~= 'Pianissimo' then
		pianissimo_cycle = false
	end
end

function precast(spell,action)
	if spell.action_type == 'Magic' then
		if buffactive.silence or spell.target.distance > 16+target_distance then -- Cancel Magic or Ninjutsu or BardSong If You Are Silenced or Out of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Silenced or Out of Casting Range]')
			return
		else
			if spell.type == 'BardSong' then
				if Daurdabla == 'ON' then
					equip(sets.Precast.Daurdabla)
				elseif spell.english:startswith('Honor') then
						equip_song_gear(spell)
						equip(sets.Precast.Honor)					
				else
					if buffactive.Nightingale then
						equip_song_gear(spell)
						return
					else
						equip_song_gear(spell)
						equip(sets.Precast.SongCast)
					end
				end
			elseif spell.english:startswith('Cur') and spell.english ~= "Cursna" then
				equip(sets.Precast.Cure)
			elseif spell.english == 'Dispelga' then
				equip(sets.Precast.Dispelga)				
			elseif spell.english == 'Utsusemi: Ni' then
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
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
			if spell.english == "Evisceration" and player.tp > 2990 then
				equipSet = set_combine(equipSet,{ear1="Jupiter's Pearl"})
			end
			equip(equipSet)
		end
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
			equip(sets.JA[spell.english])
		end
	elseif spell.type == "Waltz" then
		refine_waltz(spell,action)
		equip(sets.Waltz)
	elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
	end
	if sets.Precast[spell.element] and not buffactive.Nightingale and Elemental_Staff == 'ON' then
		equip(sets.Precast[spell.element])
	end
	set_priorities('mp')	
end

function midcast(spell,action)
	equipSet = {}
	if spell.action_type == 'Magic' then
		equipSet = sets.Midcast
		if equipSet[spell.english] then
			equipSet = equipSet[spell.english]
		elseif Na_Spells:contains(spell.english) then
			equipSet = equipSet.Na			
		elseif spell.english:startswith('Cur') and spell.english ~= "Cursna" then
			if spell.english:startswith('Cure') then
				equipSet = equipSet.Cure
			elseif spell.english:startswith('Cura') then
				equipSet = equipSet.Curaga
			end
			if world.day_element == spell.element then
				equipSet = set_combine(equipSet,{back="Twilight Cape",waist="Korin Obi"})				
			end
			if world.weather_element == spell.element then
				equipSet = set_combine(equipSet,sets.Midcast.CureWeather)				
			end						
		elseif spell.english == "Stoneskin" then
			if buffactive.Stoneskin then
				send_command('@wait 2.8;cancel stoneskin')
			end
			equipSet = equipSet.Stoneskin
		elseif spell.english:startswith('Regen') then
			equipSet = equipSet.Regen
		elseif spell.english == "Sneak" then
			if spell.target.name == player.name and buffactive['Sneak'] then
				send_command('cancel sneak')
			end
			equipSet = equipSet.Haste
		elseif spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then
				send_command('@wait 1.7;cancel Copy Image*')
			end
			equipSet = equipSet.Shadows
		elseif spell.english == 'Monomi: Ichi' then
			if buffactive['Sneak'] then
				send_command('@wait 1.7;cancel sneak')
			end
			equipSet = equipSet.Haste
		elseif spell.type == 'BardSong' then
			if DaurdSongs:contains(spell.english) then
				equip(sets.Midcast.Dummy)
			else
				equip_song_gear(spell)
			end
		elseif spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:startswith('Blink') or spell.english:endswith('storm') then
			equipSet = equipSet.Haste
		else
			if equipSet[spell.skill] then
				equipSet = equipSet[spell.skill]
			end		
		end
	end
	equip(equipSet)
	set_priorities('mp')	
end

function aftercast(spell,action)
	if midaction() then
		return
	else
		status_change(player.status)
	end
	set_priorities('mp')	
end

function status_change(new,old)
	check_equip_lock()
	if Armor == 'PDT' then
		equip(sets.PDT)
	elseif new == 'Engaged' then
		equipSet = sets.Melee
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if buffactive["aftermath: lv.3"] and equipSet["AM"] then
			equipSet = equipSet["AM"]
		end			
		equip(equipSet)
	elseif new == 'Idle' then
		equipSet = sets.Idle
		if equipSet[IdleArray[IdleIndex]] then
			equipSet = equipSet[IdleArray[IdleIndex]]
		end
		if player.mp <=350 then
			equipSet = set_combine(equipSet,{waist="Fucho-no-Obi"})
		end
		equip(equipSet)
	elseif new == 'Resting' then
		equip(sets.Resting)
	end
	set_priorities('mp')	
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
	set_priorities('mp')	
end

-- In Game: //gs c (command), Macro: /console gs c (command), Bind: gs c (command) --
function self_command(command)
	-- Daur Stuff --
	if command == 'daur' then
		send_command('input /ma "Goblin Gavotte" Bleupup;wait 5;input /ma "Herb Pastoral" Bleupup')	
	elseif command == 'daur1' then
		send_command('input /ma "Goblin Gavotte" Bleupup')	
	elseif command == 'daur2' then
		send_command('input /ma "Herb Pastoral" Bleupup')	
	-- /SCH & Sortie tings --
	elseif command == 'ainv' then
		send_command('input /ja "Accession" Bleupup;wait 1;input /ma "Invisible" Bleupup')	
	elseif command == 'asneak' then
		send_command('input /ja "Accession" Bleupup;wait 1;input /ma "Sneak" Bleupup')	
	elseif command == 'estorm' then
		send_command('input /ja "Accession" Bleupup;wait 1;input /ma "Sandstorm" Bleupup')	
	elseif command == 'bstorm' then
		send_command('input /ja "Accession" Bleupup;wait 1;input /ma "Hailstorm" Bleupup')	
	elseif command == 'klima' then
		send_command('input /ja "Manifestation" Bleupup;wait 1;input /ma "Klimaform" Bleupup')		
	elseif command == 'maz' then
		send_command('input /ma "Chocobo Mazurka" Bleupup')	
	elseif command == 'ethren' then 
		send_command('input /ma "Earth Threnody II" <t>')
	elseif command == 'fthren' then 
		send_command('input /ma "Fire Threnody II" <t>')	
	elseif command == 'tthren' then 
		send_command('input /ma "Ltng. Threnody II" <t>')
	elseif command == 'bthren' then 
		send_command('input /ma "Ice Threnody II" <t>')
	elseif command == 'athren' then 
		send_command('input /ma "Wind Threnody II" <t>')
	elseif command == 'carnage' then 
		send_command('input /ma "Carnage Elegy" <t>')		
	-- Marches --
	elseif command == 'h3' then
		send_command('input /ma "Honor March" <me>')
	elseif command == 'h2' then
		send_command('input /ma "Victory March" <me>')
	elseif command == 'h1' then
		send_command('input /ma "Advancing March" <me>')
	-- Minuets --
	elseif command == 'min5' then
		send_command('input /ma "Valor Minuet V" <me>')
	elseif command == 'min4' then
		send_command('input /ma "Valor Minuet IV" <me>')
	elseif command == 'min3' then
		send_command('input /ma "Valor Minuet III" <me>')
	elseif command == 'min2' then
		send_command('input /ma "Valor Minuet II" <me>')
	elseif command == 'min1' then
		send_command('input /ma "Valor Minuet" <me>')	
	-- Madrigals --		
	elseif command == 'mad2' then
		send_command('input /ma "Blade Madrigal" <me>')
	elseif command == 'mad1' then
		send_command('input /ma "Sword Madrigal" <me>')	
	-- Support Songs --		
	elseif command == 'sen' then
		send_command('input /ma "Sentinel\'s Scherzo" Bleupup')	
	elseif command == 'lcar' then
		send_command('input /ma "Light Carol" Bleupup')	
	elseif command == 'lcar2' then
		send_command('input /ma "Light Carol II" Bleupup')	
	elseif command == 'fcar' then
		send_command('input /ma "Fire Carol" Bleupup')	
	elseif command == 'fcar2' then
		send_command('input /ma "Fire Carol II" Bleupup')			
	-- Ballads, self and others --	
		-- Self ALL:
	elseif command == 'b3' then
		send_command('input /ma "Mage\'s Ballad III" <me>')
	elseif command == 'b2' then
		send_command('input /ma "Mage\'s Ballad II" <me>')	
	elseif command == 'b1' then
		send_command('input /ma "Mage\'s Ballad" <me>')	
		-- Self Pianissimo:
	elseif command == 'b3s' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad III" Bleupup')
	elseif command == 'b2s' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad II" Bleupup')
	elseif command == 'b1s' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad" Bleupup')		
		-- Akkarinn:
	elseif command == 'b3a' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad III" Akkarinn')
	elseif command == 'b2a' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad II" Akkarinn')	
	elseif command == 'b1a' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad" Akkarinn')
		-- Eliissa:
	elseif command == 'b3eli' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad III" Eliissa')
	elseif command == 'b2eli' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad II" Eliissa')	
	elseif command == 'b1eli' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad" Eliissa')	
		-- Trickflo:
	elseif command == 'b3t' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad III" Trickflo')
	elseif command == 'b2t' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad II" Trickflo')	
	elseif command == 'b1t' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad" Trickflo')
		-- Bleublood:
	elseif command == 'b3bl' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad III" Bleublood')
	elseif command == 'b2bl' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad II" Bleublood')	
	elseif command == 'b1bl' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad" Bleublood')
		-- Pbrme:
	elseif command == 'b3p' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad III" Pbrme')
	elseif command == 'b2p' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad II" Pbrme')	
	elseif command == 'b1p' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad" Pbrme')	
	-- Song Sets --
	elseif command == 'setmp' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Victory March" Bleupup;wait 5;input /ma "Goblin Gavotte" Bleupup;wait 5;input /ma "Herb Pastoral" Bleupup;wait 5;input /ma "Mage\'s Ballad III" Bleupup;wait 5;input /ma "Mage\'s Ballad II" Bleupup')
	elseif command == 'smp' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Victory March" Bleupup;wait 5;input /ma "Mage\'s Ballad II" Bleupup;wait 5;input /ma "Mage\'s Ballad III" Bleupup')
	elseif command == 'setmm' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Victory March" Bleupup;wait 5;input /ma "Goblin Gavotte" Bleupup;wait 5;input /ma "Herb Pastoral" Bleupup;wait 5;input /ma "Valor Minuet V" Bleupup;wait 5;input /ma "Blade Madrigal" Bleupup')
	elseif command == 'smm' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Victory March" Bleupup;wait 5;input /ma "Valor Minuet V" Bleupup;wait 5;input /ma "Blade Madrigal" Bleupup')
	elseif command == 'setrmm' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Valor Minuet V" Bleupup;wait 5;input /ma "Goblin Gavotte" Bleupup;wait 5;input /ma "Herb Pastoral" Bleupup;wait 5;input /ma "Valor Minuet IV" Bleupup;wait 5;input /ma "Blade Madrigal" Bleupup')
	elseif command == 'rmm' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Valor Minuet V" Bleupup;wait 5;input /ma "Valor Minuet IV" Bleupup;wait 5;input /ma "Blade Madrigal" Bleupup')		
	elseif command == 'setagi' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Archer\'s Prelude" Bleupup;wait 5;input /ma "Goblin Gavotte" Bleupup;wait 5;input /ma "Herb Pastoral" Bleupup;wait 5;input /ma "Quick Etude" Bleupup;wait 5;input /ma "Swift Etude" Bleupup')
	elseif command == 'sagi' then
		send_command('input /ma "Honor March" Bleupup;wait 5;input /ma "Archer\'s Prelude" Bleupup;wait 5;input /ma "Quick Etude" Bleupup;wait 5;input /ma "Swift Etude" Bleupup')			
	elseif command == 'setodin' then
		send_command('input /ma "Advancing March" Bleupup;wait 5;input /ma "Victory March" Bleupup;wait 5;input /ma "Goblin Gavotte" Bleupup;wait 5;input /ma "Herb Pastoral" Bleupup;wait 5;input /ma "Blade Madrigal" Bleupup;wait 5;input /ma "Sword Madrigal" Bleupup')
	elseif command == 'setmad' then
		send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup')
	elseif command == 'smad' then
		send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup')			
	elseif command == 'setrngenm' then
		send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Adventurer\'s Dirge" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Archer\'s Prelude" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup')
	elseif command == 'srngenm' then
		send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Adventurer\'s Dirge" Bleupup;wait 5.2;input /ma "Archer\'s Prelude" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup')			
		-- Song Sets for Ambu (just a shortcut is songs are different to normal sets): --	
	elseif command == 'setambu' then
		send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Lightning Carol" Bleupup')
	elseif command == 'setambu2' then
		send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sentinel\'s Scherzo" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Valor Minuet IV" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup')
	
	-- UNM/HTBF
	-- Standard DD Songs --
	elseif command == 'setcait' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Light Carol" Bleupup;wait 3.5;input /ma "Sentinel\'s Scherzo" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Light Carol" Bleupup;wait 5.2;input /ma "Sentinel\'s Scherzo" Bleupup')			
		end	
	elseif command == 'setbehe' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Lightning Carol" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Lightning Carol" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup')		
		end		
	elseif command == 'sbehe' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Lightning Carol" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Lightning Carol" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup')		
		end	
	elseif command == 'setbothdd' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Valor Minuet III" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Valor Minuet III" Bleupup')
		end
	elseif command == 'setbothdd2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "valor Minuet IV" Bleupup;wait 3.5;input /ma "Goblin Gavotte" Bleupup;wait 3.5;input /ma "Herb Pastoral" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup')	
		else
			send_command('input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "valor Minuet IV" Bleupup;wait 5.2;input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup')	
		end
	------------------------------
	-- T4s START...: --
	------------------------------
	elseif command == 'sett4' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Fire Carol" Bleupup;wait 3.5;input /ma "Foe Sirvente" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Fire Carol" Bleupup;wait 5.2;input /ma "Foe Sirvente" Bleupup')
		end		
	------------------------------
	-- Escha/Aeonic Stuff START...: --
	------------------------------
	elseif command == 'setteles' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Wind Carol" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Wind Carol" Bleupup')
		end
	elseif command == 'setteles2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Sentinel\'s Scherzo" Bleupup;wait 3.5;input /ma "Goblin Gavotte" Bleupup;wait 3.5;input /ma "Herb Pastoral" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Victory March" Bleupup')	
		else
			send_command('input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Sentinel\'s Scherzo" Bleupup;wait 5.2;input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Victory March" Bleupup')	
		end
	elseif command == 'setwoc' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Lightning Carol" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Lightning Carol" Bleupup')
		end
	elseif command == 'setwoc2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Earth Carol" Bleupup;wait 3.5;input /ma "Goblin Gavotte" Bleupup;wait 3.5;input /ma "Herb Pastoral" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Victory March" Bleupup')	
		else
			send_command('input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Earth Carol" Bleupup;wait 5.2;input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Victory March" Bleupup')	
		end
	elseif command == 'setkirin' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Earth Carol" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Earth Carol" Bleupup')
		end
	elseif command == 'setkirin2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Valor Minuet IV" Bleupup;wait 3.5;input /ma "Goblin Gavotte" Bleupup;wait 3.5;input /ma "Herb Pastoral" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Victory March" Bleupup')	
		else
			send_command('input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Valor Minuet IV" Bleupup;wait 5.2;input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Victory March" Bleupup')	
		end
	elseif command == 'setzerde' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Lightning Carol" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Lightning Carol" Bleupup')
		end
	elseif command == 'setzerde2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Sentinel\'s Scherzo" Bleupup;wait 3.5;input /ma "Fire Carol" Bleupup;wait 3.5;input /ma "Goblin Gavotte" Bleupup;wait 3.5;input /ma "Herb Pastoral" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Valor Minuet V" Bleupup')	
		else
			send_command('input /ma "Sentinel\'s Scherzo" Bleupup;wait 5.2;input /ma "Fire Carol" Bleupup;wait 5.2;input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup')	
		end			
	elseif command == 'setsam' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Adventurer\'s Dirge" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Adventurer\'s Dirge" Bleupup')
		end
	elseif command == 'setsam2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Valor Minuet IV" Bleupup;wait 3.5;input /ma "Goblin Gavotte" Bleupup;wait 3.5;input /ma "Herb Pastoral" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Victory March" Bleupup')	
		else
			send_command('input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Valor Minuet IV" Bleupup;wait 5.2;input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Victory March" Bleupup')	
		end			
	------------------------------
	-- Escha/Aeonic Stuff END...: --
	------------------------------	
	------------------------------
	-- Dyna Aliance Madness START...: --
	------------------------------
	-- Initial setup --
	elseif command == 'aset' then
		send_command('input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup')
	elseif command == 'bset' then
		send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Mage\'s Ballad II" Bleupup;wait 5.2;input /ma "Goblin Gavotte" Bleupup;wait 5.2;input /ma "Herb Pastoral" Bleupup')
	-- Standard DD Songs --
--	elseif command == 'setdd1' then
--		if buffactive.Nightingale then	
--			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 3.5;input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Valor Minuet IV" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup')
--		else
--			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Valor Minuet IV" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup')			
--		end		
	elseif command == 'setdd1' then
		if buffactive.Nightingale then	
			send_command('input /ma "Foe Sirvente" Bleupup;wait 3.5;input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Valor Minuet IV" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup')
		else
			send_command('input /ma "Foe Sirvente" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Valor Minuet IV" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup')			
		end
--	elseif command == 'setdd1' then
--		if buffactive.Nightingale then	
--			send_command('input /ma "Foe Sirvente" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Knight\'s Minne IV" Bleupup;wait 3.5;input /ma "Knight\'s Minne III" Bleupup')
--		else
--			send_command('input /ma "Foe Sirvente" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Knight\'s Minne IV" Bleupup;wait 5.2;input /ma "Knight\'s Minne III" Bleupup')			
--		end		
--	elseif command == 'setdd1' then
--		if buffactive.Nightingale then	
--			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 3.5;input /ma "Swift Etude" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Quick Etude" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup')
--		else
--			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 5.2;input /ma "Swift Etude" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Quick Etude" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup')			
--		end		
	elseif command == 'sdd1' then
		if buffactive.Nightingale then	
			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 3.5;input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Valor Minuet IV" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup')
		else
			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Valor Minuet IV" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup')			
		end	
--	elseif command == 'sdd1' then
--		if buffactive.Nightingale then	
--			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 3.5;input /ma "Swift Etude" Bleupup;wait 3.5;input /ma "Quick Etude" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup')
--		else
--			send_command('input /ma "Adventurer\'s Dirge" Bleupup;wait 5.2;input /ma "Swift Etude" Bleupup;wait 5.2;input /ma "Quick Etude" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup')			
--		end	
	elseif command == 'setdd2' then
		if buffactive.Nightingale then
			send_command('input /ja "Marcato" Bleupup;wait 1;input /ma "Honor March" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup')		
		end		
	elseif command == 'sdd2' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup')		
		end			
	-- Boss DD Songs --			
	elseif command == 'setboss' then
		if buffactive.Nightingale then	
			send_command('input /ma "Foe Sirvente" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Sentinel\'s Scherzo" Bleupup;wait 3.5;input /ma "Knight\'s Minne IV" Bleupup')
		else
			send_command('input /ma "Foe Sirvente" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Sentinel\'s Scherzo" Bleupup;wait 5.2;input /ma "Knight\'s Minne IV" Bleupup')			
		end	
	elseif command == 'setboss2' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Valor Minuet V" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup')		
		end			
	-- Specific Zone/Boss Songs --	
	elseif command == 'setwindy' then
		if buffactive.Nightingale then	
			send_command('input /ma "Foe Sirvente" Bleupup;wait 3.5;input /ma "Valor Minuet V" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Valor Minuet IV" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup')
		else
			send_command('input /ma "Foe Sirvente" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Valor Minuet IV" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup')			
		end		
	elseif command == 'setwindy2' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Wind Carol" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Wind Carol" Bleupup')		
		end		
	-- Standard Tank Songs --		
	elseif command == 'settank' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Foe Sirvente" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Foe Sirvente" Bleupup')
		end
	elseif command == 'settankboss' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Sword Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Foe Sirvente" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Foe Sirvente" Bleupup')
		end
	-- Specific Zone/Boss Songs --	
	elseif command == 'settankwindy' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Wind Carol" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup;wait 3.5;input /ma "Foe Sirvente" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Wind Carol" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Foe Sirvente" Bleupup')
		end	
	-- Cata/MP Songs --	
	elseif command == 'setcata' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Mage\'s Ballad III" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Mage\'s Ballad III" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup')
		end			
	-- Specific Ody things --	
	elseif command == 'setongo' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Mage\'s Ballad III" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Sage Etude" Bleupup;wait 3.5;input /ma "Learned Etude" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Mage\'s Ballad III" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Sage Etude" Bleupup;wait 5.2;input /ma "Learned Etude" Bleupup')
		end		
	elseif command == 'setodinrdm' then
		send_command('input /ma "Knight\'s Minne V" Bleupup;wait 5.2;input /ma "Honor March" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Sword Madrigal" Bleupup')			
	elseif command == 'setlilith' then
		send_command('input /ma "Victory March" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Dark Carol" Bleupup;wait 5.2;input /ma "Valor Minuet V" Bleupup')			
	-- Sortie Magic Tings --		
	elseif command == 'sortie' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Mage\'s Ballad III" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Sage Etude" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Mage\'s Ballad III" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Sage Etude" Bleupup')
		end
	elseif command == 'sortiecc' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Mage\'s Ballad III" Bleupup;wait 3.5;input /ma "Sage Etude" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Learned Etude" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Mage\'s Ballad III" Bleupup;wait 5.2;input /ma "Sage Etude" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Learned Etude" Bleupup')
		end	
	-- Magic Dyna Tings --		
	elseif command == 'cata' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Learned Etude" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Sage Etude" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Learned Etude" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Sage Etude" Bleupup')
		end
	elseif command == 'catacc' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Learned Etude" Bleupup;wait 3.5;input /ma "Sage Etude" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Knight\'s Minne V" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Learned Etude" Bleupup;wait 5.2;input /ma "Sage Etude" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Knight\'s Minne V" Bleupup')
		end		
	elseif command == 'catm' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Sage Etude" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Sage Etude" Bleupup')
		end
	elseif command == 'catmcc' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Bleupup;wait 3.5;input /ma "Blade Madrigal" Bleupup;wait 3.5;input /ma "Sage Etude" Bleupup;wait 3.5;input /ma "Army\'s Paeon" Bleupup;wait 3.5;input /ma "Army\'s Paeon II" Bleupup;wait 3.5;input /ma "Victory March" Bleupup;wait 3.5;input /ma "Learned Etude" Bleupup')
		else
			send_command('input /ma "Honor March" Bleupup;wait 5.2;input /ma "Blade Madrigal" Bleupup;wait 5.2;input /ma "Sage Etude" Bleupup;wait 5.2;input /ma "Army\'s Paeon" Bleupup;wait 5.2;input /ma "Army\'s Paeon II" Bleupup;wait 5.2;input /ma "Victory March" Bleupup;wait 5.2;input /ma "Learned Etude" Bleupup')
		end			
	----------------------------------
	-- Dyna Aliance Madness END...: --
	----------------------------------		
	-- SubWHM --
	elseif command == 'c4' then
		send_command('input /ma "Cure IV" Akkarinn')	
	elseif command == 'c3' then
		send_command('input /ma "Cure III" Akkarinn')	
	elseif command == 'c2' then
		send_command('input /ma "Cure II" Akkarinn')	
	elseif command == 'c1' then
		send_command('input /ma "Cure" Akkarinn')	
	elseif command == 'cga2' then
		send_command('input /ma "Curaga II" Akkarinn')
	elseif command == 'cga' then
		send_command('input /ma "Curaga" Akkarinn')		
	elseif command == 'nitro' then 
		send_command('input /ja "Troubadour" Bleupup; wait 1;input /ja "Nightingale" Bleupup;wait 1;input /ja "Marcato" Bleupup')		
	elseif command == 'soulv' then 
		send_command('input /ja "Soul Voice" Bleupup; wait 1; input /ja "Clarion Call" Bleupup; wait 1;input /ja "Troubadour" Bleupup; wait 1;input /ja "Nightingale" Bleupup;wait 1;input /ja "Marcato" Bleupup')	
	elseif command == 'asoulv' then 
		send_command('input /ja "Soul Voice" Bleupup;wait 1;input /ja "Troubadour" Bleupup; wait 1;input /ja "Nightingale" Bleupup')
	elseif command == 'anitro' then 
		send_command('input /ja "Troubadour" Bleupup; wait 1;input /ja "Nightingale" Bleupup')		
	-- Marches --
	-- Marches --		
	--Sleeps & Enfeebs START--
	elseif command == 'dispa' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Magic Finale" <t>')
	elseif command == 'S2' then 
		send_command('input /ma "Magic Finale" <bt>')		
	elseif command == 'S3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Foe Requiem VII" <t>')
	elseif command == 'S4' then 
		send_command('input /ma "Foe Requiem VII" <bt>')		
	elseif command == 'S5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Foe Lullaby" <t>')
	elseif command == 'S6' then 
		send_command('input /ma "Foe Lullaby" <bt>')
	elseif command == 'S7' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Foe Lullaby II" <t>')
	elseif command == 'S8' then 
		send_command('input /ma "Foe Lullaby II" <bt>')			
	elseif command == 'S9' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Horde Lullaby" <t>')		
	elseif command == 'S10' then 
		send_command('input /ma "Horde Lullaby" <bt>')
	elseif command == 'S11' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Horde Lullaby II" <t>')
	elseif command == 'S12' then 
		send_command('input /ma "Horde Lullaby II" <bt>')		
	elseif command == 'S13' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Carnage Elegy" <t>')
	elseif command == 'S14' then 
		send_command('input /ma "Carnage Elegy" <bt>')		
	elseif command == 'S15' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Pining Nocturne" <t>')
	elseif command == 'S16' then 
		send_command('input /ma "Pining Nocturne" <bt>')
	elseif command == 'S17' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Dia II" <t>')
	elseif command == 'S18' then 
		send_command('input /ma "Dia II" <bt>')
	elseif command == 'T1' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Fire Threnody II" <t>')		
	elseif command == 'T2' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Ice Threnody II" <t>')	
	elseif command == 'T3' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Wind Threnody II" <t>')	
	elseif command == 'T4' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Earth Threnody II" <t>')	
	elseif command == 'T5' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Ltng. Threnody II" <t>')	
	elseif command == 'T6' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Water Threnody II" <t>')	
	elseif command == 'T7' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Light Threnody II" <t>')	
	elseif command == 'T8' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Dark Threnody II" <t>')	
	-- Oddysea
	elseif command == 'T4trick' then 
		send_command('input /assist Trickflo; wait 1;input /ma "Earth Threnody II" <t>')	
	elseif command == 'nocttrick' then 
		send_command('input /assist Trickflo; wait 1;input /ma "Pining Nocturne" <t>')		
	--Sleeps & Enfeebs END--		
	elseif command == 'pdt' then -- PDT Toggle --
		if Armor == 'PDT' then
			Armor = 'None'
			add_to_chat(123,'PDT Set: [Unlocked]')
		else
			Armor = 'PDT'
			add_to_chat(158,'PDT Set: [Locked]')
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
	elseif command == 'lockmain' then -- Lock Main Weapon Toggle --
		if Lock_Main == 'ON' then
			Lock_Main = 'OFF'
			add_to_chat(123,'Main Weapon: [Unlocked]')
		else
			Lock_Main = 'ON'
			add_to_chat(158,'Main Weapon: [Locked]')
		end
		status_change(player.status)
	elseif command == 'daurdabla' then -- Daurdabla Toggle --
		if Daurdabla == 'ON' then
			Daurdabla = 'OFF'
			add_to_chat(123,'Daurdabla: [OFF]')
		else
			Daurdabla = 'ON'
			add_to_chat(158,'Daurdabla: [ON]')
		end
		status_change(player.status)
	elseif command == 'acc' then -- Accuracy Level Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		status_change(player.status)
		add_to_chat(158,'Accuracy Level: ' .. AccArray[AccIndex])
	elseif command == 'updategear' then -- Auto Update Gear Toggle --
		status_change(player.status)
		add_to_chat(158,'Auto Update Gear')
	elseif command == 'distance' then -- Distance Toggle --
		if player.target.distance then
			target_distance = math.floor(player.target.distance*10)/10
			add_to_chat(158,'Distance: '..target_distance)
		else
			add_to_chat(123,'No Target Selected')
		end
	elseif command == 'warp' then 
		send_command('input /equip ring1 "Warp Ring"; wait 10;input /item "Warp Ring" <me>; wait 20;input /equip ring1 "Defending Ring"')		
	elseif command == 'idle' then -- Idle Toggle --
		IdleIndex = (IdleIndex % #IdleArray) + 1
		add_to_chat(158,'Idle Set: '..IdleArray[IdleIndex])
		status_change(player.status)
	elseif command:match('^SC%d$') then
		send_command('//' .. sc_map[command])
	end
	set_priorities('mp')	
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
	set_priorities('mp')	
end

function equip_song_gear(spell)
	if DaurdSongs:contains(spell.english) then
		equip(sets.Precast.Daurdabla)
		add_to_chat(158,'Daurdabla: [ON]')
	else
		if spell.target.type == 'MONSTER' then
			equip(sets.Midcast.Wind)
			if string.find(spell.english,'Finale') then equip(sets.Midcast.Finale) end
			if string.find(spell.english,'Foe Lul') then equip(sets.Midcast.Lullaby) end
			if spell.english == "Horde Lullaby" then equip(sets.Midcast.Horde) end
			if spell.english == "Horde Lullaby II" then equip(sets.Midcast.HordeII) end
			if string.find(spell.english,'Threnody') then equip(sets.Midcast.Threnody) end			
		else
			equip(sets.Midcast.WindBuff)
			if string.find(spell.english,'March') then equip(sets.Midcast.March) end
			if string.find(spell.english,'Minuet') then equip(sets.Midcast.Minuet) end
			if string.find(spell.english,'Madrigal') then equip(sets.Midcast.Madrigal) end
			if string.find(spell.english,'Prelude') then equip(sets.Midcast.Prelude) end			
			if string.find(spell.english,'Ballad') then equip(sets.Midcast.Ballad) end
			if string.find(spell.english,'Scherzo') then equip(sets.Midcast.Scherzo) end
			if string.find(spell.english,'Mazurka') then equip(sets.Midcast.Mazurka) end
			if string.find(spell.english,'Paeon') then equip(sets.Midcast.Paeon) end
			if string.find(spell.english,'Honor') then equip(sets.Midcast.Honor) end
			if string.find(spell.english,'Carol') then equip(sets.Midcast.Carol) end	
			if string.find(spell.english,'Minne') then equip(sets.Midcast.Minne) end	
			if string.find(spell.english,'Etude') then equip(sets.Midcast.Etude) end
			if string.find(spell.english,'Mambo') then equip(sets.Midcast.Mambo) end			
		end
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

function set_priorities(key1,key2)
    local future,current = gearswap.equip_list,gearswap.equip_list_history
    function get_val(piece,key)
        if piece and type(piece)=='table' and piece[key] and type(piece[key])=='number' then
            return piece[key]
        end
        return 0
    end
    local diff = {}
    for i,v in pairs(future) do
        local priority = get_val(future[i],key1) - get_val(current[i],key1) + (get_val(future[i],key2) - get_val(current[i],key2))
        if type(v) == 'table' then
            future[i].priority = priority
        else
            future[i] = {name=v,priority=priority}
        end
    end
end

function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WHM' then
		set_macro_page(2, 1)
	elseif player.sub_job == 'WHM' then
		set_macro_page(2, 1)
	elseif player.sub_job == 'DNC' then
		set_macro_page(2, 1)
	elseif player.sub_job == 'NIN' then
		set_macro_page(2, 1)
	elseif player.sub_job == 'WAR' then
		set_macro_page(2, 1)
	else
		set_macro_page(2, 1)
	end
end