--require('no_interruptions')


-- Original: Slore

-------------------------------------------------------------------------------------------------------------------
--  Keybinds
-------------------------------------------------------------------------------------------------------------------

--  Modes:      [ F10 ]             Emergency -PDT Mode
--              [ ALT+F10 ]         Toggle Kiting Mode
--              [ F11 ]             Emergency -MDT Mode
--              [ CTRL+F11 ]        Cycle Casting Modes
--              [ F12 ]             Update Current Gear / Report Current Status
--              [ CTRL+F12 ]        Cycle Idle Modes
--              [ ALT+F12 ]         Cancel Emergency -PDT/-MDT Mode
--              [ ALT+` ]           Toggle Magic Burst Mode
--              [ WIN+D ]           Toggle Death Casting Mode Toggle
--              [ WIN+C ]           Toggle Capacity Points Mode
--
--  Spells:     [ CTRL+` ]          Stun
--              [ ALT+P ]           Shock Spikes
--
--  Weapons:    [ CTRL+W ]          Toggles Weapon Lock
--
--  WS:         [ CTRL+Numpad0 ]    Myrkr
--
--
--              (Global-Binds.lua contains additional non-job-related keybinds)


-------------------------------------------------------------------------------------------------------------------
-- Setup functions for this job.  Generally should not be modified.
-------------------------------------------------------------------------------------------------------------------

-- Initialization function for this job file.
function get_sets()
    mote_include_version = 2

    -- Load and initialize the include file.
    include('Mote-Include.lua')
end


-- Setup vars that are user-independent.  state.Buff vars initialized here will automatically be tracked.
function job_setup()

    state.CP = M(false, "Capacity Points Mode")

    degrade_array = {
        ['Aspirs'] = {'Aspir','Aspir II','Aspir III'}
        }

    lockstyleset = 10

end

-------------------------------------------------------------------------------------------------------------------
-- User setup functions for this job.  Recommend that these be overridden in a sidecar file.
-------------------------------------------------------------------------------------------------------------------

-- Setup vars that are user-dependent.  Can override this function in a sidecar file.
function user_setup()
    state.CastingMode:options('Normal', 'Resistant', 'Spaekona', 'Occult')
    state.IdleMode:options('Normal', 'DT')

    state.WeaponLock = M(false, 'Weapon Lock')
    state.MagicBurst = M(false, 'Magic Burst')
    state.DeathMode = M(false, 'Death Mode')
    state.CP = M(false, "Capacity Points Mode")

    lowTierNukes = S{'Stone', 'Water', 'Aero', 'Fire', 'Blizzard', 'Thunder'}

    -- Additional local binds

    send_command('bind ` gs c toggle MagicBurst')
    send_command('bind @d gs c toggle DeathMode')
    send_command('bind @c gs c toggle CP')
    send_command('bind @w gs c toggle WeaponLock')
    send_command('bind ^numpad0 input /Myrkr')

    select_default_macro_book()
    set_lockstyle()
end

-- Called when this job file is unloaded (eg: job change)
function user_unload()     

send_command('clearbinds') 

end


-- Define sets and vars used by this job file.
function init_gear_sets()
    --------------------------------------
    -- Start defining the sets
    --------------------------------------

    ---- Precast Sets ----

    -- Precast sets to enhance JAs
    sets.precast.JA['Mana Wall'] = {
        feet="Wicce Sabots +3",
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
        }

    sets.precast.JA.Manafont = {body="Arch. Coat +3"}

    -- Fast cast sets for spells
    sets.precast.FC = {
    --    /RDM --15
	ammo="Sapience Orb",  --2
	head={ name="Merlinic Hood", augments={'"Mag.Atk.Bns."+5','"Fast Cast"+7','CHR+8',}}, --15
    body={ name="Merlinic Jubbah", augments={'"Mag.Atk.Bns."+6','"Fast Cast"+7','DEX+1','Mag. Acc.+12',}},  --13
    hands="Volte gloves",  --6
    legs="Agwu's slops",  --7
    feet={ name="Merlinic Crackows", augments={'"Mag.Atk.Bns."+25','"Fast Cast"+7','Mag. Acc.+10',}},  --12
    neck="Voltsurge torque", --4
    waist="Embla sash",  --5
    left_ear="Malignance earring", --4
    right_ear="Loquac. Earring",  --2
    left_ring="Defending Ring",
    right_ring="Kishar Ring",  --4
    back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}, --10
}

    sets.precast.FC['Enhancing Magic'] = set_combine(sets.precast.FC, {
        waist="Siegel Sash",
        back="Perimede Cape",
        })

    sets.precast.FC['Elemental Magic'] = set_combine(sets.precast.FC, {})

    sets.precast.FC.Cure = set_combine(sets.precast.FC, {
        ear1="Mendi. Earring", --5
        ring1="Lebeche Ring", --(2)
        waist="Embla sash", --3/(3)
        })

    sets.precast.FC.Curaga = sets.precast.FC.Cure
    sets.precast.FC.Impact = set_combine(sets.precast.FC, {head=empty, body="Crepuscular cloak"})
    sets.precast.FC.Dispelga = set_combine(sets.precast.FC, {main="Daybreak", sub="Ammurapi Shield"})
    sets.precast.Storm = set_combine(sets.precast.FC, {ring2={name="Stikini Ring +1", bag="wardrobe4"},})

    sets.precast.FC.DeathMode = {
		--main="Hvergelmir", --50
        sub="khonsu",
        ammo="Ghastly Tathlum +1",
        head="Amalric Coif +1", --11
        body="Rosette Jaseran +1", --4
        hands="Spaekona's gloves +3",
		--hands="Agwu's gages",
        legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		--legs="Agwu's slops",  --7
         feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}}, --4
        neck="Sanctity Necklace", --5
        ear1="Etiolation Earring", --1
        ear2="Loquacious Earring", --2
        ring1="Mephitas's Ring +1",
        right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}, --10
        waist="Shinjutsu-no-Obi +1",
        }

    sets.precast.FC.Impact.DeathMode = set_combine(sets.precast.FC.DeathMode, {head=empty, body="Crepuscular Cloak"})

    -- Weaponskill sets

    -- Default set for any weaponskill that isn't any more specifically defined
    sets.precast.WS = {
        ammo="Floestone",
        head="Jhakri Coronal +2",
        body="Jhakri Robe +2",
        hands="Jhakri Cuffs +2",
		legs={ name="Telchine Braconi", augments={'Mag. Acc.+10 "Mag.Atk.Bns."+10','"Fast Cast"+3','Enh. Mag. eff. dur. +10',}},
        feet="Jhakri Pigaches +2",
        neck="Fotia Gorget",
        ear1="Moonshade Earring",
        ear2="Telos Earring",
        ring1="Epaminondas's Ring",
        ring2="Shukuyu Ring",
        back="Relucent Cape",
        waist="Fotia Belt",
        }

    -- Specific weaponskill sets.  Uses the base set if an appropriate WSMod version isn't found.

    sets.precast.WS['Vidohunir'] = {
        ammo="Ghastly Tathlum +1",
        head="Pixie Hairpin +1",
        body={ name="Nyame Mail", augments={'Path: B',}},
        hands="Wicce Gloves +3",
        legs="Wicce Chausses +3",
        feet="Wicce Sabots +3",
        neck="Src. Stole +2",
        ear1="Regal Earring",
        ear2="Moonshade Earring",
        ring1="Cornelia's Ring",
        ring2="Archon Ring",
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
        waist="Acuity belt +1",
        } -- INT

    sets.precast.WS['Myrkr'] = {
        ammo="Psilomene",
        head="Amalric Coif +1",
        body="Amalric Doublet +1",
		hands="Amalric Gages +1",
        legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
        feet={ name="Psycloth Boots", augments={'MP+50','INT+7','"Conserve MP"+6',}},
        neck="Dualism Collar +1",
        ear1="Etiolation Earring",
        ear2="Moonshade Earring",
        ring1="Mephitas's Ring +1",
        ring2="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
        waist="Shinjutsu-no-Obi +1",
        } -- Max MP
		
		sets.precast.WS['Oshala'] = {
        ammo="Oshasha's Treatise",
        head="Wicce Petasos +3",
        body="Wicce Coat +3",
		hands="Gazu Bracelets +1",
        legs="Wicce Chausses +3",
        feet="Wicce Sabots +3",
        neck="Lissome Necklace",
        ear1="Domin. Earring +1",
        ear2="Crepuscular Earring",
        ring1={name="Chirich ring +1", bag="wardrobe3"},
		ring2={name="Chirich ring +1", bag="wardrobe4"},
		back="Aurist's cape +1",
        waist="Eschan Stone",
        }

    ---- Midcast Sets ----

    sets.midcast.FastRecast = {
	ammo="Sapience Orb",
        head="C. Palug crown",
		body="Zendik robe",
        hands="Agwu's gages",
        legs="Agwu's Slops",
        feet="Regal pumps +1",
		neck="Voltsurge Torque",
        ear1="Malignance Earring",
        ear2="Loquacious Earring",
        ring1="Kishar Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}, --10
        waist="Embla sash",
        } -- Haste
		
		sets.midcast.Absorb = {
        --main="Daybreak", --30
        --sub="Sors Shield", --3/(-5)
        ammo="Pemphredo Tathlum",
        head="Amalric Coif +1",
        body="Agwu's Robe",
        hands="Agwu's Gages",
        legs="Agwu's Slops",
        feet="Agwu's Pigaches",
        neck="Src. Stole +2",
        waist={ name="Acuity Belt +1", augments={'Path: A',}},
        left_ear="Malignance Earring",
        right_ear="Wicce Earring +1",
        left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		right_ring= "Prolix Ring",
        back={ name="Aurist's Cape +1", augments={'Path: A',}},
        }

    sets.midcast.Cure = {
        --main="Daybreak", --30
        --sub="Sors Shield", --3/(-5)
        ammo="Esper Stone +1", --0/(-5)
        body="Vanya Robe",
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
        feet="Medium's Sabots", --12
        neck="Nodens Gorget", --5
        ear1="Mendi. Earring", --5
        ear2="Roundel Earring", --5
        ring1="Lebeche Ring", --3/(-5)
        ring2="Haoma's Ring",
        back="Oretan. Cape +1", --6
        waist="Bishop's Sash",
        }

    sets.midcast.Curaga = set_combine(sets.midcast.Cure, {
        neck="Nuna Gorget +1",
        ring1={name="Stikini Ring +1", bag="wardrobe3"},
        ring2={name="Stikini Ring +1", bag="wardrobe4"},
        waist="Luminary Sash",
        })

    sets.midcast.Cursna = set_combine(sets.midcast.Cure, {
        main=gear.Gada_ENH,
        sub="Genmei Shield",
        head="Vanya Hood",
        body="Vanya Robe",
        hands="Vanya cuffs",
        feet="Vanya Clogs",
        neck="Debilis Medallion",
        ear1="Beatific Earring",
        ear2="Meili Earring",
        ring1="Menelaus's Ring",
        ring2="Haoma's Ring",
        })

    sets.midcast['Enhancing Magic'] = {
    --main={ name="Gada", augments={'Enh. Mag. eff. dur. +5','Mag. Acc.+18','"Mag.Atk.Bns."+16','DMG:+10',}},
    --sub="Ammurapi Shield",
    ammo="Staunch Tathlum +1",
    head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
    body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
    hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
    legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
    feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +10',}},
    neck="Incanter's Torque",
    waist="Embla Sash",
    left_ear="Andoaa Earring",
    right_ear="Lugalbanda Earring",
    ring1={name="Stikini Ring +1", bag="wardrobe3"},
    ring2={name="Stikini Ring +1", bag="wardrobe4"},
    back="Fi Follet Cape +1"}

    sets.midcast.EnhancingDuration = {
    --main={ name="Gada", augments={'Enh. Mag. eff. dur. +5','Mag. Acc.+18','"Mag.Atk.Bns."+16','DMG:+10',}},
    --sub="Ammurapi Shield",
    ammo="Staunch Tathlum +1",
    head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
    body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
    hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
    legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
    feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +10',}},
    neck="Incanter's Torque",
    waist="Embla Sash",
    left_ear="Andoaa Earring",
    right_ear="Lugalbanda Earring",
    ring1={name="Stikini Ring +1", bag="wardrobe3"},
    ring2={name="Stikini Ring +1", bag="wardrobe4"},
    back="Fi Follet Cape +1"}

    sets.midcast.Regen = set_combine(sets.midcast.EnhancingDuration, {
        main="Bolelabunga",
        sub="Ammurapi Shield",
		head={ name="Telchine Cap", augments={'Enh. Mag. eff. dur. +10',}},
		body={ name="Telchine Chas.", augments={'Enh. Mag. eff. dur. +10',}},
		hands={ name="Telchine Gloves", augments={'Enh. Mag. eff. dur. +10',}},
		legs={ name="Telchine Braconi", augments={'Enh. Mag. eff. dur. +10',}},
		feet={ name="Telchine Pigaches", augments={'Enh. Mag. eff. dur. +10',}},
        })

    sets.midcast.Refresh = set_combine(sets.midcast.EnhancingDuration, {
        head="Amalric Coif +1",
        --feet="Inspirited Boots",
        waist="Gishdubar Sash",
        back="Grapevine Cape",
        })

    sets.midcast.Stoneskin = set_combine(sets.midcast.EnhancingDuration, {
        neck="Nodens Gorget",
        waist="Siegel Sash",
        })

    sets.midcast.Aquaveil = set_combine(sets.midcast.EnhancingDuration, {
        main="Vadose Rod",
        sub="Ammurapi Shield",
        ammo="Staunch Tathlum +1",
        head="Amalric Coif +1",
		hands="Regal cuffs",
        ear1="Halasz Earring",
        ring1="Freke Ring",
        ring2="Evanescence Ring",
        waist="Emphatikos Rope",
        })

    sets.midcast.Protect = set_combine(sets.midcast.EnhancingDuration, {ring1="Sheltered Ring"})
    sets.midcast.Protectra = sets.midcast.Protect
    sets.midcast.Shell = sets.midcast.Protect
    sets.midcast.Shellra = sets.midcast.Protect

    sets.midcast.MndEnfeebles = {
       -- main="Maxentius",
        --sub="Ammurapi Shield",
        ammo="Pemphredo Tathlum",
        head="Cath Palug crown",
        body="Agqu's robe",
		hands="Regal cuffs",
        legs="Arch. Tonban +3",
        feet="Skaoi Boots",
        neck="Erra Pendant",
        ear1="Malignance Earring",
        ear2="Regal Earring",
        ring1={name="Stikini Ring +1", bag="wardrobe3"},
        ring2={name="Stikini Ring +1", bag="wardrobe4"},
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
        waist="Rumination Sash",
        } -- MND/Magic accuracy

    sets.midcast.IntEnfeebles = {
    ammo="Pemphredo Tathlum",
    head="Wicce Petasos +3",
    body="Spaekona's Coat +3",
    hands="Spaekona's Gloves +3",
    legs="Archmage's Tonban +3",
    feet={ name="Arch. Sabots +3", augments={'Increases Aspir absorption amount',}},
    neck={ name="Src. Stole +2", augments={'Path: A',}},
    waist={ name="Acuity Belt +1", augments={'Path: A',}},
    left_ear="Malignance Earring",
    right_ear="Regal earring",
    ring1={name="Stikini Ring +1", bag="wardrobe3"},
        ring2={name="Stikini Ring +1", bag="wardrobe4"},
    back="Aurist's cape +1",
}  
-- INT/Magic accuracy

    sets.midcast.ElementalEnfeeble = sets.midcast.IntEnfeebles
    sets.midcast.Dispelga = set_combine(sets.midcast.IntEnfeebles, {main="Daybreak", sub="Ammurapi Shield"})

    sets.midcast['Dark Magic'] = {
        ammo="Pemphredo Tathlum",
        head="Agwu's Cap",
        body="Wicce Coat +3",
        hands="Arch. Gloves +3",
        legs="Wicce Chausses +3",
        feet="Agwu's Pigaches",
        neck="Erra Pendant",
        ear1="Malignance Earring",
        ear2="Regal Earring",
        ring1={name="Stikini Ring +1", bag="wardrobe3"},
        ring2={name="Stikini Ring +1", bag="wardrobe4"},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
        waist="Luminary Sash",
        }

    sets.midcast.Drain = set_combine(sets.midcast['Dark Magic'], {
        head={ name="Merlinic Hood", augments={'"Drain" and "Aspir" potency +11','MND+1','Mag. Acc.+15','"Mag.Atk.Bns."+8',}},
		hands={ name="Merlinic Dastanas", augments={'"Mag.Atk.Bns."+29','"Drain" and "Aspir" potency +11','MND+7',}},
        feet="Agwu's pigaches",
        ear1="Hirudinea Earring",
        ring1="Evanescence Ring",
        ring2="Archon Ring",
        waist="Fucho-no-obi",
		back="Aurist's cape +1",
        })

    sets.midcast.Aspir = {head={ name="Merlinic Hood", augments={'"Drain" and "Aspir" potency +11','MND+1','Mag. Acc.+15','"Mag.Atk.Bns."+8',}},
		hands={ name="Merlinic Dastanas", augments={'"Mag.Atk.Bns."+29','"Drain" and "Aspir" potency +11','MND+7',}},
        feet="Agwu's pigaches",
        ear1="Hirudinea Earring",
        ring1="Evanescence Ring",
        ring2="Archon Ring",
        waist="Fucho-no-obi",
		back="Aurist's cape +1",
		}

    sets.midcast.Stun = set_combine(sets.midcast['Dark Magic'], {
        feet="Volte Gaiters",
        waist="Channeler's Stone",
        })

    sets.midcast.Death = {
	
	main="Opashoro",
sub="khonsu",
ammo="Sapience Orb", -- FC2
head="Pixie Hairpin +1",
body={ name="Agwu's Robe", augments={'Path: A',}}, -- 10/0, FC8
hands={ name="Agwu's Gages", augments={'Path: A',}}, --8/6, FC6
legs={ name="Agwu's Slops", augments={'Path: A',}}, -- 9/0, FC7
feet={ name="Agwu's Pigaches", augments={'Path: A',}}, -- 6/0, FC4
neck={ name="Src. Stole +2", augments={'Path: A',}}, -- 10/0
waist={ name="Acuity Belt +1", augments={'Path: A',}},
left_ear="Malignance Earring", -- FC4
right_ear="Etiolation Earring", -- FC1
left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
right_ring="Archon Ring",
back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','Haste+10','Phys. dmg. taken-10%',}}, -- 5/0
} --48/6, cap of 40 MBBI, 2242 Idle / 2254 FC / 2239 No MB / [1958] Prime MB, 24/25 Gear Haste + 32FC (relying on Valiance, need 72FC at haste cap to cap recast)
	
       --main="Hvergelmir",
        --sub="khonsu",
        --ammo="Ghastly Tathlum +1",
       -- head="Pixie Hairpin +1",
       --body="Wicce Coat +3",
		--hands={ name="Agwu's Gages", augments={'Path: A',}},
		--legs="Wicce Chausses +3",
		-- feet="Wicce Sabots +3",
		--neck={ name="Src. Stole +2", augments={'Path: A',}},
		--waist={ name="Acuity Belt +1", augments={'Path: A',}},
		--left_ear="Regal Earring",
		--right_ear="Malignance Earring",
		--left_ring={ name="Metamor. Ring +1", augments={'Path: A',}}, --+mAcc
		--right_ring="Archon Ring",
    --back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}},
    --    }

    sets.midcast.Death.Resistant = set_combine(sets.midcast.Death, {
       -- main="Hvergelmir",
        sub="khonsu",
        head="Amalric Coif +1",
        ring2="Shiva Ring +1",
        })

    sets.midcast.Death.Occult = set_combine(sets.midcast.Death, {
        head="Mall. Chapeau +2",
        legs="Perdition Slops",
        feet="Battlecast Gaiters",
        neck="Seraphic Ampulla",
        ear1="Dedition Earring",
        ear2="Telos Earring",
        ring1="Chirich Ring +1",
        ring2="Apate Ring",
        waist="Oneiros Rope",
        })
		
		sets.midcast.Death.Drain = set_combine(sets.midcast.Death, {
        ammo="Pemphredo Tathlum",
    head={ name="Merlinic Hood", augments={'"Drain" and "Aspir" potency +11','MND+1','Mag. Acc.+15','"Mag.Atk.Bns."+8',}},
    body="Wicce Coat +3",
    hands={ name="Merlinic Dastanas", augments={'"Mag.Atk.Bns."+29','"Drain" and "Aspir" potency +11','MND+7',}},
    legs="Wicce chausses +3",
    feet={ name="Agwu's Pigaches", augments={'Path: A',}},
    neck="Erra Pendant",
    waist="Fucho-no-Obi",
    left_ear="Hirudinea Earring",
    right_ear="Regal Earring",
    left_ring="Evanescence Ring",
    right_ring="Archon Ring",
    back={ name="Aurist's Cape +1", augments={'Path: A',}},
        })
		
		sets.midcast.Death.Impact = set_combine(sets.midcast.Death, {
        head=empty,
        body="Crepuscular cloak",
        })
		
		sets.midcast.Death.Aspir = set_combine(sets.midcast.Death, {
        --main="Hvergelmir", --50
        sub="khonsu",
        ammo="Pemphredo Tathlum",
        head={ name="Merlinic Hood", augments={'"Drain" and "Aspir" potency +11','MND+1','Mag. Acc.+15','"Mag.Atk.Bns."+8',}},
		--head="Amalric Coif +1", --11
        --body="Rosette Jaseran +1", --4
		body="Wicce Coat +3",
        hands={ name="Merlinic Dastanas", augments={'"Mag.Atk.Bns."+29','"Drain" and "Aspir" potency +11','MND+7',}},
		--hands="Archmage's gloves +3",
		--hands="Spaekona's gloves +3",
		--hands="Agwu's gages",
        legs="Wicce chausses +3",
		--legs="Agwu's slops",  --7
         feet={ name="Agwu's Pigaches", augments={'Path: A',}}, --4
        neck="Erra Pendant",
        left_ear="Hirudinea Earring",
        right_ear="Regal Earring",
		--ear2="Loquacious Earring", --2
        ring1="Mephitas's Ring +1",
        ring2="Evanescence Ring",
		--ring2="Mephitas's Ring", --5
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}, --10
        waist="Fucho-no-Obi",
		--waist="Shinjutsu-no-Obi +1",
        })

    -- Elemental Magic sets

    sets.midcast['Elemental Magic'] = {
    --main="Laevateinn",
    sub="khonsu",
    ammo="Sroda Tathlum",
    head="Wicce Petasos +3",
	--head="Archmage's petasos +3",
    neck={ name="Src. Stole +2", augments={'Path: A',}},
    ear1="Malignance Earring",
    ear2="Regal Earring",
    body="Wicce Coat +3",
    hands="Wicce Gloves +3",
    ring1="Metamor. Ring +1",
    ring2="Freke ring",
	back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
    waist="Acuity Belt +1",
    legs="Wicce Chausses +3",
    feet="Wicce Sabots +3"
}

    sets.midcast['Elemental Magic'].DeathMode =  {
        ammo="Sroda Tathlum",
	head="Wicce Petasos +3",
    neck={ name="Src. Stole +2", augments={'Path: A',}},
    ear1="Malignance Earring",
    ear2="Regal Earring",
    body="Wicce Coat +3",
    hands="Wicce Gloves +3",
    ring1="Metamor. Ring +1",
    ring2="Freke ring",
	back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
    waist="Acuity Belt +1",
    legs="Wicce Chausses +3",
    feet="Wicce Sabots +3",
        }

    sets.midcast['Elemental Magic'].Resistant = set_combine(sets.midcast['Elemental Magic'], {
        sub="khonsu",
        --legs="Merlinic Shalwar",
        neck="Sanctity Necklace",
        --waist="Yamabuki-no-Obi",
        })

    sets.midcast['Elemental Magic'].Spaekona = set_combine(sets.midcast['Elemental Magic'], {
        sub="khonsu",
        body="Spaekona's Coat +3",
        --legs="Merlinic Shalwar",
        --feet="Merlinic Crackows",
        --neck="Erra Pendant",
        })

    sets.midcast['Elemental Magic'].Occult = set_combine(sets.midcast['Elemental Magic'], {
        head="Mall. Chapeau +2",
        legs="Perdition Slops",
        feet="Battlecast Gaiters",
        neck="Seraphic Ampulla",
        ear1="Dedition Earring",
        ear2="Telos Earring",
        ring1={name="Chirich Ring +1", bag="wardrobe3"},
        ring2={name="Chirich Ring +1", bag="wardrobe4"},
        waist="Oneiros Rope",
        })

    sets.midcast.Impact = set_combine(sets.midcast['Elemental Magic'], {
        ammo="Pemphredo tathlum",
		head=empty,
        body="Crepuscular cloak",
		ring="Metamor. Ring +1",
        ring2="Stikini Ring +1",
		back="Aurist's Cape +1",
        })

    sets.midcast.Impact.Resistant = set_combine(sets.midcast['Elemental Magic'].Resistant, {
        sub="khonsu",
        head=empty,
        body="Crepuscular cloak",
        })

    sets.midcast.Impact.Occult = set_combine(sets.midcast.Impact, {
		body="Crepuscular cloak",
        legs="Perdition Slops",
        feet="Battlecast Gaiters",
        neck="Seraphic Ampulla",
        ear1="Dedition Earring",
        ear2="Telos Earring",
        ring1="Chirich Ring +1",
        ring2="Apate Ring",
        waist="Oneiros Rope",
        })

    -- Initializes trusts at iLvl 119
    sets.midcast.Trust = sets.precast.FC

    sets.resting = {
        --main="Chatoyant Staff",
        waist="Shinjutsu-no-Obi +1",
        }

    -- Idle sets

    sets.idle = {
	    main="Opashoro",
        sub="khonsu",
        ammo="Pemphredo Tathlum",
        head="Volte Beret",
        body="Wicce Coat +3",
        hands="Volte gloves",
        legs="Assid. Pants +1",
        feet="Nyame sollerets",
        neck="Bathy Choker +1",
        ear1="Etiolation Earring",
        ear2="Eabani Earring",
        ring1="Shneddick Ring",
        ring2={name="Stikini Ring +1", bag="wardrobe4"},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
        waist="Carrier's sash",
        }

    sets.idle.DT = set_combine(sets.idle, {
        ammo="Staunch Tathlum +1", --3/3
        head="Amalric Coif +1",
        body="Wicce Coat +3",
        feet="Herald's Gaiters",
        neck="Loricate Torque +1", --6/6
        ear1="Genmei Earring", --2/0
        ring1="Gelatinous Ring +1", --7/(-1)
        ring2="Defending Ring", --10/10
        back="Moonlight Cape", --6/6
        waist="Slipor Sash", --0/3
        })

    sets.idle.ManaWall = {
        feet="Wicce Sabots +3",
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
        }

    sets.idle.DeathMode = {
		sub="khonsu",
		ammo="Psilomene",
		head="Wicce Petasos +3",
		body="Rosette Jaseran +1",
		hands="Volte gloves",
		legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		feet="Wicce Sabots +3",
		neck="Dualism Collar +1",
		waist={ name="Shinjutsu-no-Obi +1", augments={'Path: A',}},
		left_ear="Etiolation Earring",
		right_ear="Halasz Earring",
		left_ring={ name="Mephitas's Ring +1", augments={'Path: A',}},
		right_ring="Mephitas's Ring",
		back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','MP+20','Haste+10','Phys. dmg. taken-10%',}},
	} -- [2242 Idle] / 2254 FC / 2239 No MB / 2234 or 2072 MB

	
	
		--main="Hvergelmir", --50
        --sub="khonsu",
        --ammo="Ghastly Tathlum +1",
        --head="Amalric Coif +1", --11
        --body="Rosette Jaseran +1", --4
        --hands="Spaekona's gloves +3",
		--hands="Agwu's gages",
        --legs={ name="Amalric Slops +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
		--legs="Agwu's slops",  --7
        -- feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}}, --4
        --neck="Sanctity Necklace", --5
        --ear1="Etiolation Earring", --1
       -- ear2="Loquacious Earring", --2
       -- ring1="Mephitas's Ring +1",
        --right_ring="Mephitas's Ring",
		--back={ name="Taranus's Cape", augments={'MP+60','Mag. Acc+20 /Mag. Dmg.+20','"Fast Cast"+10','Phys. dmg. taken-10%',}}, --10
       -- waist="Shinjutsu-no-Obi +1",
        --}

    sets.idle.Town = set_combine(sets.idle, {
        main="Opashoro",
       sub="khonsu",
        ammo="Pemphredo Tathlum",
        head="Volte Beret",
        body="Wicce Coat +3",
        hands="Volte gloves",
        legs="Assid. Pants +1",
        feet="Nyame sollerets",
        neck="Bathy Choker +1",
        ear1="Etiolation Earring",
        ear2="Eabani Earring",
        ring1="Shneddick Ring",
        ring2={name="Stikini Ring +1", bag="wardrobe4"},
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
        waist="Carrier's sash",
        })

    sets.idle.Weak = sets.idle

    -- Defense sets

    sets.defense.PDT = sets.idle.DT
    sets.defense.MDT = sets.idle.DT

    sets.Kiting = {feet="Herald's Gaiters"}
    sets.latent_refresh = {waist="Fucho-no-obi"}
    sets.latent_dt = {ear2="Sorcerer's Earring"}

    sets.magic_burst = {
		--main="Laevateinn",
		sub="khonsu",
		ammo="Ghastly Tathlum +1",
        head="Ea Hat +1", --7/(7)
        body="Wicce Coat +3", --9/(9)
        hands="Agwu's gages", --(6)
        legs="Wicce Chausses +3", --8/(8)
        feet="Agwu's Pigaches",
        neck="Src. Stole +2", --10
		waist="Acuity Belt +1",
		ear1="Regal Earring",
		ear2="Malignance Earring",
		ring1="Freke Ring",
        ring2="Metamor. Ring +1", --(5)
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}},
        }

    sets.magic_burst.Resistant = {
        feet="Merlinic Crackows", --11
        neck="Sanctity Necklace",
        }

    -- Engaged sets

    -- Variations for TP weapon and (optional) offense/defense modes.  Code will fall back on previous
    -- sets if more refined versions aren't defined.
    -- If you create a set with both offense and defense modes, the offense mode should be first.
    -- EG: sets.engaged.Dagger.Accuracy.Evasion

    -- Normal melee group

    sets.engaged = {
        head="Nyame Helm",
        body="Nyame Mail",
        hands="nyame gauntlets",
        legs="Nyame Flanchard",
        feet="Nyame Sollerets",
		waist="Windbuffet Belt +1",
        neck="Lissome necklace",
        ear1="Cessance Earring",
        ear2="Telos Earring",
		ring1={name="Chirich Ring +1", bag="wardrobe3"},
        ring2={name="Chirich Ring +1", bag="wardrobe4"},
        back="Aurist's Cape +1",
        }

    sets.buff.Doom = {
        neck="Nicander's Necklace", --20
        ring1={name="Eshmun's Ring", bag="wardrobe3"}, --20
        ring2={name="Eshmun's Ring", bag="wardrobe4"}, --20
        waist="Gishdubar Sash", --10
        }

    sets.DarkAffinity = {ammo={ name="Ghastly Tathlum +1", augments={'Path: A',}},
		main="Opashoro",
		sub="khonsu",
		head="Pixie Hairpin +1",
		body="Wicce Coat +3", --0/5
		hands={ name="Agwu's Gages", augments={'Path: A',}}, --8/5
		legs="Wicce Chausses +3",
		--legs={ name="Agwu's Slops", augments={'Path: A',}}, --9/0
		feet="Wicce Sabots +3", --6/0
		neck={ name="Src. Stole +2", augments={'Path: A',}}, --10/0
		waist={ name="Acuity Belt +1", augments={'Path: A',}},
		left_ear="Malignance Earring",
		right_ear="Regal Earring",
		left_ring={ name="Metamor. Ring +1", augments={'Path: A',}},
		ring2="Archon Ring",
		back={ name="Taranus's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','Phys. dmg. taken-10%',}}
		}
		
    sets.Obi = {waist="Hachirin-no-Obi"}
    sets.CP = {back="Mecisto. Mantle"}

end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for standard casting events.
-------------------------------------------------------------------------------------------------------------------
-- Set eventArgs.handled to true if we don't want any automatic gear equipping to be done.
-- Set eventArgs.useMidcastGear to true if we want midcast gear equipped on precast.
function job_precast(spell, action, spellMap, eventArgs)
    if spell.action_type == 'Magic' and state.DeathMode.value then
        eventArgs.handled = true
        if spell.english == "Impact" then
            equip(sets.precast.FC.Impact.DeathMode)
			else
			equip(sets.precast.FC.DeathMode)
        end
    end
    if spell.name:startswith('Aspir') then
        refine_various_spells(spell, action, spellMap, eventArgs)
    end
    if buffactive['Mana Wall'] then
        equip(sets.precast.JA['Mana Wall'])
    end
end

function job_post_precast(spell, action, spellMap, eventArgs)
    if spell.name == 'Impact' then
        equip(sets.precast.FC.Impact)
    end
end

-- Set eventArgs.handled to true if we don't want any automatic gear equipping to be done.

function job_midcast(spell, action, spellMap, eventArgs)
    
    eventArgs.handled = true

    if spell.action_type == 'Magic' and state.DeathMode.value then
        -- Death Mode ON

        -- Elemental Spells
        if spell.skill == 'Elemental Magic' then
            if spell.english == "Impact" then
                equip(sets.midcast.Death.Impact)
            elseif spell.english == "Comet" then
                equip(sets.DarkAffinity)
            elseif spell.english == "Burn" then
                equip(sets.midcast.IntEnfeebles)
            else
                equip(sets.midcast['Elemental Magic'].DeathMode)
            end
        end

        -- Dark Spells
        if spell.skill == 'Dark Magic' then
            if spell.english=='Death' then
                equip(sets.midcast.Death)
            else
                equip(sets.midcast.Death.Aspir)
            end
        end

        if (spell.element == world.day_element or spell.element == world.weather_element) then
            equip(sets.Obi)
        end

    end

    if spell.action_type == 'Magic' and state.DeathMode.value == false then
        -- Death Mode OFF
        -- Enhancing Spells
        if spell.skill == 'Enhancing Magic' then
            if spellMap == 'Refresh' then
                equip(sets.midcast.Refresh)
            else
                equip(sets.midcast.EnhancingDuration)
            end
        end

        -- Elemental Spells
        if spell.skill == 'Elemental Magic' then
            if spell.english == "Comet" then
                equip(sets.DarkAffinity)
            elseif state.MagicBurst.value and spell.english ~= 'Death' then
                equip(sets.magic_burst)
                if player.mpp < 35 then
                    equip({body="Spaekona's Coat +3"})
                end
            elseif spell.english == "Impact" then
                equip(sets.midcast.Impact)
            elseif spell.english == "Burn" then
                equip(sets.midcast.IntEnfeebles)
            else
                equip(sets.midcast['Elemental Magic'])
                if player.mpp < 35 then
                    equip({body="Spaekona's Coat +3"})
                end
            end
        end

        -- Dark Spells
        if spell.skill == 'Dark Magic' then
            if spell.english == "Absorb-TP" then
                equip(sets.midcast.Absorb)
            elseif spell.english == "Death" then
                equip(sets.midcast.Death)
            else
                equip(sets.midcast.Aspir)
            end
        end

        if (spell.element == world.day_element or spell.element == world.weather_element) then
            equip(sets.Obi)
        end

    end

    if buffactive['Mana Wall'] then
        equip(sets.precast.JA['Mana Wall'])
    end
end


function job_aftercast(spell, action, spellMap, eventArgs)
    if not spell.interrupted then
        if spell.english == "Sleep II" or spell.english == "Sleepga II" then
            send_command('@timers c "Sleep II ['..spell.target.name..']" 90 down spells/00259.png')
        elseif spell.english == "Sleep" or spell.english == "Sleepga" then -- Sleep & Sleepga Countdown --
            send_command('@timers c "Sleep ['..spell.target.name..']" 60 down spells/00253.png')
        elseif spell.english == "Break" or spell.english == "Breakga" then
            send_command('@timers c "Break ['..spell.target.name..']" 30 down spells/00255.png')
        end
    end
end

-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks for non-casting events.
-------------------------------------------------------------------------------------------------------------------

-- Called when a player gains or loses a buff.
-- buff == buff gained or lost
-- gain == true if the buff was gained, false if it was lost.
function job_buff_change(buff, gain)
    -- Unlock armor when Mana Wall buff is lost.
    if buff== "Mana Wall" then
        if gain then
            --send_command('gs enable all')
            equip(sets.precast.JA['Mana Wall'])
            --send_command('gs disable all')
        else
            --send_command('gs enable all')
            handle_equipping_gear(player.status)
        end
    end

    if buff == "doom" then
        if gain then
            equip(sets.buff.Doom)
            send_command('@input /p Doomed.')
            disable('ring1','ring2','waist')
        else
            enable('ring1','ring2','waist')
            handle_equipping_gear(player.status)
        end
    end

end

-- Handle notifications of general user state change.
function job_state_change(stateField, newValue, oldValue)
    if state.WeaponLock.value == true then
        disable('main','sub')
    else
        enable('main','sub')
    end
end

-- latent DT set auto equip on HP% change
    windower.register_event('hpp change', function(new, old)
        if new<=25 then
            equip(sets.latent_dt)
        end
    end)


-------------------------------------------------------------------------------------------------------------------
-- User code that supplements standard library decisions.
-------------------------------------------------------------------------------------------------------------------

-- Custom spell mapping.
function job_get_spell_map(spell, default_spell_map)
    if spell.action_type == 'Magic' then
        if spell.skill == "Enfeebling Magic" then
            if spell.type == "WhiteMagic" then
                return "MndEnfeebles"
            else
                return "IntEnfeebles"
            end
        end
    end
end

-- Modify the default idle set after it was constructed.
function customize_idle_set(idleSet)
    if state.DeathMode.value then
        idleSet = sets.idle.DeathMode
    end
    if player.mpp < 51 then
        idleSet = set_combine(idleSet, sets.latent_refresh)
    end
    if player.hpp <= 25 then
        idleSet = set_combine(idleSet, sets.latent_dt)
    end
    if state.CP.current == 'on' then
        equip(sets.CP)
        disable('back')
    else
        enable('back')
    end
    if buffactive['Mana Wall'] then
        idleSet = set_combine(idleSet, sets.precast.JA['Mana Wall'])
    end

    return idleSet
end

-- Modify the default melee set after it was constructed.
function customize_melee_set(meleeSet)
    if buffactive['Mana Wall'] then
        meleeSet = set_combine(meleeSet, sets.precast.JA['Mana Wall'])
    end

    return meleeSet
end

function customize_defense_set(defenseSet)
    if buffactive['Mana Wall'] then
        defenseSet = set_combine(defenseSet, sets.precast.JA['Mana Wall'])
    end

    return defenseSet
end


-- Function to display the current relevant user state when doing an update.
-- Return true if display was handled, and you don't want the default info shown.
function display_current_job_state(eventArgs)

    local c_msg = state.CastingMode.value

    local d_msg = 'None'
    if state.DefenseMode.value ~= 'None' then
        d_msg = state.DefenseMode.value .. state[state.DefenseMode.value .. 'DefenseMode'].value
    end

    local i_msg = state.IdleMode.value

    local msg = ''
    if state.MagicBurst.value then
        msg = ' Burst: On |'
    end
    if state.DeathMode.value then
        msg = msg .. ' Death: On |'
    end
    if state.Kiting.value then
        msg = msg .. ' Kiting: On |'
    end

    add_to_chat(060, '| Magic: ' ..string.char(31,001)..c_msg.. string.char(31,002)..  ' |'
        ..string.char(31,004).. ' Defense: ' ..string.char(31,001)..d_msg.. string.char(31,002)..  ' |'
        ..string.char(31,008).. ' Idle: ' ..string.char(31,001)..i_msg.. string.char(31,002)..  ' |'
        ..string.char(31,002)..msg)

    eventArgs.handled = true
end

function refine_various_spells(spell, action, spellMap, eventArgs)
    local aspirs = S{'Aspir','Aspir II','Aspir III'}

    local newSpell = spell.english
    local spell_recasts = windower.ffxi.get_spell_recasts()
    local cancelling = 'All '..spell.english..' are on cooldown. Cancelling.'

    local spell_index

    if spell_recasts[spell.recast_id] > 0 then
        if aspirs:contains(spell.name) then
            spell_index = table.find(degrade_array['Aspirs'],spell.name)
            if spell_index > 1 then
                newSpell = degrade_array['Aspirs'][spell_index - 1]
                send_command('@input /ma '..newSpell..' '..tostring(spell.target.raw))
                eventArgs.cancel = true
            end
        end
    end
end


-------------------------------------------------------------------------------------------------------------------
-- Utility functions specific to this job.
-------------------------------------------------------------------------------------------------------------------

-- Select default macro book on initial load or subjob change.
function select_default_macro_book()
    set_macro_page(8, 3)
end

function set_lockstyle()
    send_command('wait 2; input /lockstyleset ' .. lockstyleset)
end
