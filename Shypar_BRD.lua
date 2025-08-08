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
		
	-- Custom Keybinds --
	send_command('bind pageup fillmode') --	
	-- LockStyle --
	send_command('wait 6;input /lockstyleset 1')
	-- Init Settings --
	send_command('wait 1; exec shypar_settings.txt')
	send_command('wait 1; exec command_aliases.txt')	
	-- Keybind Swaps --
	send_command('bind f12 gs c idle') -- Idle Toggle
	send_command('bind ^` gs c Z1') -- Auto Lockstyle Update
	send_command('bind f10 gs c autoam') -- Auto-AM Toggle
--	send_command('bind ^b input //sat youattack pbrme' )
	send_command('bind ^b input //sat youattack Bleupup; wait 0.1; input //sat youattack Shypar' )	

	-- Daurdabla Trigger Songs: Use The Following Songs or Daurdabla Toggle To Equip Daurdabla, Add or Remove Daurdabla Songs --
	DaurdSongs = S{"Army's Paeon","Army's Paeon II","Shining Fantasia","Herb Pastoral","Goblin Gavotte","Knight\'s Minne","Knight\'s Minne II"}

	Na_Spells = S{"Paralyna","Cursna","Silena","Poisona","Blindna","Viruna","Stona","Erase"}		

	DurationSpells  = S{"Haste","Blink","Auspice","Sneak","Invisible"}
	
	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II"} -- Curaga Degradation --
	sc_map = {SC1 = "ChocoboMazurka", SC2 = "HerbPastoral", SC3 = "GoblinGavotte"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {}
			
	-- Idle Sets --
	sets.Idle.Movement = set_combine(sets.Idle,{
		main={name="Daybreak",mp=60},
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head={ name="Chironic Hat", augments={'"Fast Cast"+1','DEX+8','"Refresh"+2',},mp=59},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',},mp=64},
		hands={ name="Chironic Gloves", augments={'DEX+8','Attack+8','"Refresh"+2','Accuracy+10 Attack+10','Mag. Acc.+18 "Mag.Atk.Bns."+18',},mp=23},
		legs={name="Assiduity Pants +1",mp=29},
		feet="Fili Cothurnes +3",
		neck="Loricate Torque +1",
		back={ name="Intarabus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity-10','Phys. dmg. taken-10%',}},
		waist="Flume Belt +1",			
		left_ear="Sanare Earring",
		ear2={name="Etiolation Earring",mp=50},			
		ring1="Defending Ring",
		ring2="Gelatinous Ring +1"
			})
			
	sets.Idle.Refresh = set_combine(sets.Idle,{
		main="Daybreak",
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head={ name="Chironic Hat", augments={'"Fast Cast"+1','DEX+8','"Refresh"+2',},mp=59},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',},mp=64},
		hands={ name="Chironic Gloves", augments={'DEX+8','Attack+8','"Refresh"+2','Accuracy+10 Attack+10','Mag. Acc.+18 "Mag.Atk.Bns."+18',},mp=23},
		legs={name="Assiduity Pants +1",mp=29},
		feet={ name="Chironic Slippers", augments={'"Snapshot"+3','CHR+4','"Refresh"+2',},mp=23},
		neck="Loricate Torque +1",
		back={ name="Intarabus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity-10','Phys. dmg. taken-10%',}},
		waist="Flume Belt +1",			
		left_ear="Sanare Earring",
		ear2={name="Etiolation Earring",mp=50},				
		ring1="Stikini Ring +1",
		ring2="Stikini Ring +1"	
			})
			
	sets.Idle.Safety = set_combine(sets.Idle,{
		main="Daybreak",
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head="Inyanga Tiara +2",
		body="Inyanga Jubbah +2",
		hands="Inyan. Dastanas +2",
		legs="Assiduity Pants +1",
		feet="Inyan. Crackows +2",
		neck="Loricate Torque +1",
		back={ name="Intarabus's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','Enmity-10','Phys. dmg. taken-10%',}},
		waist="Flume Belt +1",			
		ear1="Sanare Earring",
		right_ear="Eabani Earring",			
		ring1="Defending Ring",
		ring2="Gelatinous Ring +1"	
			})			
	
	sets.Idle.Fishing = set_combine(sets.Idle,{
		range="Lu Shang's fishing rod",
		body="Fisherman's Smock",
		hands="Angler's Gloves",
		legs="Angler's Hose",
		feet="Waders",
		neck="Fisher's Torque",
	--	waist="Fisher's Rope",		
		ring1="Noddy Ring",
		ring2="Puffin Ring"
			})	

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
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}

	-- Precast Honor March --
	
	sets.Precast.Honor = set_combine(sets.Precast.SongCast,{range="Marsyas"})	
	
	-- Precast Daurdabla Set --
	sets.Precast.Daurdabla = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Genmei Shield",
		ranged="Daurdabla",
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
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}

	-- Fastcast Set --
	sets.Precast.FastCast = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Genmei Shield",
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head="Bunzi's Hat",
		body="Inyanga Jubbah +2",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet="Fili Cothurnes +3",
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
		sub={ name="Genbu's Shield", augments={'"Cure" spellcasting time -6%',}},
		range={ name="Nibiru Harp", augments={'Mag. Evasion+20','Phys. dmg. taken -3','Magic dmg. taken -3',}},
		head="Bunzi's Hat",
		body="Inyanga Jubbah +2",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet="Fili Cothurnes +3",
		neck="Voltsurge Torque",
		waist="Witful Belt",
		left_ear="Loquac. Earring",
		right_ear="Mendi. Earring",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}

	-- Precast Dispelga --	
	
	sets.Precast.Dispelga = set_combine(sets.Precast.FastCast,{main="Daybreak"})			

	-- Midcast Base Set --
	sets.Midcast = {}
	
	-- Enhancing Set --
	sets.Midcast['Enhancing Magic'] = set_combine(sets.Precast.FastCast,{
		main="Arendsi Fleuret",
		sub="Ammurapi Shield",
		range="Angel Lyre",
		head="Umuthi Hat",
		body={ name="Telchine Chas.", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',}},
		hands="Inyan. Dastanas +2",
		legs="Shedir Seraweels",
		feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		neck="Incanter's Torque",
		back="Fi Follet Cape +1",
		waist="Olympus Sash",
		ear1="Mimir Earring",
		ear2="Andoaa Earring",
		ring1="Stikini Ring +1",
		ring2="Stikini Ring +1"
			})

	-- Song Debuff Set --
	sets.Midcast.Wind = {
		main="Carnwenhan",
		sub="Ammurapi Shield",
		ranged="Gjallarhorn",
		head="Brioso Roundlet +3",
		body="Fili Hongreline +3",
		hands="Fili Manchettes +3",
		legs="Brioso Cannions +3",
		feet="Brioso Slippers +3",
		neck="Mnbw. Whistle +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
		waist={ name="Acuity Belt +1", augments={'Path: A',}},			
		ear1="Regal Earring",
		ear2="Digni. Earring",			
		ring1="Stikini Ring +1",
		ring2="Stikini Ring +1"
			}
	
	-- Dummy Buff Set --
	sets.Midcast.Dummy = {
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',}},
		sub="Genmei Shield",
		range="Daurdabla",
		head="Fili Calot +3",
		body="Ashera Harness",
		hands="Fili Manchettes +3",
		legs="Fili Rhingrave +3",
		feet="Fili Cothurnes +3",
		neck="Loricate Torque +1",
		waist="Flume Belt +1",
		left_ear="Loquac. Earring",
		right_ear="Enchntr. Earring +1",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}	
	
	-- Song Buff Set --
	sets.Midcast.WindBuff = {
		main="Carnwenhan",
		sub="Genmei Shield",
		ranged="Gjallarhorn",
		head="Fili Calot +3",
		body="Fili Hongreline +3",
		hands="Fili Manchettes +3",
		legs="Inyanga Shalwar +2",
		feet="Brioso Slippers +3",
		neck="Mnbw. Whistle +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},			
		ear1="Sanare Earring",
		ear2="Enchntr. Earring +1",			
		ring1="Defending Ring",
		ring2="Gelatinous Ring +1"		
			}

	sets.Midcast.March = {hands="Fili Manchettes +3"}
	
	sets.Midcast.Minuet = {body="Fili Hongreline +3"}
	
	sets.Midcast.Madrigal = {head="Fili Calot +3", back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}}
	
	sets.Midcast.Ballad = {hands="Bewegt Cuffs", legs="Fili Rhingrave +3", range="Blurred Harp +1"}
	
	sets.Midcast.Prelude = {back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}}	
	
	sets.Midcast.Scherzo = {feet="Fili Cothurnes +3"}
	
	sets.Midcast.Mazurka = {head="Shedir Turban", hands="Bewegt Cuffs", legs="Fili Rhingrave +3", feet="Coalrake Sabots"}
	
	sets.Midcast.Paeon = {head="Brioso Roundlet +3", hands="Bewegt Cuffs"}
	
	sets.Midcast.Minne = {legs="Mou. Seraweels +1"}	
	
	sets.Midcast.Etude = {head="Mousai Turban +1"}	
	
	sets.Midcast.Mambo = {}	
	
	sets.Midcast.Finale = {legs="Fili Rhingrave +3"}
	
	sets.Midcast.Carol = {hands="Mousai Gages +1"}
	
	sets.Midcast.Lullaby = {hands="Brioso Cuffs +3", legs="Inyanga Shalwar +2"}
	
	sets.Midcast.Threnody = {body="Mou. Manteel +1"}
	
	sets.Midcast.Horde = {
		body="Fili Hongreline +3",	
		range="Blurred Harp +1", 
		hands="Brioso Cuffs +3", 
		legs="Inyanga Shalwar +2",
		left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},		
			}
	
	sets.Midcast.HordeII = {
		body="Fili Hongreline +3",
		range="Blurred Harp +1",
		hands="Brioso Cuffs +3",
		legs="Inyanga Shalwar +2",
		left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},		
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
		back={ name="Intarabus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','Enmity-10','Phys. dmg. taken-10%',}},		
		waist="Pythia Sash +1",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		ring1="Janniston Ring",
		right_ring="Menelaus's Ring"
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
		back={ name="Intarabus's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','Enmity-10','Phys. dmg. taken-10%',}},		
		waist="Pythia Sash +1",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		ring1="Janniston Ring",
		ring2="Sirona's Ring"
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
		main={ name="Kali", augments={'DMG:+15','CHR+15','Mag. Acc.+15',},mp=200},
		sub={name="Ammurapi Shield",mp=58},
		range="Angel Lyre",
		head={ name="Telchine Cap", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',},mp=32},
		body={ name="Telchine Chas.", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',},mp=59},
		hands={ name="Telchine Gloves", augments={'"Fast Cast"+4','Enh. Mag. eff. dur. +10',},mp=44},
		legs={ name="Telchine Braconi", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',},mp=29},
		feet={ name="Telchine Pigaches", augments={'"Fast Cast"+5','Enh. Mag. eff. dur. +10',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		ear1={name="Loquacious Earring",mp=30},
		ear2={name="Etiolation Earring",mp=50},	
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}			
			
	-- Healing Set --
	sets.Midcast['Healing Magic']= {
		main="Oranyan",
		sub="Clemency Grip",
		range="Angel Lyre",
		head="Bunzi's Hat",
		body="Inyanga Jubbah +2",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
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
		main="Carnwenhan",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Brioso Roundlet +3",
		body="Brioso Justau. +3",
		hands="Inyan. Dastanas +2",
		legs={ name="Chironic Hose", augments={'Mag. Acc.+21','Pet: STR+7','Magic Damage +9','Accuracy+12 Attack+12','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet="Brioso Slippers +3",
		neck="Mnbw. Whistle +1",
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Digni. Earring",
		left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		right_ring="Stikini Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}	
			
	-- Enfeebling Magic Set --
	sets.Midcast['Elemental Magic']= {
		main={ name="Marin Staff +1", augments={'Path: A',}},
		sub="Enki Strap",
		ammo="Pemphredo Tathlum",
		head="Bunzi's Hat",
		body="Bunzi's Robe",
		hands="Bunzi's Gloves",
		legs="Bunzi's Pants",
		feet="Bunzi's Sabots",
		neck="Sibyl scarf",
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Friomisi Earring",
		left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		right_ring="Shiva Ring +1",
		back={ name="Intarabus's Cape", augments={'CHR+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','"Fast Cast"+10','Phys. dmg. taken-10%',}}
			}				

	-- Dispelga (Daybreak) Set --			
			
	sets.Midcast.Dispelga = set_combine(sets.Midcast['Enfeebling Magic'],{main="Daybreak",sub="Ammurapi Shield"})		

	-- Stoneskin Set --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast.Haste,{ear2="Earthcry Earring", neck="Nodens Gorget", legs="Shedir Seraweels", waist="Siegel Sash"})

	-- Regen Set --
	sets.Midcast.Regen = set_combine(sets.Midcast.Haste,{head="Inyanga Tiara +2"})	
	
	-- Aquaveil Set --
	sets.Midcast.Aquaveil = set_combine(sets.Midcast.Haste,{head={ name="Chironic Hat", augments={'"Fast Cast"+1','DEX+8','"Refresh"+2',}}, waist="Emphatikos Rope", legs="Shedir Seraweels"})	
	
	-- Na Set --
	sets.Midcast.Na = set_combine(sets.Midcast.Haste,{main="Oranyan", sub="Clemency Grip"})	

	-- Waltz --
	sets.Midcast.Shadows = {
		head="Bunzi's Hat",
		body="Ashera Harness",
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs={ name="Bihu Cannions +3", augments={'Enhances "Soul Voice" effect',}},
		feet="Fili Cothurnes +3",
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
--		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},
--		head="Aya. Zucchetto +2",
--		body="Ashera Harness",
--		hands="Bunzi's Gloves",
--		legs="Volte Tights",
--		feet="Volte Spats",
--		neck="Bard's Charm +2",
--		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
--		waist="Reiki Yotai",			
--		left_ear="Telos Earring",
--		right_ear="Eabani Earring",			
--		ring1="Chirich Ring +1",
--		ring2="Petrov Ring"

		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},--
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands={ name="Chironic Gloves", augments={'DEX+9','Accuracy+28','"Store TP"+7','Accuracy+17 Attack+17',}},
		hands="Bunzi's Gloves",
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
		waist="Windbuffet Belt +1",			
		left_ear="Telos Earring",
		right_ear="Balder Earring +1",			
		ring1="Pernicious Ring",
		ring2="Petrov Ring"
			}
			
	sets.Melee.MidACC = set_combine(sets.Melee,{
		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Bunzi's Gloves",
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
		waist="Reiki Yotai",			
		left_ear="Telos Earring",
		right_ear="Eabani Earring",			
--		ring1="Chirich Ring +1",
--		ring2="Chirich Ring +1"	
		ring1="Moonlight Ring",
		ring2="Moonlight Ring"			
			})
	
	sets.Melee.HighACC = set_combine(sets.Melee.MidACC,{
		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands={ name="Chironic Gloves", augments={'DEX+9','Accuracy+28','"Store TP"+7','Accuracy+17 Attack+17',}},
		legs="Volte Tights",
		feet="Aya. Gambieras +2",
		neck={ name="Bard's Charm +2", augments={'Path: A',}},
		waist="Reiki Yotai",
		left_ear="Telos Earring",
		right_ear="Eabani Earring",
		left_ring="Pernicious Ring",
		right_ring="Petrov Ring",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}}	
			})
	
	-- Melee AM Sets --
	sets.Melee.AM = {
		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands={ name="Chironic Gloves", augments={'DEX+9','Accuracy+28','"Store TP"+7','Accuracy+17 Attack+17',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
--		waist="Reiki Yotai",	
		waist="Windbuffet Belt +1",				
		left_ear="Telos Earring",
--		right_ear="Eabani Earring",	
		right_ear="Balder Earring +1",			
		ring1="Chirich Ring +1",
		ring2="Chirich Ring +1"	
			}
			
	sets.Melee.MidACC.AM = set_combine(sets.Melee.AM,{})
	
	sets.Melee.HighACC.AM = set_combine(sets.Melee.MidACC.AM,{
		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},
		head="Nyame Helm",
		body="Ashera Harness",
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard",
		feet="Nyame Sollerets",
		neck={ name="Bard's Charm +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear="Digni. Earring",
		left_ring="Pernicious Ring",
		right_ring="Petrov Ring",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}}	
			})	
	
	-- Hybrid Sets --
	sets.Hybrid = {
		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands={ name="Chironic Gloves", augments={'DEX+9','Accuracy+28','"Store TP"+7','Accuracy+17 Attack+17',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck={ name="Bard's Charm +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear="Balder Earring +1",
		left_ring="Pernicious Ring",
		right_ring="Petrov Ring",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Hybrid.MidACC = set_combine(sets.Hybrid,{})
	
	sets.Hybrid.HighACC = set_combine(sets.Hybrid.MidACC,{})
	
	-- Hybrid AM Sets --
	sets.Hybrid.AM = {
		range={ name="Linos", augments={'Accuracy+15 Attack+15','"Store TP"+4','Quadruple Attack +3',}},
		head="Aya. Zucchetto +2",
		body="Ashera Harness",
		hands="Aya. Manopolas +2",
		legs="Aya. Cosciales +2",
		feet="Aya. Gambieras +2",
		neck={ name="Bard's Charm +2", augments={'Path: A',}},
		waist="Reiki Yotai",
		left_ear="Telos Earring",
		right_ear="Eabani Earring",
		left_ring="Defending Ring",
		right_ring="Chirich Ring +1",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			}
			
	sets.Hybrid.MidACC.AM = set_combine(sets.Hybrid,{})
	
	sets.Hybrid.HighACC.AM = set_combine(sets.Hybrid.MidACC,{})	

	-- WS Base Set --
	sets.WS = {
		range={ name="Linos", augments={'Accuracy+14 Attack+14','"Dbl.Atk."+2','Quadruple Attack +3',}},
		head="Bihu Roundlet +3",
		body="Bihu Jstcorps. +3",
		hands="Bihu Cuffs +3",
		legs="Bihu Cannions +3",
		feet="Bihu Slippers +3",
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Grunfeld Rope",			
		left_ear="Telos Earring",
		ear2="Cessance Earring",		
		ring1="Ilabrat Ring",
		ring2="Shukuyu Ring"	
			}

	sets.WS.Exenterator = {
		range={ name="Linos", augments={'Accuracy+14 Attack+14','"Dbl.Atk."+2','Quadruple Attack +3',}},
		head="Bihu Roundlet +3",
		body="Bihu Jstcorps. +3",
		hands="Bihu Cuffs +3",
		legs="Bihu Cannions +3",
		feet="Bihu Slippers +3",
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Grunfeld Rope",			
		left_ear="Telos Earring",
		ear2="Cessance Earring",		
		ring1="Ilabrat Ring",
		ring2="Shukuyu Ring"	
			}
			
	sets.WS.Exenterator.MidACC = set_combine(sets.WS.Exenterator,{})
	sets.WS.Exenterator.HighACC = set_combine(sets.WS.Exenterator.MidACC,{})

	sets.WS.Evisceration = {
		range={ name="Linos", augments={'Accuracy+14 Attack+14','"Dbl.Atk."+2','Quadruple Attack +3',}},
		head="Bihu Roundlet +3",
		body="Bihu Jstcorps. +3",
		hands="Bihu Cuffs +3",
		legs="Bihu Cannions +3",
		feet="Aya. Gambieras +2",
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Grunfeld Rope",			
		left_ear="Telos Earring",
		ear2="Cessance Earring",		
		ring1="Ilabrat Ring",
		ring2="Shukuyu Ring"	
			}
			
	sets.WS.Evisceration.MidACC = set_combine(sets.WS.Evisceration,{})
	sets.WS.Evisceration.HighACC = set_combine(sets.WS.Evisceration.MidACC,{})

	sets.WS["Mercy Stroke"] = {
		range={ name="Linos", augments={'Accuracy+14 Attack+14','"Dbl.Atk."+2','Quadruple Attack +3',}},
		head="Bihu Roundlet +3",
		body="Bihu Jstcorps. +3",
		hands="Bihu Cuffs +3",
		legs="Bihu Cannions +3",
		feet="Bihu Slippers +3",
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Grunfeld Rope",			
		ear1="Ishvara Earring",
		ear2="Cessance Earring",		
		ring1="Ilabrat Ring",
		ring2="Shukuyu Ring"	
			}
			
	sets.WS["Mercy Stroke"].MidACC = set_combine(sets.WS["Mercy Stroke"],{})
	sets.WS["Mercy Stroke"].HighACC = set_combine(sets.WS["Mercy Stroke"].MidACC,{})

	sets.WS["Rudra's Storm"] = {
		range={ name="Linos", augments={'Accuracy+14 Attack+14','"Dbl.Atk."+2','Quadruple Attack +3',}},
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Bard's Charm +2", augments={'Path: A',}},
		waist="Grunfeld Rope",
		left_ear="Telos Earring",
		right_ear="Ishvara Earring",
		left_ring="Ifrit Ring +1",		
		right_ring="Ilabrat Ring",
		back={ name="Intarabus's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%','Phys. dmg. taken-10%',}}		
			}
			
	sets.WS["Rudra's Storm"].MidACC = set_combine(sets.WS["Rudra's Storm"],{})
	sets.WS["Rudra's Storm"].HighACC = set_combine(sets.WS["Rudra's Storm"].MidACC,{})

	sets.WS["Mordant Rime"] = {
		range={ name="Linos", augments={'Accuracy+14 Attack+14','"Dbl.Atk."+2','Quadruple Attack +3',}},
		head={ name="Nyame Helm", augments={'Path: B',}},
		body="Bihu Jstcorps. +3",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Bard's Charm +2",
		back={ name="Intarabus's Cape", augments={'CHR+20','Accuracy+20 Attack+20','CHR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
		waist="Prosilio Belt +1",			
		ear1="Telos Earring",
		ear2="Ishvara Earring",		
		left_ring="Ifrit Ring +1",
		ring2="Shukuyu Ring"	
			}
		
	sets.WS["Mordant Rime"].MidACC = set_combine(sets.WS["Mordant Rime"],{})
	sets.WS["Mordant Rime"].HighACC = set_combine(sets.WS["Mordant Rime"].MidACC,{})

	sets.WS["Savage Blade"] = {
		range={ name="Linos", augments={'Accuracy+14 Attack+14','"Dbl.Atk."+2','Quadruple Attack +3',}},
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Bihu Jstcorps. +3", augments={'Enhances "Troubadour" effect',}},
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Rep. Plat. Medal",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Moonshade Earring",
		right_ear="Ishvara Earring",
		left_ring="Ifrit Ring +1",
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
		elseif spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:endswith('storm') or DurationSpells:contains(spell.english) then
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
		if buffactive["Sublimation: Activated"] then
			equipSet = set_combine(equipSet,{waist="Embla Sash"})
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
			send_command('timers create "Aftermath: Lv.3" 180 down;wait 150;input /echo Aftermath: Lv.3 [WEARING OFF IN 30 SEC.];wait 15;input /echo Aftermath: Lv.3 [WEARING OFF IN 15 SEC.];wait 5.2;input /echo Aftermath: Lv.3 [WEARING OFF IN 10 SEC.]')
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
		send_command('input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar')	
	elseif command == 'daur1' then
		send_command('input /ma "Army\'s Paeon" Shypar')	
	elseif command == 'daur2' then
		send_command('input /ma "Army\'s Paeon II" Shypar')	
	-- /SCH & Sortie tings --
	elseif command == 'ainv' then
		send_command('input /ja "Accession" Shypar;wait 1;input /ma "Invisible" Shypar')	
	elseif command == 'asneak' then
		send_command('input /ja "Accession" Shypar;wait 1;input /ma "Sneak" Shypar')	
	elseif command == 'estorm' then
		send_command('input /ja "Accession" Shypar;wait 1;input /ma "Sandstorm" Shypar')	
	elseif command == 'bstorm' then
		send_command('input /ja "Accession" Shypar;wait 1;input /ma "Hailstorm" Shypar')	
	elseif command == 'klima' then
		send_command('input /ja "Manifestation" Shypar;wait 1;input /ma "Klimaform" Shypar')		
	elseif command == 'maz' then
		send_command('input /ma "Chocobo Mazurka" Shypar')	
	elseif command == 'ethren' then 
		send_command('input /ma "Earth Threnody II" <t>')
	elseif command == 'fthren' then 
		send_command('input /ma "Fire Threnody II" <t>')	
	elseif command == 'tthren' then 
		send_command('input /ma "Ltng. Threnody II" <t>')
	elseif command == 'bthren' then 
		send_command('input /ma "Ice Threnody II" <t>')	
	elseif command == 'wthren' then 
		send_command('input /assist Akkarinn; wait 1;input /ma "Wind Threnody II" <t>')			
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
		send_command('input /ma "Sentinel\'s Scherzo" Shypar')	
	elseif command == 'lcar' then
		send_command('input /ma "Light Carol" Shypar')	
	elseif command == 'lcar2' then
		send_command('input /ma "Light Carol II" Shypar')	
	elseif command == 'fcar' then
		send_command('input /ma "Fire Carol" Shypar')	
	elseif command == 'fcar2' then
		send_command('input /ma "Fire Carol II" Shypar')			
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
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad III" Shypar')
	elseif command == 'b2s' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad II" Shypar')
	elseif command == 'b1s' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad" Shypar')		
		-- Akkarinn:
	elseif command == 'b3a' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad III" Akkarinn')
	elseif command == 'b2a' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad II" Akkarinn')	
	elseif command == 'b1a' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad" Akkarinn')
		-- Eliissa:
	elseif command == 'b3eli' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad III" Eliissa')
	elseif command == 'b2eli' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad II" Eliissa')	
	elseif command == 'b1eli' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad" Eliissa')
		-- Trickflo:
	elseif command == 'b3t' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad III" Trickflo')
	elseif command == 'b2t' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad II" Trickflo')	
	elseif command == 'b1t' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad" Trickflo')	
		-- Bleublood:
	elseif command == 'b3bl' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad III" Bleublood')
	elseif command == 'b2bl' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad II" Bleublood')	
	elseif command == 'b1bl' then
		send_command('input /ja "Pianissimo" Shypar;wait 1;input /ma "Mage\'s Ballad" Bleublood')
		-- Pbrme:
	elseif command == 'b3p' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad III" Pbrme')
	elseif command == 'b2p' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad II" Pbrme')	
	elseif command == 'b1p' then
		send_command('input /ja "Pianissimo" Bleupup;wait 1;input /ma "Mage\'s Ballad" Pbrme')			
	-- Song Sets --
	elseif command == 'setmp' then
		send_command('input /ma "Honor March" Shypar;wait 5;input /ma "Victory March" Shypar;wait 5;input /ma "Goblin Gavotte" Shypar;wait 5;input /ma "Herb Pastoral" Shypar;wait 5;input /ma "Mage\'s Ballad III" Shypar;wait 5;input /ma "Mage\'s Ballad II" Shypar')
	elseif command == 'smp' then
		send_command('input /ma "Honor March" Shypar;wait 5;input /ma "Victory March" Shypar;wait 5;input /ma "Mage\'s Ballad II" Shypar;wait 5;input /ma "Mage\'s Ballad III" Shypar')	
	elseif command == 'setmm' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar')
	elseif command == 'setmaz' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar')
	elseif command == 'smm' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar')
	elseif command == 'setrmm' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar')
	elseif command == 'setrmad' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar')	
	elseif command == 'rmm' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar')		
	elseif command == 'rmad' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar')			
	elseif command == 'setrmin' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Valor Minuet III" Shypar')
	elseif command == 'rmin' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Valor Minuet III" Shypar')		
	elseif command == 'setagi' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Archer\'s Prelude" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Quick Etude" Shypar;wait 5.2;input /ma "Swift Etude" Shypar')
	elseif command == 'sagi' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Archer\'s Prelude" Shypar;wait 5.2;input /ma "Quick Etude" Shypar;wait 5.2;input /ma "Swift Etude" Shypar')			
	elseif command == 'setodin' then
		send_command('input /ma "Blade Madrigal" Shypar;wait 5;input /ma "Victory March" Shypar;wait 5;input /ma "Goblin Gavotte" Shypar;wait 5;input /ma "Herb Pastoral" Shypar;wait 5;input /ma "Advancing March" Shypar;wait 5;input /ma "Sword Madrigal" Shypar')	
	elseif command == 'setmad' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')
	elseif command == 'smad' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')			
	elseif command == 'setrngenm' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Archer\'s Prelude" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar')
	elseif command == 'srngenm' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Archer\'s Prelude" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar')			
		-- Song Sets for Ambu (just a shortcut is songs are different to normal sets): --	
	elseif command == 'setambu' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Lightning Carol" Shypar')
	elseif command == 'setambu2' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sentinel\'s Scherzo" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar')
	-- Song Sets for Various HTBFs --
	elseif command == 'setcait' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Light Carol" Shypar;wait 3.5;input /ma "Sentinel\'s Scherzo" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Light Carol" Shypar;wait 5.2;input /ma "Sentinel\'s Scherzo" Shypar')			
		end		
	elseif command == 'setodinrdm' then
		send_command('input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Honor March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')
	elseif command == 'setbothdd' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Victory March" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Valor Minuet III" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Valor Minuet III" Shypar')
		end
	elseif command == 'setbothdd2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "valor Minuet IV" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar')	
		else
			send_command('input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "valor Minuet IV" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')	
		end
	------------------------------
	-- Escha/Aeonic Stuff START...: --
	------------------------------
	-- Teles
	elseif command == 'setteles' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Wind Carol" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Wind Carol" Shypar')
		end
	elseif command == 'setteles2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "Sentinel\'s Scherzo" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Victory March" Shypar')	
		else
			send_command('input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Sentinel\'s Scherzo" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Victory March" Shypar')	
		end	
	elseif command == 'setwoc' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Lightning Carol" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Lightning Carol" Shypar')
		end
	elseif command == 'setwoc2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "Earth Carol" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Victory March" Shypar')	
		else
			send_command('input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Earth Carol" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Victory March" Shypar')	
		end
	elseif command == 'setkirin' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Earth Carol" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Earth Carol" Shypar')
		end
	elseif command == 'setkirin2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "Valor Minuet IV" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Victory March" Shypar')	
		else
			send_command('input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Victory March" Shypar')	
		end	
	elseif command == 'setzerde' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Lightning Carol" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Lightning Carol" Shypar')
		end
	elseif command == 'setzerde2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Sentinel\'s Scherzo" Shypar;wait 3.5;input /ma "Fire Carol" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Valor Minuet V" Shypar')	
		else
			send_command('input /ma "Sentinel\'s Scherzo" Shypar;wait 5.2;input /ma "Fire Carol" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar')	
		end		
	elseif command == 'setsam' then
		if buffactive.Nightingale then	
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Valor Minuet III" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Valor Minuet III" Shypar')
		end
	elseif command == 'setsam2' then
		if buffactive.Nightingale then	
			send_command('input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "Valor Minuet IV" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Victory March" Shypar')	
		else
			send_command('input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Victory March" Shypar')	
		end			
	------------------------------
	-- Escha/Aeonic Stuff END...: --
	------------------------------	
	------------------------------
	-- Dyna Aliance Madness START...: --
	------------------------------
	-- Initial setup --
	elseif command == 'aset' then
		send_command('input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar')
	elseif command == 'bset' then
		send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Mage\'s Ballad II" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar')
	-- Standard DD Songs --
	elseif command == 'setdd1' then
		if buffactive.Nightingale then	
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 3.5;input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Valor Minuet IV" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar')
		else
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar')			
		end
	elseif command == 'sdd1' then
		if buffactive.Nightingale then	
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 3.5;input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "Valor Minuet IV" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar')
		else
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar')			
		end	
	elseif command == 'setdd2' then
		if buffactive.Nightingale then
			send_command('input /ja "Marcato" Shypar;wait 1;input /ma "Honor March" Shypar;wait 3.5;input /ma "Victory March" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')		
		end		
	elseif command == 'sdd2' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Victory March" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')		
		end	
	-- Social DD Songs --	
	elseif command == 'settemp1' then
		if buffactive.Nightingale then	
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 3.5;input /ma "Sentinel\'s Scherzo" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar')
		else
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Sentinel\'s Scherzo" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')			
		end
	elseif command == 'stemp1' then
		if buffactive.Nightingale then	
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 3.5;input /ma "Sentinel\'s Scherzo" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar')
		else
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Sentinel\'s Scherzo" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')			
		end		
	-- Boss DD Songs --			
	elseif command == 'setboss' then
		if buffactive.Nightingale then	
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 3.5;input /ma "Valor Minuet IV" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Sentinel\'s Scherzo" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar')
		else
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Sentinel\'s Scherzo" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar')			
		end	
	elseif command == 'setboss2' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Knight\'s Minne III" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Knight\'s Minne III" Shypar')		
		end			
	-- Specific Zone/Boss Songs --	
	elseif command == 'setwindy' then
		if buffactive.Nightingale then	
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 3.5;input /ma "Valor Minuet V" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Valor Minuet IV" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar')
		else
			send_command('input /ma "Adventurer\'s Dirge" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Valor Minuet IV" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar')			
		end		
	elseif command == 'setwindy2' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Wind Carol" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Wind Carol" Shypar')		
		end		
	-- Standard Tank Songs --		
	elseif command == 'settank' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Foe Sirvente" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Foe Sirvente" Shypar')
		end
	elseif command == 'settankboss' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Sword Madrigal" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Foe Sirvente" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Foe Sirvente" Shypar')
		end
	-- Specific Zone/Boss Songs --	
	elseif command == 'settankwindy' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Wind Carol" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Foe Sirvente" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Wind Carol" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Foe Sirvente" Shypar')
		end	



	-- Specific Ody things --	
	elseif command == 'setsegscc' then
		if buffactive.Nightingale then
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Knight\'s Minne IV" Shypar;wait 3.5;input /ma "Herculean Etude" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Sinewy Etude" Shypar;wait 3.5;input /ma "Mage\'s Ballad III" Shypar')
		else
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Knight\'s Minne IV" Shypar;wait 5.2;input /ma "Herculean Etude" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Sinewy Etude" Shypar;wait 5.2;input /ma "Mage\'s Ballad III" Shypar')
		end	
	elseif command == 'setsegs' then
		if buffactive.Nightingale then
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Knight\'s Minne IV" Shypar;wait 3.5;input /ma "Herb Pastoral" Shypar;wait 3.5;input /ma "Goblin Gavotte" Shypar;wait 3.5;input /ma "Herculean Etude" Shypar;wait 3.5;input /ma "Mage\'s Ballad III" Shypar')
		else
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Knight\'s Minne IV" Shypar;wait 5.2;input /ma "Herb Pastoral" Shypar;wait 5.2;input /ma "Goblin Gavotte" Shypar;wait 5.2;input /ma "Herculean Etude" Shypar;wait 5.2;input /ma "Mage\'s Ballad III" Shypar')
		end		
	elseif command == 'segscc' then
		if buffactive.Nightingale then
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Knight\'s Minne IV" Shypar;wait 3.5;input /ma "Herculean Etude" Shypar;wait 3.5;input /ma "Sinewy Etude" Shypar;wait 3.5;input /ma "Mage\'s Ballad III" Shypar')
		else
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Knight\'s Minne IV" Shypar;wait 5.2;input /ma "Herculean Etude" Shypar;wait 5.2;input /ma "Sinewy Etude" Shypar;wait 5.2;input /ma "Mage\'s Ballad III" Shypar')
		end	
	elseif command == 'segs' then
		if buffactive.Nightingale then
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 3.5;input /ma "Knight\'s Minne IV" Shypar;wait 3.5;input /ma "Herculean Etude" Shypar;wait 3.5;input /ma "Mage\'s Ballad III" Shypar')
		else
			send_command('input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Knight\'s Minne IV" Shypar;wait 5.2;input /ma "Herculean Etude" Shypar;wait 5.2;input /ma "Learned Etude" Shypar')
		end				



	elseif command == 'setongo' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Blade Madrigal" Shypar;wait 3.5;input /ma "Mage\'s Ballad III" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Sage Etude" Shypar;wait 3.5;input /ma "Learned Etude" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Mage\'s Ballad III" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Sage Etude" Shypar;wait 5.2;input /ma "Learned Etude" Shypar')
		end		
	elseif command == 'setodinrdm' then
		send_command('input /ma "Knight\'s Minne V" Shypar;wait 5.2;input /ma "Honor March" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Sword Madrigal" Shypar')			
	elseif command == 'setlilith' then
		send_command('input /ma "Victory March" Shypar;wait 5.2;input /ma "Blade Madrigal" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Dark Carol" Shypar;wait 5.2;input /ma "Valor Minuet V" Shypar')			
	-- Sortie Magic Tings --		
	elseif command == 'sortie' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Mage\'s Ballad III" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Victory March" Shypar;wait 3.5;input /ma "Sage Etude" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Mage\'s Ballad III" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Sage Etude" Shypar')
		end
	elseif command == 'sortiecc' then
		if buffactive.Nightingale then
			send_command('input /ma "Honor March" Shypar;wait 3.5;input /ma "Mage\'s Ballad III" Shypar;wait 3.5;input /ma "Sage Etude" Shypar;wait 3.5;input /ma "Army\'s Paeon" Shypar;wait 3.5;input /ma "Army\'s Paeon II" Shypar;wait 3.5;input /ma "Victory March" Shypar;wait 3.5;input /ma "Learned Etude" Shypar')
		else
			send_command('input /ma "Honor March" Shypar;wait 5.2;input /ma "Mage\'s Ballad III" Shypar;wait 5.2;input /ma "Sage Etude" Shypar;wait 5.2;input /ma "Army\'s Paeon" Shypar;wait 5.2;input /ma "Army\'s Paeon II" Shypar;wait 5.2;input /ma "Victory March" Shypar;wait 5.2;input /ma "Learned Etude" Shypar')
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
		send_command('input /ja "Troubadour" Shypar; wait 1;input /ja "Nightingale" Shypar;wait 1;input /ja "Marcato" Shypar')		
	elseif command == 'soulv' then 
		send_command('input /ja "Soul Voice" Shypar; wait 1; input /ja "Clarion Call" Shypar; wait 1;input /ja "Troubadour" Shypar; wait 1;input /ja "Nightingale" Shypar;wait 1;input /ja "Marcato" Shypar')	
	elseif command == 'asoulv' then 
		send_command('input /ja "Soul Voice" Shypar;wait 1;input /ja "Troubadour" Shypar; wait 1;input /ja "Nightingale" Shypar')
	elseif command == 'anitro' then 
		send_command('input /ja "Troubadour" Shypar; wait 1;input /ja "Nightingale" Shypar')		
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