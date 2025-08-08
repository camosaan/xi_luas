function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For TP/WS/Magic. Default ACC Set Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below --
	IdleIndex = 1
	IdleArray = {"Movement","Refresh"} -- Default Idle Set Is Movement --
	Armor = 'None'
	StunIndex = 0
	Lock_Main = 'OFF' -- Set Default Lock Main Weapon ON or OFF Here --
	Obi = 'ON' -- Turn Default Obi ON or OFF Here --
	LowNuke = 'ON' -- Set Default Low Tier Nuke ON or OFF Here --
	MB = 'OFF' -- Set Default MB ON or OFF Here --
	Elemental_Staff = 'ON' -- Set Default Precast Elemental Staff ON or OFF Here --
	Enspells = 'OFF' -- Set Default Enspells ON or OFF Here --
	Enspell_TP = 'OFF'
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --

	-- LockStyle --
	send_command('wait 6;input /lockstyleset 2')
	-- AutoExec Loader by Job:
	-- Init Settings --
	send_command('wait 1; exec eliissa_settings.txt')
	send_command('wait 1; exec command_aliases.txt')	
	-- Keybind Swaps --
	send_command('bind f9 gs c lockmain') -- ACC toggle
	--send_command('bind f10 gs c C6') -- Idle Toggle
	--send_command('bind ^` gs c Z1') -- Auto Lockstyle Update
	send_command('bind pageup fillmode') -- ACC toggle	
--	send_command('bind ^b input /attack <t>; wait 0.1;input //sat youattack shypar; wait 0.1; input //sat youattack bleupup' )
	send_command('bind ^b input //sat youattack shypar; wait 0.1; input //sat youattack bleupup' )
	
	send_command('wait 1; exec command_aliases.txt')	
	
	Low_Tier_Spells = S{
			'Fire','Aero','Water','Blizzard','Stone','Thunder','Fire II','Aero II','Water II',
			'Blizzard II','Stone II','Thunder II'}

	Non_Obi_Spells = S{
			'Burn','Choke','Drown','Frost','Rasp','Shock','Impact','Anemohelix','Cryohelix',
			'Geohelix','Hydrohelix','Ionohelix','Luminohelix','Noctohelix','Pyrohelix'}
			
	Enhancing_Composure_Spells = S{
			'Haste','Haste II','Flurry','Flurry II','Regen','Regen II','Klimaform'}		
			
	Enfeebling_Potency_Spells = S{
			'Slow','Slow II','Paralyze','Paralyze II','Blind','Blind II','Addle','Addle II'}

	Enfeebling_Duration_Spells = S{
			'Sleep','Sleep II','Sleepga','Inundation','Dia','Dia II','Dia III',	'Gravity','Bind','Silence','Break'}

	Elemental_WS_List = S{
			'Sanguine Blade','Seraph Blade','Seraph Strike','Red Lotus Blade'}			

	Cure_Spells = {"Cure","Cure II","Cure III","Cure IV"} -- Cure Degradation --
	Curaga_Spells = {"Curaga","Curaga II"} -- Curaga Degradation --
	sc_map = {SC1 = "Composure", SC2 = "Stun", SC3 = "Chainspell"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --

	sets.Idle = {
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Homiliary",
		head="Viti. Chapeau +3",
		body="Jhakri Robe +2",
		hands="Volte Gloves",
		legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
		feet={ name="Chironic Slippers", augments={'Attack+4','MND+5','"Refresh"+2','Mag. Acc.+18 "Mag.Atk.Bns."+18',}},
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Defending Ring",
		right_ring="Gelatinous Ring +1",
		back="Moonbeam Cape",
			}
			
	-- Idle Sets --
	sets.Idle.Refresh = {
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Homiliary",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Jhakri Robe +2",
		hands="Volte Gloves",
		legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
		feet={ name="Chironic Slippers", augments={'Attack+4','MND+5','"Refresh"+2','Mag. Acc.+18 "Mag.Atk.Bns."+18',}},
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			}
	
	sets.Idle.Movement = set_combine(sets.Idle.Refresh,{
		main="Sakpata's Sword",
		sub="Sacro Bulwark",
		ammo="Homiliary",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body="Lethargy Sayon +2",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Loricate Torque +1", augments={'Path: A',}},
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			})
			
	sets.Resting = set_combine(sets.Idle.Movement,{
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Homiliary",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Jhakri Robe +2",
		hands="Volte Gloves",
		legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
		feet={ name="Chironic Slippers", augments={'Attack+4','MND+5','"Refresh"+2','Mag. Acc.+18 "Mag.Atk.Bns."+18',}},
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			})

	-- PDT Set --
	sets.PDT = {}

	-- Sublimation Set --
	sets.Sublimation = {
		main="Daybreak",
		sub="Genmei Shield",
		ammo="Homiliary",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Jhakri Robe +2",
		hands="Volte Gloves",
		legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
		feet={ name="Chironic Slippers", augments={'Attack+4','MND+5','"Refresh"+2','Mag. Acc.+18 "Mag.Atk.Bns."+18',}},
		neck="Loricate Torque +1",
		waist="Embla Sash",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			}

	sets.Precast = {}

	-- Fastcast Set (empty = To Fix Club/Staff Issue) --
	sets.Precast.FastCast = {
		 main={ name="Vitiation Sword", augments={'Path: C',}},
		sub="Sacro Bulwark",
		ammo="Staunch Tathlum",
		head="Atrophy Chapeau +3",
		body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
		hands={ name="Leyline Gloves", augments={'Accuracy+15','Mag. Acc.+15','"Mag.Atk.Bns."+15','"Fast Cast"+3',}},
		legs="Aya. Cosciales +2",
		feet="Aya. Gambieras +2",
		neck="Loricate Torque +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Malignance Earring",
		left_ring="Lebeche Ring",
		right_ring="Defending Ring",
		back="Perimede Cape",
			}

	-- Elemental Staves --

	-- Precast Enhancing Magic --
	sets.Precast['Enhancing Magic'] = set_combine(sets.Precast.FastCast,{waist = "Siegel Sash"})

	-- Precast Enfeebling Magic --
	sets.Precast['Enfeebling Magic'] = set_combine(sets.Precast.FastCast,{head="Leth. Chappel +1"})

	-- Precast Cure Set --
	sets.Precast.Cure = set_combine(sets.Precast.FastCast,{
        legs="Doyen Pants"
			})
			
	-- Precast Dispelga --	
	
	sets.Precast.Dispelga = set_combine(sets.Precast.FastCast,{main="Daybreak"})				

	-- Midcast Base Set --
	sets.Midcast = {}

	-- Haste Set --
	sets.Midcast.Haste = {
		main="Maxentius",
		sub="Ammurapi Shield",
		ammo="Regal Gem",
        head="Leth. Chappel +2",
		body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
        hands="Atrophy Gloves +3",
        legs="Leth. Fuseau +2",
        feet="Leth. Houseaux +2",
		neck="Dls. Torque +2",
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back="Moonbeam Cape",
			}

	-- Cure Set --
	sets.Midcast.Cure = {
		main="Daybreak",
		sub="Sacro Bulwark",
		ammo="Regal Gem",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" potency +6%','"Conserve MP"+7',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Bishop's Sash",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Stikini Ring +1",
		right_ring="Menelaus's Ring",
		back="Tempered Cape +1",
			}

	-- Curaga Set --
	sets.Midcast.Curaga = {
		main="Daybreak",
		sub="Sacro Bulwark",
		ammo="Regal Gem",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" potency +6%','"Conserve MP"+7',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Bishop's Sash",
		left_ear="Meili Earring",
		right_ear="Beatific Earring",
		left_ring="Stikini Ring +1",
		right_ring="Menelaus's Ring",
		back="Tempered Cape +1",
			}
			
	-- Cure w/ Weather Set --
	sets.Midcast.CureWeather = {
		 main="Chatoyant Staff",
		sub="Enki Strap",
		ammo="Regal Gem",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Kaykaus Bliaut +1", augments={'MP+80','"Cure" potency +6%','"Conserve MP"+7',}},
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Kaykaus Tights +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		feet={ name="Kaykaus Boots +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Korin Obi",
		left_ear="Meili Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Menelaus's Ring",
		back="Twilight Cape",
			}			

	-- Enhancing Magic --
	sets.Midcast['Enhancing Magic'] = set_combine(sets.Midcast.Haste,{
        main="Pukulatmuj +1",
		sub={ name="Forfend +1", augments={'Path: A',}},
		ammo="Regal Gem",
		head="Befouled Crown",
		body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
		hands={ name="Viti. Gloves +3", augments={'Enhancing Magic duration',}},
		legs="Atrophy Tights +3",
		feet="Leth. Houseaux +2",
		neck="Incanter's Torque",
		waist="Olympus Sash",
		left_ear="Mimir Earring",
		right_ear={ name="Lethargy Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Ghostfyre Cape", augments={'Enfb.mag. skill +9','Enha.mag. skill +9','Enh. Mag. eff. dur. +20',}},
			})

	-- Composure(Enhancing Magic On Others) Set --
	sets.Composure = set_combine(sets.Midcast['Enhancing Magic'],{
    	main={ name="Colada", augments={'Enh. Mag. eff. dur. +4','STR+3','Mag. Acc.+9','"Mag.Atk.Bns."+19','DMG:+1',}},
		sub="Ammurapi Shield",
		ammo="Regal Gem",
		head="Leth. Chappel +2",
		body="Lethargy Sayon +2",
		hands="Atrophy Gloves +3",
		legs="Leth. Fuseau +2",
		feet="Leth. Houseaux +2",
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Embla Sash",
		left_ear="Mimir Earring",
		right_ear={ name="Lethargy Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Ghostfyre Cape", augments={'Enfb.mag. skill +9','Enha.mag. skill +9','Enh. Mag. eff. dur. +20',}},
			})
			
	-- Refresh --
	sets.Midcast.Refresh = set_combine(sets.Composure,{
    	main={ name="Colada", augments={'Enh. Mag. eff. dur. +4','STR+3','Mag. Acc.+9','"Mag.Atk.Bns."+19','DMG:+1',}},
        sub="Ammurapi Shield",		
        head="Amalric Coif +1",
        body="Atrophy Tabard +3",
        hands="Atrophy Gloves +3",
        back="Ghostfyre Cape",
        neck="Dls. Torque +2",
        legs="Leth. Fuseau +2",
        feet="Leth. Houseaux +2",
		right_ear={ name="Lethargy Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},
			})			

	-- Stoneskin --
	sets.Midcast.Stoneskin = set_combine(sets.Midcast['Enhancing Magic'],{
        neck="Nodens Gorget",
        ear1="Earthcry Earring",
        waist="Siegel Sash",
        legs="Shedir seraweels"	
			})
	
	-- Aquaviel --
	sets.Midcast.Aquaveil = set_combine(sets.Midcast['Enhancing Magic'],{
        main="Sakpata's Sword",
		sub="Ammurapi Shield",
		ammo="Staunch Tathlum",
		head={ name="Amalric Coif +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		body="Lethargy Sayon +2",
		hands="Regal Cuffs",
		legs="Shedir Seraweels",
		feet="Leth. Houseaux +2",
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Emphatikos Rope",
		left_ear="Genmei Earring",
		right_ear={ name="Lethargy Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},
		left_ring="Defending Ring",
		right_ring="Kishar Ring",
		back={ name="Ghostfyre Cape", augments={'Enfb.mag. skill +9','Enha.mag. skill +9','Enh. Mag. eff. dur. +20',}},
			})
			
	-- Phalanx --
	sets.Midcast.Phalanx = set_combine(sets.Midcast['Enhancing Magic'],{
		main="Sakpata's Sword",
		sub={ name="Forfend +1", augments={'Path: A',}},
		ammo="Regal Gem",
		head={ name="Taeon Chapeau", augments={'Phalanx +3',}},
		body={ name="Taeon Tabard", augments={'Phalanx +3',}},
		hands={ name="Taeon Gloves", augments={'Pet: Crit.hit rate +3','Phalanx +3',}},
		legs={ name="Taeon Tights", augments={'Phalanx +2',}},
		feet={ name="Taeon Boots", augments={'"Snapshot"+3','Phalanx +3',}},
		neck="Incanter's Torque",
		waist="Olympus Sash",
		left_ear="Mimir Earring",
		right_ear={ name="Lethargy Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Ghostfyre Cape", augments={'Enfb.mag. skill +9','Enha.mag. skill +9','Enh. Mag. eff. dur. +20',}},	
			})

	sets.Midcast['Phalanx II'] = {
        main="Pukulatmuj +1",        
		sub="Ammurapi Shield",
    	head="Befouled Crown",
        body="Viti. Tabard +3",
        hands="Viti. Gloves +3",
        ring1="Stikini Ring +1",
        ring2="Stikini Ring +1",
        back="Ghostfyre Cape",
        waist="Olympus Sash",
        legs="Atrophy Tights +3",
        feet="Leth. Houseaux +2",
		neck="Incanter's Torque",
       	left_ear="Mimir Earring",
		right_ear={ name="Lethargy Earring", augments={'System: 1 ID: 1676 Val: 0','Accuracy+10','Mag. Acc.+10',}},
			}
	
	--- Enmity ---
	sets.Midcast.Flash = {
		main="Sakpata's Sword",
		sub="Sacro Bulwark",
		ammo="Sapience Orb",
		head="Halitus Helm",
		body="Lethargy Sayon +2",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Eihwaz Ring",
		right_ring="Pernicious Ring",
		back={ name="Sucellos's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Enmity+10','Mag. Evasion+15',}},
		}

	-- Cursna --
	sets.Midcast.Cursna = set_combine(sets.Midcast.Haste,{
        main="Maxentius",
		sub="Ammurapi Shield",
		ammo="Regal Gem",
		head={ name="Kaykaus Mitra +1", augments={'MP+80','"Cure" spellcasting time -7%','Enmity-6',}},
		body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
		hands={ name="Vanya Cuffs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		legs="Atrophy Tights +3",
		feet={ name="Vanya Clogs", augments={'Healing magic skill +20','"Cure" spellcasting time -7%','Magic dmg. taken -3',}},
		neck="Debilis Medallion",
		waist="Bishop's Sash",
		left_ear="Beatific Earring",
		right_ear="Meili Earring",
		left_ring="Haoma's Ring",
		right_ring="Menelaus's Ring",
		back="Tempered Cape +1",
			})

	-- Stun Sets --
	sets.Midcast.Stun = {
		main={ name="Vitiation Sword", augments={'Path: C',}},
		sub="Ammurapi Shield",
		range="Ullr",
		head="Atrophy Chapeau +3",
		body="Atrophy Tabard +3",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.Midcast.Stun.MidACC = set_combine(sets.Midcast.Stun,{})
	sets.Midcast.Stun.HighACC = set_combine(sets.Midcast.Stun.MidACC,{})

	-- Dark Magic Sets --
	sets.Midcast['Dark Magic'] = {
		main="Vitiation Sword",
		sub="Ammurapi Shield",
		ranged="Ullr",
		head = "Atrophy Chapeau +3",
		body = "Atrophy Tabard +3",
		hands="Kaykaus Cuffs +1",
		legs="Atrophy Tights +3",
		feet="Vitiation Boots +3",
		neck="Dls. Torque +2",
		waist="Luminary Sash",
		right_ear="Malignance Earring",
		ear1="Regal Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back  = { name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10',}}	
	}
	
	sets.Midcast['Dark Magic'].MidACC = set_combine(sets.Midcast['Dark Magic'],{})
	
	sets.Midcast['Dark Magic'].HighACC = set_combine(sets.Midcast['Dark Magic'].MidACC,{})
	
	sets.Midcast.Aspir = {
		main={ name="Rubicundity", augments={'Mag. Acc.+10','"Mag.Atk.Bns."+10','Dark magic skill +10','"Conserve MP"+7',}},
		sub="Ammurapi Shield",
		ammo="Regal Gem",
		head="Pixie Hairpin +1",
		body="Atrophy Tabard +3",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs="Atrophy Tights +3",
		feet={ name="Merlinic Crackows", augments={'Mag. Acc.+9','"Fast Cast"+6','CHR+2','"Mag.Atk.Bns."+7',}},
		neck="Erra Pendant",
		waist="Fucho-no-Obi",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Archon Ring",
		right_ring="Evanescence Ring",
		back="Perimede Cape",
			}	
	
	sets.Midcast.Drain = {
		main={ name="Rubicundity", augments={'Mag. Acc.+10','"Mag.Atk.Bns."+10','Dark magic skill +10','"Conserve MP"+7',}},
		sub="Ammurapi Shield",
		ammo="Regal Gem",
		head="Pixie Hairpin +1",
		body="Atrophy Tabard +3",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs="Atrophy Tights +3",
		feet={ name="Merlinic Crackows", augments={'Mag. Acc.+9','"Fast Cast"+6','CHR+2','"Mag.Atk.Bns."+7',}},
		neck="Erra Pendant",
		waist="Fucho-no-Obi",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Archon Ring",
		right_ring="Evanescence Ring",
		back="Perimede Cape",
			}
	
	-- Low Tier Set --
	sets.LowNuke = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Jhakri Coronal +2",
		body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet={ name="Amalric Nails +1", augments={'Mag. Acc.+20','"Mag.Atk.Bns."+20','"Conserve MP"+7',}},
		neck="Sanctity Necklace",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Shiva Ring +1",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
			}

	-- Elemental Sets --
	sets.Midcast['Elemental Magic'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Pemphredo Tathlum",
		head="Jhakri Coronal +2",
		body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet={ name="Amalric Nails +1", augments={'Mag. Acc.+20','"Mag.Atk.Bns."+20','"Conserve MP"+7',}},
		neck="Sanctity Necklace",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Shiva Ring +1",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
			}
	
	sets.Midcast['Elemental Magic'].MidACC = set_combine(sets.Midcast['Elemental Magic'],{})
	
	sets.Midcast['Elemental Magic'].HighACC = set_combine(sets.Midcast['Elemental Magic'].MidACC,{})
	
	-- MB Set --
	sets.MB = {
		main="Maxentius",
		sub="Ammurapi Shield",
		range="Ullr",
		head="Ea Hat +1",
		body="Ea Houppe. +1",
		hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		legs="Ea Slops +1",
		feet="Jhakri Pigaches +2",
		neck="Mizu. Kubikazari",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Mujin Band",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}},
			}	

	-- Enfeebling Sets --
	sets.Midcast['Enfeebling Magic'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		range="Ullr",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Atrophy Tabard +3",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Snotra Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.Midcast['Enfeebling Magic'].MidACC =  set_combine(sets.Midcast['Enfeebling Magic'],{
		body="Atrophy Tabard +3",
			})
	
	sets.Midcast['Enfeebling Magic'].HighACC = set_combine(sets.Midcast['Enfeebling Magic'].MidACC,{
		body="Atrophy Tabard +3",
			})	
	
	-- Enfeebling Potency Sets --
	sets.Midcast['Enfeebling Magic'].Potency = {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Regal Gem",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Lethargy Sayon +2",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.Midcast['Enfeebling Magic'].Potency.MidACC =  set_combine(sets.Midcast['Enfeebling Magic'].Potency,{
		body="Atrophy Tabard +3",
			})	
	
	sets.Midcast['Enfeebling Magic'].Potency.HighACC = set_combine(sets.Midcast['Enfeebling Magic'].Potency.MidACC,{
			body="Atrophy Tabard +3",
			})
	
	-- Enfeebling Duration Sets --
	sets.Midcast['Enfeebling Magic'].Duration = {
		main="Daybreak",
		sub="Ammurapi Shield",
		range="Ullr",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Atrophy Tabard +3",
		hands="Regal Cuffs",
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist={ name="Obstin. Sash", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear="Snotra Earring",
		left_ring="Stikini Ring +1",
		right_ring="Kishar Ring",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.Midcast['Enfeebling Magic'].Duration.MidACC =  set_combine(sets.Midcast['Enfeebling Magic'].Duration,{
		body="Atrophy Tabard +3",
			})	
	
	sets.Midcast['Enfeebling Magic'].Duration.HighACC = set_combine(sets.Midcast['Enfeebling Magic'].Duration.MidACC,{
		body="Atrophy Tabard +3",
			})	

	-- Enfeebling: Frazzle II Sets --
	sets.Midcast['Frazzle II'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		range="Ullr",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Atrophy Tabard +3",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Snotra Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.Midcast['Frazzle II'] =  set_combine(sets.Midcast['Frazzle II'],{})
	
	sets.Midcast['Frazzle II'].HighACC = set_combine(sets.Midcast['Frazzle II'].MidACC,{})	
	
	-- Enfeebling: Frazzle II Sets --
	sets.Midcast['Frazzle III'] = {
		main="Daybreak",
		sub="Ammurapi Shield",
		range="Ullr",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Atrophy Tabard +3",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Snotra Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.Midcast['Frazzle III'] =  set_combine(sets.Midcast['Frazzle III'],{})
	
	sets.Midcast['Frazzle III'].HighACC = set_combine(sets.Midcast['Frazzle III'].MidACC,{})

	-- Enfeebling: Gravity II Sets --
	sets.Midcast['Gravity II'] =  {
		main="Daybreak",
		sub="Ammurapi Shield",
		ammo="Regal Gem",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Lethargy Sayon +2",
		hands={ name="Kaykaus Cuffs +1", augments={'MP+80','MND+12','Mag. Acc.+20',}},
		legs={ name="Chironic Hose", augments={'Weapon Skill Acc.+7','Mag. Acc.+28','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
		feet={ name="Vitiation Boots +3", augments={'Immunobreak Chance',}},
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist="Luminary Sash",
		left_ear="Regal Earring",
		right_ear="Snotra Earring",
		left_ring="Kishar Ring",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}

	--Dispel Sets--
	sets.Midcast.Dispel = set_combine(sets.Midcast['Enfeebling Magic'].HighACC,{
        neck="Dls. Torque +2"
			})
			
	-- Dispelga (Daybreak) Set --						
	sets.Midcast.Dispelga = set_combine(sets.Midcast.Dispel,{main="Daybreak"})				
	
	-- Impact --
	sets.Midcast.Impact = {
		main="Daybreak",
		sub="Ammurapi Shield",
		range="Ullr",
		head = "none",
		body = "Twilight cloak",
		hands="Kaykaus Cuffs +1",
		legs="Jhakri Slops +2",
		feet="Vitiation Boots +3",
		neck="Dls. Torque +2",
		waist="Luminary Sash",
		right_ear="Malignance Earring",
		ear1="Regal Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10',}}
			}

	-- Elemental Obi/Twilight Cape --
	sets.Obi = {}
	sets.Obi.Lightning = {back="Twilight Cape",waist='Hachirin-no-Obi'}
	sets.Obi.Water = {back="Twilight Cape",waist='Hachirin-no-Obi'}
	sets.Obi.Fire = {back="Twilight Cape",waist='Hachirin-no-Obi'}
	sets.Obi.Ice = {back="Twilight Cape",waist='Hachirin-no-Obi'}
	sets.Obi.Wind = {back="Twilight Cape",waist='Hachirin-no-Obi'}
	sets.Obi.Earth = {back="Twilight Cape",waist='Hachirin-no-Obi'}
	sets.Obi.Light = {back="Twilight Cape",waist='Hachirin-no-Obi'}
	sets.Obi.Dark = {waist='Hachirin-no-Obi'}

	-- JA Sets --
	sets.JA = {}
	sets.JA.Chainspell = {body="Viti. Tabard +3"}
	sets.JA.Saboteur = {hands="Leth. Ganth. +2"}
	sets.JA.Vallation = {
		main="Sakpata's Sword",
		sub="Sacro Bulwark",
		ammo="Sapience Orb",
		head="Halitus Helm",
		body="Lethargy Sayon +2",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Eihwaz Ring",
		right_ring="Pernicious Ring",
		back={ name="Sucellos's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Enmity+10','Mag. Evasion+15',}},
		}
	sets.JA.Valiance = {
		main="Sakpata's Sword",
		sub="Sacro Bulwark",
		ammo="Sapience Orb",
		head="Halitus Helm",
		body="Lethargy Sayon +2",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Eihwaz Ring",
		right_ring="Pernicious Ring",
		back={ name="Sucellos's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Enmity+10','Mag. Evasion+15',}},
		}
	sets.JA.Pflug = {
		main="Sakpata's Sword",
		sub="Sacro Bulwark",
		ammo="Sapience Orb",
		head="Halitus Helm",
		body="Lethargy Sayon +2",
		hands={ name="Nyame Gauntlets", augments={'Path: B',}},
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck="Warder's Charm +1",
		waist="Flume Belt",
		left_ear="Genmei Earring",
		right_ear="Etiolation Earring",
		left_ring="Eihwaz Ring",
		right_ring="Pernicious Ring",
		back={ name="Sucellos's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','Enmity+10','Mag. Evasion+15',}},
		}

	-- Melee Sets --
	sets.Melee = {
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Jhakri Slops +2",
		feet="Malignance Boots",
		neck="Anu Torque",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Sherida Earring",
		left_ring="Petrov Ring",
		right_ring="Hetairoi Ring",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
			}
	
	sets.Melee.MidACC = set_combine(sets.Melee,{
		 ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Jhakri Slops +2",
		feet="Malignance Boots",
		neck="Lissome Necklace",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Crep. Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
		})
	
	sets.Melee.HighACC = set_combine(sets.Melee.MidACC,{})
	
	-- Enspell TP Sets --
	sets.Melee.Enspell = {
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Aya. Manopolas +2",
		legs="Jhakri Slops +2",
		feet="Malignance Boots",
		neck="Anu Torque",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Sherida Earring",
		left_ring="Petrov Ring",
		right_ring="Hetairoi Ring",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
			}
	
	sets.Melee.Enspell.MidACC = set_combine(sets.Melee.Enspell,{
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Jhakri Slops +2",
		feet="Malignance Boots",
		neck="Sanctity Necklace",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Telos Earring",
		right_ear="Sherida Earring",
		left_ring="Cacoethic Ring",
		right_ring="Cacoethic Ring +1",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
	})
	
	sets.Melee.Enspell.HighACC = set_combine(sets.Melee.Enspell.MidACC,{})	

	-- WS Base Set --
	sets.WS = {
		ammo="Regal Gem",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
		hands="Jhakri Cuffs +2",
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet="Leth. Houseaux +2",
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Shukuyu Ring",
		right_ring="Rufescent Ring",
		back={ name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
			}

	-- Chant du Cygne Sets --
	sets.WS["Chant du Cygne"] = {
		ammo="Yetshila",
		head={ name="Blistering Sallet +1", augments={'Path: A',}},
		body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
		hands="Malignance Gloves",
		legs={ name="Zoar Subligar +1", augments={'Path: A',}},
		feet="Thereoid Greaves",
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Brutal Earring",
		left_ring="Ilabrat Ring",
		right_ring="Shukuyu Ring",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
			}
	
	sets.WS["Chant du Cygne"].MidACC = set_combine(sets.WS["Chant du Cygne"],{})
	
	sets.WS["Chant du Cygne"].HighACC = set_combine(sets.WS["Chant du Cygne"].MidACC,{})
	

	-- Requiescat Sets --
	sets.WS.Requiescat = {
		ammo="Regal Gem",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body="Ayanmo Corazza +2",
		hands={ name="Viti. Gloves +3", augments={'Enhancing Magic duration',}},
		legs={ name="Viti. Tights +3", augments={'Enspell Damage','Accuracy',}},
		feet={ name="Carmine Greaves +1", augments={'Accuracy+12','DEX+12','MND+20',}},	
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Telos Earring",
		left_ring="Rufescent Ring",
		right_ring="Ilabrat Ring",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.WS.Requiescat.MidACC = set_combine(sets.WS.Requiescat,{})
	
	sets.WS.Requiescat.HighACC = set_combine(sets.WS.Requiescat.MidACC,{})
	
	-- Sanguine Blade Sets --
	sets.WS['Sanguine Blade'] = {
		ammo="Pemphredo Tathlum",
		head="Pixie Hairpin +1",
		body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands="Jhakri Cuffs +2",
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet="Leth. Houseaux +2",
		neck="Baetyl Pendant",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear="Malignance Earring",
		left_ring="Freke Ring",
		right_ring="Archon Ring",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.WS['Sanguine Blade'].MidACC = set_combine(sets.WS['Sanguine Blade'],{})
	
	sets.WS['Sanguine Blade'].HighACC = set_combine(sets.WS['Sanguine Blade'].MidACC,{})

	-- Savage Blade Sets --
	sets.WS['Savage Blade'] = {
		ammo="Regal Gem",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands="Jhakri Cuffs +2",
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet="Leth. Houseaux +2",
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Shukuyu Ring",
		right_ring="Stikini Ring +1",
		back={ name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
			}
	
	sets.WS['Savage Blade'].MidACC = set_combine(sets.WS['Savage Blade'],{})
	
	sets.WS['Savage Blade'].HighACC = set_combine(sets.WS['Savage Blade'].MidACC,{})	
	
	-- Seraph Blade Sets --
	sets.WS['Seraph Blade'] = {
		ammo="Regal Gem",
		head="Jhakri Coronal +2",
		body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		hands="Jhakri Cuffs +2",
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet="Leth. Houseaux +2",
		neck="Baetyl Pendant",
		waist="Sacro Cord",
		left_ear="Regal Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Freke Ring",
		right_ring="Rufescent Ring",
		back={ name="Sucellos's Cape", augments={'MND+20','Mag. Acc+20 /Mag. Dmg.+20','Mag. Acc.+10','Weapon skill damage +10%',}},
			}
	
	sets.WS['Seraph Blade'].MidACC = set_combine(sets.WS['Seraph Blade'],{})
	
	sets.WS['Seraph Blade'].HighACC = set_combine(sets.WS['Seraph Blade'].MidACC,{})	

	-- Knights of Round Set --
	sets.WS["Knights of Round"] = {}

	-- Exenterator Sets --
	sets.WS.Exenterator = {}
	
	sets.WS.Exenterator.MidACC = set_combine(sets.WS.Exenterator,{})
	
	sets.WS.Exenterator.HighACC = set_combine(sets.WS.Exenterator.MidACC,{})

	-- Evisceration Sets --
	sets.WS.Evisceration = {
		ammo="Yetshila",
		head={ name="Blistering Sallet +1", augments={'Path: A',}},
		body={ name="Viti. Tabard +3", augments={'Enhances "Chainspell" effect',}},
		hands="Malignance Gloves",
		legs={ name="Zoar Subligar +1", augments={'Path: A',}},
		feet="Thereoid Greaves",
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Brutal Earring",
		left_ring="Ilabrat Ring",
		right_ring="Shukuyu Ring",
		back={ name="Sucellos's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},	
		}
	
	sets.WS.Evisceration.MidACC = set_combine(sets.WS.Evisceration,{})
	
	sets.WS.Evisceration.HighACC = set_combine(sets.WS.Evisceration.MidACC,{})
	
	-- Black Halo Sets --
	sets.WS['Black Halo'] = {
		ammo="Regal Gem",
		head={ name="Viti. Chapeau +3", augments={'Enfeebling Magic duration','Magic Accuracy',}},
		body={ name="Nyame Mail", augments={'Path: B',}},
		hands="Jhakri Cuffs +2",
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet="Leth. Houseaux +2",
		neck={ name="Dls. Torque +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Regal Earring",
		right_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
		left_ring="Shukuyu Ring",
		right_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		back={ name="Sucellos's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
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
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
	elseif spell.type == "WeaponSkill" and spell.target.distance > target_distance and player.status == 'Engaged' then -- Cancel WS If You Are Out Of Range --
		cancel_spell()
		add_to_chat(123, spell.name..' Canceled: [Out of Range]')
		return
	elseif spell.english:startswith("Cure") and player.mp<actualCost(spell.mp_cost) then
		degrade_spell(spell,Cure_Spells)
	elseif spell.english:startswith("Curaga") and player.mp<actualCost(spell.mp_cost) then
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
			elseif spell.english == "Stun" then
				if buffactive.Composure then -- Cancel Composure When You Cast Stun --
					cast_delay(0.2)
					send_command('cancel Composure')
				end
				equip(sets.Precast.FastCast)
			elseif spell.english == "Impact" then
				equip(set_combine(sets.Precast.FastCast,{body="Twilight Cloak"}))
			elseif spell.english:startswith("En") and Enspells == 'ON' then
				local list={Dark="blizzard",Water="water",Earth="stone",Ice="blizzard",Fire="fire",Wind="aero",Lightning="thunder",Light="fire"}
				if spell.english ~= 'En'..list[world.day_element]..''..(spell.english:endswith(' II') and ' II' or '') then
					cancel_spell()
					send_command('@input /ma "En'..list[world.day_element]..''..(spell.english:endswith(' II') and ' II' or '')..'" <me>')
					return
				end
			elseif spell.english == 'Utsusemi: Ni' then
				if buffactive['Copy Image (3)'] then
					cancel_spell()
					add_to_chat(123, spell.name .. ' Canceled: [3 Images]')
					return
				else
					equip(sets.Precast.FastCast)
				end
			elseif spell.english == 'Dispelga' then
				equip(sets.Precast.Dispelga)					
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
			equipSet = sets.WS
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
			if (spell.english == "Chant du Cygne" or spell.english == "Evisceration") and player.tp > 2990 then -- Equip Jupiter's Pearl When You Have 3000 TP --
				equipSet = set_combine(equipSet,{ear1="Jupiter's Pearl"})
			end
			if Elemental_WS_List:contains(spell.english) then
				if (world.day_element == spell.element or world.weather_element == spell.element) and sets.Obi[spell.element] then
					equipSet = set_combine(equipSet,sets.Obi[spell.element])
				end
			end				
			equip(equipSet)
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
			if world.day_element == spell.element then
				equipSet = set_combine(equipSet,{back="Twilight Cape",waist="Hachirin-no-Obi"})				
			end
			if world.weather_element == spell.element then
				equipSet = set_combine(equipSet,sets.Midcast.CureWeather)				
			end				
		elseif spell.english:startswith('Refresh') then
			equipSet = equipSet.Refresh			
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
		elseif Low_Tier_Spells:contains(spell.english) and LowNuke == 'ON' then
			equipSet = set_combine(equipSet,sets.LowNuke)
		elseif spell.skill == 'Elemental Magic' and MB == 'ON' then
			equipSet = set_combine(equipSet,sets.MB)		
		elseif spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then
				send_command('@wait 1.7; cancel Copy Image*')
			end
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
			if Enfeebling_Potency_Spells:contains(spell.english) then
				equipSet = equipSet.Potency
			end
			if Enfeebling_Duration_Spells:contains(spell.english) then
				equipSet = equipSet.Duration
			end		
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
		    if (Enfeebling_Potency_Spells:contains(spell.english) or spell.english:startswith('Gravity')) and buffactive.Saboteur then
                equipSet = set_combine(equipSet,sets.JA.Saboteur)   
			end				
			if equipSet[spell.type] then
				equipSet = equipSet[spell.type]
			end
			if (spell.skill == 'Elemental Magic' or spell.english:startswith('Cur') or spell.english:startswith('Bio') or spell.english:startswith('Dia') or spell.english == 'Aspir' or spell.english == 'Drain') and not Non_Obi_Spells:contains(spell.english) and (world.day_element == spell.element or world.weather_element == spell.element) and sets.Obi[spell.element] and Obi == 'ON' and spell.english ~= "Cursna" then -- Use Obi Toggle To Equip Normal Waist Gear --
				equipSet = set_combine(equipSet,sets.Obi[spell.element])
			end
		end
	end
	if buffactive.Composure and spell.skill == "Enhancing Magic" and spell.target.type == 'PLAYER' and Enhancing_Composure_Spells:contains(spell.english) or spell.english:startswith('Haste') or spell.english:startswith('Protect') or spell.english:startswith('Shell') or spell.english:endswith('storm') then -- Equip Composure Set When You Cast Enhancing Spells On Others --
		equipSet = set_combine(equipSet,sets.Composure)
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
		equipSet = sets.Melee
		if Enspell_TP == 'ON' then
			equipSet = equipSet.Enspell
		end		
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		equip(equipSet)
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
	if command == 'C1' then -- Accuracy Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		add_to_chat(158,'Accuracy Level: ' .. AccArray[AccIndex])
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
	elseif command == 'enspelltp' then -- Enspell TP Toggle --
		if Enspell_TP == 'ON' then
			Enspell_TP = 'OFF'
			add_to_chat(123,'Enspell TP: [OFF]')
		else
			Enspell_TP = 'ON'
			add_to_chat(158,'Enspell TP: [ON]')
		end
		status_change(player.status)	
	-- New bits --
	elseif command == 'sstorm' then 
		send_command('input /ma "Aurorastorm" Shypar')	
	elseif command == 'F1' then 
		send_command('input /assist Balguss; wait 1;input /ma "Fire" <t>')
	elseif command == 'F2' then 
		send_command('input /assist Balguss; wait 1;input /ma "Fire II" <t>')
	elseif command == 'F3' then 
		send_command('input /assist Balguss; wait 1;input /ma "Fire III" <t>')
	elseif command == 'F4' then 
		send_command('input /assist Balguss; wait 1;input /ma "Fire IV" <t>')
	elseif command == 'F5' then 
		send_command('input /assist Balguss; wait 1;input /ma "Fire V" <t>')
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
		send_command('input /assist Balguss; wait 1;input /ma "Blizzard" <t>')
	elseif command == 'B2' then 
		send_command('input /assist Balguss; wait 1;input /ma "Blizzard II" <t>')
	elseif command == 'B3' then 
		send_command('input /assist Balguss; wait 1;input /ma "Blizzard III" <t>')
	elseif command == 'B4' then 
		send_command('input /assist Balguss; wait 1;input /ma "Blizzard IV" <t>')
	elseif command == 'B5' then 
		send_command('input /assist Balguss; wait 1;input /ma "Blizzard V" <t>')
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
		send_command('input /assist Balguss; wait 1;input /ma "Aero" <t>')
	elseif command == 'A2' then 
		send_command('input /assist Balguss; wait 1;input /ma "Aero II" <t>')
	elseif command == 'A3' then 
		send_command('input /assist Balguss; wait 1;input /ma "Aero III" <t>')
	elseif command == 'A4' then 
		send_command('input /assist Balguss; wait 1;input /ma "Aero IV" <t>')
	elseif command == 'A5' then 
		send_command('input /assist Balguss; wait 1;input /ma "Aero V" <t>')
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
		send_command('input /assist Balguss; wait 1;input /ma "Stone" <t>')
	elseif command == 'S2' then 
		send_command('input /assist Balguss; wait 1;input /ma "Stone II" <t>')
	elseif command == 'S3' then 
		send_command('input /assist Balguss; wait 1;input /ma "Stone III" <t>')
	elseif command == 'S4' then 
		send_command('input /assist Balguss; wait 1;input /ma "Stone IV" <t>')
	elseif command == 'S5' then 
		send_command('input /assist Balguss; wait 1;input /ma "Stone V" <t>')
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
		send_command('input /assist Balguss; wait 1;input /ma "Thunder" <t>')
	elseif command == 'T2' then 
		send_command('input /assist Balguss; wait 1;input /ma "Thunder II" <t>')
	elseif command == 'T3' then 
		send_command('input /assist Balguss; wait 1;input /ma "Thunder III" <t>')
	elseif command == 'T4' then 
		send_command('input /assist Balguss; wait 1;input /ma "Thunder IV" <t>')
	elseif command == 'T5' then 
		send_command('input /assist Balguss; wait 1;input /ma "Thunder V" <t>')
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
		send_command('input /assist Balguss; wait 1;input /ma "Water" <t>')
	elseif command == 'W2' then 
		send_command('input /assist Balguss; wait 1;input /ma "Water II" <t>')
	elseif command == 'W3' then 
		send_command('input /assist Balguss; wait 1;input /ma "Water III" <t>')
	elseif command == 'W4' then 
		send_command('input /assist Balguss; wait 1;input /ma "Water IV" <t>')
	elseif command == 'W5' then 
		send_command('input /assist Balguss; wait 1;input /ma "Water V" <t>')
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
	-- BUFFS --
	elseif command == 'Bu1' then 
		send_command('input /ma "Haste II" Balguss')
	elseif command == 'Bu2' then 
		send_command('input /ma "Refresh III" Balguss')
	-- SLEEPS & ENFEEBS --
	elseif command == 'E1' then 
		send_command('input /assist Balguss; wait 1;input /ma "Dia III" <t>')
	elseif command == 'E2' then 
		send_command('input /ma "Dia II" <bt>')			
	elseif command == 'E3' then 
		send_command('input /assist Balguss; wait 1;input /ma "Silence" <t>')
	elseif command == 'E4' then 
		send_command('input /ma "Silence" <bt>')	
	elseif command == 'E5' then 
		send_command('input /assist Balguss; wait 1;input /ma "Slow II" <t>')
	elseif command == 'E6' then 
		send_command('input /ma "Slow" <bt>')
	elseif command == 'E7' then 
		send_command('input /assist Balguss; wait 1;input /ma "Paralyze II" <t>')
	elseif command == 'E8' then 
		send_command('input /ma "Paralyze" <bt>')
	elseif command == 'E9' then 
		send_command('input /assist Balguss; wait 1;input /ma "Distract III" <t>')
	elseif command == 'E10' then 
		send_command('input /ma "Distract" <bt>')	
	elseif command == 'E11' then 
		send_command('input /assist Balguss; wait 1;input /ma "Frazzle III" <t>')
	elseif command == 'E12' then 
		send_command('input /ma "Frazzle" <bt>')		
	elseif command == 'dispa' then 
		send_command('input /assist Balguss; wait 1;input /ma "Dispel" <t>')
	elseif command == 'E14' then 
		send_command('input /ma "Dispel" <bt>')	
	elseif command == 'E15' then 
		send_command('input /assist Balguss; wait 1;input /ma "Drain" <t>')
	elseif command == 'E16' then 
		send_command('input /ma "Drain" <bt>')	
	elseif command == 'E17' then 
		send_command('input /assist Balguss; wait 1;input /ma "Aspir" <t>')
	elseif command == 'E18' then 
		send_command('input /ma "Aspir III" <bt>')	
	elseif command == 'E19' then 
		send_command('input /assist Balguss; wait 1;input /ma "Sleep" <t>')
	elseif command == 'E20' then 
		send_command('input /ma "Sleep" <bt>')
	elseif command == 'E21' then 
		send_command('input /assist Balguss; wait 1;input /ma "Sleep II" <t>')
	elseif command == 'E22' then 
		send_command('input /ma "Sleep II" <bt>')
	elseif command == 'E23' then 
		send_command('input /assist Balguss; wait 1;input /ma "Sleepga" <t>')
	elseif command == 'E24' then 
		send_command('input /ma "Sleepga" <bt>')
	elseif command == 'E25' then 
		send_command('input /assist Balguss; wait 1;input /ma "Addle II" <t>')		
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
	elseif command == 'Censpell' then -- Enspells Toggle --
		if Enspells == 'ON' then
			Enspells = 'OFF'
			add_to_chat(123,'Enspells: [OFF]')
		else
			Enspells = 'ON'
			add_to_chat(158,'Enspells: [ON]')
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
		disable('main','sub','range','ammo')
	else
		enable('main','sub','range','ammo','ring1','ring2','back')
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
	if player.sub_job == 'WHM' then
		set_macro_page(2, 2)
	elseif player.sub_job == 'SCH' then
		set_macro_page(2, 2)
	elseif player.sub_job == 'SCH' then
		set_macro_page(2, 2)
	elseif player.sub_job == 'DNC' then
		set_macro_page(2, 2)
	elseif player.sub_job == 'WAR' then
		set_macro_page(2, 2)
	elseif player.sub_job == 'NIN' then
		set_macro_page(2, 2)
	else
		set_macro_page(2, 2)
	end
end