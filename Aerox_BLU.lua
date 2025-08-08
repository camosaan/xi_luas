---Thanks to various sources such as LS members and BlueGartr for the help building this GearSwap.

-------------------------------------
---------                   ---------
------                         ------
---         Start of Gear         ---
------                         ------
---------                   ---------
------------------------------------- 



    
    sets.Idle = {}
    --Idle Sets--
    sets.Idle.index = { 'Standard', 'DT' }
    Idle_ind = 1
    sets.Idle.Standard = {
    ammo="Amar Cluster",
    head="Nyame Helm",
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
    feet="Nyame Sollerets",
    neck="Bathy Choker +1",
    waist="Kasiri Belt",
    left_ear="Eabani Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Chirich Ring +1",
   right_ring="Vengeful Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
    }

    sets.Idle.DT = {
    ammo="Amar Cluster",
    head="Nyame Helm",
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
    feet="Nyame Sollerets",
    neck="Bathy Choker +1",
    waist="Kasiri Belt",
    left_ear="Eabani Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Chirich Ring +1",
   right_ring="Vengeful Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
    }

    sets.Idle.Town = set_combine(sets.Idle.Standard, {        
        ring1 = "Matrimony ring",
    })


    --TP Sets--
    sets.TP = {} 
    sets.TP.index = { 'MaxDps', 'Hybrid', 'MevaCapHaste', 'MevaDWLite', 'MaxAcc' }
    TP_ind = 1 --Default set, 1 is DW, 2, Haste, etc

    --DW III, +31 DW needed to cap with only Flutter on--
	    --+11 DW for capping with DW3--   
		
    sets.TP.MaxDps = {
    ammo="Ginsen",
    head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    legs={ name="Samnuha Tights", augments={'STR+10','DEX+10','"Dbl.Atk."+3','"Triple Atk."+3',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+4','Magic Damage +13','Crit.hit rate+4','Accuracy+19 Attack+19','Mag. Acc.+17 "Mag.Atk.Bns."+17',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Windbuffet Belt +1",
    left_ear="Dedition Earring",
    right_ear="Telos Earring",
    left_ring="Chirich Ring +1",
    right_ring="Epona's Ring",
     back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},
    
    }
 
    sets.TP.Hybrid = {
    ammo="Ginsen",
    head="Malignance Chapeau",
    body="Gleti's Cuirass",
    hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    legs="Malignance Tights",
    feet={ name="Herculean Boots", augments={'Attack+14','"Triple Atk."+4','DEX+8','Accuracy+5',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Windbuffet Belt +1",
    left_ear="Odr Earring",
    right_ear="Telos Earring",
    left_ring="Defending Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
    
    }

    sets.TP.MevaCapHaste = {

    ammo="Coiste Bodhar",
    head="Malignance Chapeau",
    body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+4','Magic Damage +13','Crit.hit rate+4','Accuracy+19 Attack+19','Mag. Acc.+17 "Mag.Atk.Bns."+17',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist={ name="Sailfi Belt +1", augments={'Path: A',}},
    left_ear="Dedition Earring",
    right_ear="Telos Earring",
    left_ring="Chirich Ring +1",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},
  
    }

    sets.TP.MevaDWLite = {
    ammo="Ginsen",
    head="Malignance Chapeau",
    body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Reiki Yotai",
    left_ear="Dedition Earring",
    right_ear="Suppanomimi",
    left_ring="Chirich Ring +1",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
       
    }

    sets.TP.MaxAcc = {
    ammo="Ginsen",
    head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Reiki Yotai",
    left_ear="Mache Earring +1",
    right_ear="Telos Earring",
    left_ring="Chirich Ring +1",
    right_ring="Chirich Ring +1",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
    }

    --Tizona AM3--
     --Changes gearsets while AM3 is on
    
  --  sets.TizonaAM3 = {}
   -- sets.TizonaAM3.index = { 'MaxDps', 'Hybrid', 'MevaCapHaste', 'MevaDWLite', 'MaxAcc' }
  --  TizonaAM3_ind = 1 -- In the same rule as the TP Toggle so it toggles it at the same time
    
  --  sets.TizonaAM3.DualWield = set_combine(sets.TP.MaxDPS, {        
        --neck = "Lissome Necklace",
		--ear2 = "Telos earring",
 --   })

  --  sets.TizonaAM3.CappedHaste = set_combine(sets.TP.Hybrid, {        
       -- neck = "Lissome Necklace",
		--ear2 = "Telos earring",
       
  --  })

  --  sets.TizonaAM3.AccuracyLite = set_combine(sets.TP.MevaCapHaste, {        
        --neck = "Lissome Necklace",
		--ear2 = "Telos earring",
     
  --  })

  --  sets.TizonaAM3.AccuracyMid = set_combine(sets.TP.MevaDWLite, {        
        --neck = "Combatant's Torque",
		--ear2 = "Telos earring",
    
   -- })

  --  sets.TizonaAM3.AccuracyFull = set_combine(sets.TP.MaxAcc, {        
        --neck = "Combatant's Torque",
		--ear2 = "Telos earring",
   
  --  })
    
    --DT Sets--
    sets.DT = {}
    sets.DT.index = { 'DT', 'DTHybrid', 'MDTV', 'MEVA', 'MDTHybrid', 'DTAcc' }
    DT_ind = 1 

    sets.DT.DT = {
    ammo="Staunch Tathlum +1",
    head="Malignance chapeau",
    body="Malignance tabard",
    hands = "Malignance gloves",
    legs="Carmine Cuisses +1",
    feet="Ahosi leggings",
    neck="Loricate Torque +1",
    waist="Flume Belt +1",
    left_ear="Suppanomimi",
    right_ear="Mache Earring +1",
    right_ring="Eihwaz Ring",
    left_ring="Defending ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},
    }

    sets.DT.DTHybrid = {
    ammo="Ginsen",
    head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Reiki Yotai",
    left_ear="Dedition Earring",
    right_ear="Telos Earring",
    right_ring="Chirich Ring +1",
    left_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Eva.+20 /Mag. Eva.+20','Mag. Evasion+10','"Dual Wield"+10','Phys. dmg. taken-10%',}},
    }

    --Shell V on. Need 23% when 5/5 with pants, 21% with sheltered (24 with sheltered and trust)--
    sets.DT.MDTV = {
        ammo = "Staunch Tathlum +1",
        head = "Malignance chapeau",
        neck = "Warder's Charm +1",
        ear1 = "Odnowa Earring +1",
        ear2 = "Etiolation Earring",
        body = "Pinga Tunic",
        hands = "Malignance gloves",
        ring1 = "Defending ring",
        ring2 = "Shadow Ring",
     
        waist = "Carrier's Sash",
        legs = "Amalric Slops",
        feet = "Ahosi Leggings"
    }
    
    sets.DT.MEVA = {
        ammo = "Staunch Tathlum +1",
        head = "Amalric Coif",
        neck = "Warder's Charm +1",
        ear1 = "Eabani Earring",
        ear2 = "Hearty Earring",
        body = "Pinga Tunic",
        hands = "Malignance gloves",
        ring1 = "Defending Ring",
        ring2 = "Purity Ring",
  
        waist = "Carrier's Sash",
        legs = "Amalric Slops",
        feet = "Ahosi Leggings"
    }
    --Caps MDT, doesn't care about PDT, focuses on magic--
    sets.DT.MDTHybrid = {
        ammo = "Staunch Tathlum +1",
        head = "Dampening Tam",
        neck = "Warder's Charm +1",
        ear1 = "Eabani Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = "Malignance gloves",
        ring1 = "Defending ring",
        ring2 = "Shadow Ring",
    
        legs = "Samnuha Tights",
        waist = "Reiki Yotai",
 
    }
    
	sets.DT.DTAcc = {
        ammo = "Staunch Tathlum +1",
    
        neck = "Warder's Charm +1",
        ear1 = "Eabani Earring",
        ear2 = "Telos Earring",
        body = "Ayanmo Corazza +2",
        hands = "Malignance gloves",
        ring1 = "Defending ring",
        ring2 = "Shadow Ring",
     
        legs = "Carmine Cuisses +1",
        waist = "Kentarch Belt +1",
        feet = "Assim. Charuqs +3"
    }
	
    --Weaponskill Sets--
    sets.WS = {}

    sets.Requiescat = {}

    sets.Requiescat.index = { 'Attack', 'Accuracy' }
    Requiescat_ind = 1

    sets.Requiescat.Attack = {
    ammo="Hydrocera",
    head="Jhakri Coronal +2",
    body="Jhakri Robe +2",
    hands="Jhakri Cuffs +2",
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck="Fotia Gorget",
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
    right_ear="Ishvara Earring",
    left_ring="Rufescent Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},
     
    }

    sets.Requiescat.Accuracy = {
    ammo="Hydrocera",
    head="Jhakri Coronal +2",
    body="Jhakri Robe +2",
    hands="Jhakri Cuffs +2",
    legs="Luhlaza shalwar +3",
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck="Fotia Gorget",
    waist="Fotia Belt",
    left_ear="Regal Earring",
    right_ear="Ishvara Earring",
    left_ring="Rufescent Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }

    sets.CDC = {}

    sets.CDC.index = { 'AttackUncapped', 'AttackCapped', 'Accuracy' }
    CDC_ind = 1

    sets.CDC.AttackUncapped = {
    ammo="Falcon Eye",
    head={ name="Adhemar Bonnet +1", augments={'STR+12','DEX+12','Attack+20',}},
    body="Gleti's Cuirass",
    hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    legs={ name="Herculean Trousers", augments={'Accuracy+29','Crit.hit rate+5','DEX+3','Attack+14',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+4','Magic Damage +13','Crit.hit rate+4','Accuracy+19 Attack+19','Mag. Acc.+17 "Mag.Atk.Bns."+17',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Fotia Belt",
    left_ear="Odr Earring",
    right_ear="Mache Earring +1",
    left_ring="Begrudging Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},
    }

    sets.CDC.AttackCapped = set_combine(sets.CDC.AttackUncapped, {        
        feet = "Thereoid Greaves",
    })
    
    sets.CDC.Accuracy = {
    ammo="Falcon Eye",
    head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    body="Abnoba Kaftan",
    hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
    legs={ name="Herculean Trousers", augments={'Accuracy+29','Crit.hit rate+5','DEX+3','Attack+14',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+4','Magic Damage +13','Crit.hit rate+4','Accuracy+19 Attack+19','Mag. Acc.+17 "Mag.Atk.Bns."+17',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Fotia Belt",
    left_ear="Mache Earring +1",
    right_ear="Mache Earring +1",
    left_ring="Begrudging Ring",
    right_ring="Epona's Ring",
     back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Dbl.Atk."+10','Damage taken-5%',}},
    }

    sets.Expiacion = {}

    sets.Expiacion.index = { 'Attack', 'Accuracy' }
    Expiacion_ind = 1

    sets.Expiacion.Attack = {
    ammo="Amar Cluster",
    head="Nyame helm",
    body="Assim. Jubbah +3",
    hands="Jhakri Cuffs +2",
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
    right_ear="Ishvara Earring",
    left_ring="Apate Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
    }

    sets.Expiacion.Accuracy = {
    ammo="Amar Cluster",
    head="Jhakri Coronal +2",
    body="Assim. Jubbah +3",
    hands="Jhakri Cuffs +2",
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
    right_ear="Ishvara Earring",
    left_ring="Rufescent Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
    }

    sets.SavageBlade = {}

    sets.SavageBlade.index = { 'Attack', 'Accuracy' }
    SavageBlade_ind = 1
    sets.SavageBlade.Attack = {    ammo="Amar Cluster",
    ammo="Amar Cluster",
    head="Gleti's Mask",
    body="Assim. Jubbah +3",
    hands="Jhakri Cuffs +2",
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
    right_ear="Ishvara Earring",
    left_ring="Rufescent Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
    }

    sets.SavageBlade.Accuracy = set_combine(sets.SavageBlade.Attack, {
    })

    sets.SanguineBlade = {
    ammo="Hydrocera",
    head="Pixie Hairpin +1",
    body="Jhakri Robe +2",
    hands="Jhakri Cuffs +2",
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck="Sanctity Necklace",
    waist="Fotia Belt",
    left_ear="Regal Earring",
    right_ear="Friomisi Earring",
    left_ring="Rufescent Ring",
    right_ring="Archon Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }

    sets.CircleBlade = set_combine(sets.Expiacion.Attack[sets.Expiacion.index[Expiacion_ind]], {
    })

    ---------
    --Clubs-- These indexs probably will never need to be toggled,
    --------- but they exist anyway
    sets.Judgement = {}

    sets.Judgement.index = { 'Attack', 'Accuracy' }
    Judgement_ind = 1
    sets.Judgement.Attack = set_combine(sets.Expiacion.Attack, {})

    sets.Judgement.Accuracy = set_combine(sets.Expiacion.Accuracy, {})
    
    sets.BlackHalo = {}

    sets.BlackHalo.index = { 'Attack', 'Accuracy' }
    BlackHalo_ind = 1
    sets.BlackHalo.Attack = {
    ammo="Amar Cluster",
    head={ name="Nyame Helm", augments={'Path: B',}},
    body="Assim. Jubbah +3",
    hands="Jhakri Cuffs +2",
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Nyame Sollerets", augments={'Path: B',}},
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Fotia Belt",
    left_ear={ name="Moonshade Earring", augments={'"Mag.Atk.Bns."+4','TP Bonus +250',}},
    right_ear="Ishvara Earring",
    left_ring="Rufescent Ring",
    right_ring="Epaminondas's Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
    
    }
    
    sets.BlackHalo.Accuracy = set_combine(sets.BlackHalo.Attack, {})
    
    sets.Realmrazer = {}

    sets.Realmrazer.index = { 'Attack', 'Accuracy' }
    Realmrazer_ind = 1
    sets.Realmrazer.Attack = {
    ammo="Hydrocera",
    head="Jhakri Coronal +2",
    body="Jhakri Robe +2",
    hands="Jhakri Cuffs +2",
    legs="Luhlaza shalwar +3",
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck="Fotia Gorget",
    waist="Fotia Belt",
    left_ear="Regal Earring",
    right_ear="Ishvara Earring",
    left_ring="Rufescent Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }

    sets.Realmrazer.Accuracy = set_combine(sets.Realmrazer.Attack, {})

    sets.FlashNova = {}

    sets.FlashNova.index = { 'Attack', 'Accuracy' }
    FlashNova_ind = 1
    sets.FlashNova.Attack = {
    ammo="Hydrocera",
    head="Jhakri Coronal +2",
    body="Jhakri Robe +2",
    hands="Jhakri Cuffs +2",
    legs="Luhlaza shalwar +3",
    feet={ name="Herculean Boots", augments={'"Dbl.Atk."+2','MND+5','Weapon skill damage +6%','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
    neck="Fotia Gorget",
    waist="Fotia Belt",
    left_ear="Regal Earring",
    right_ear="Ishvara Earring",
    left_ring="Rufescent Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }
    
    sets.FlashNova.Accuracy = set_combine(sets.FlashNova.Attack, {})

    -------------------
    --Blue Magic Sets--
    -------------------
    sets.BlueMagic = {}

    sets.BlueMagic.STR = {
    ammo="Amar Cluster",
    head={ name="Luh. Keffiyeh +3", augments={'Enhances "Convergence" effect',}},
    body="Assim. Jubbah +3",
    hands="Malignance Gloves",
    legs="Hashishin Tayt +1",
    feet="Jhakri Pigaches +2",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Prosilio Belt",
    left_ear="Regal Earring",
    right_ear="Telos Earring",
    left_ring="Eihwaz Ring",
    right_ring="Ilabrat Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+5','Weapon skill damage +10%',}},
    }

    sets.BlueMagic.STRDEX = set_combine(sets.BlueMagic.STR, {})

    sets.BlueMagic.STRVIT = set_combine(sets.BlueMagic.STR, {})

    sets.BlueMagic.STRMND = set_combine(sets.BlueMagic.STR, {})

    sets.BlueMagic.AGI = set_combine(sets.BlueMagic.STR, {})
    --------------------------------------------------
    sets.BlueMagic.INT = {}
    sets.BlueMagic.INT.index = { "MAB", "DT", "MACC" }
    MAB_ind = 1

    sets.BlueMagic.INT.MAB = {
    ammo="Pemphredo Tathlum",
    head={ name="Herculean Helm", augments={'"Mag.Atk.Bns."+30','"Store TP"+3','Mag. Acc.+14 "Mag.Atk.Bns."+14',}},
    body="Jhakri Robe +2",
    hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Amalric Nails +1", augments={'Mag. Acc.+20','"Mag.Atk.Bns."+20','"Conserve MP"+7',}},
    neck="Sanctity Necklace",
    waist="Eschan Stone",
    left_ear="Regal Earring",
    right_ear="Friomisi Earring",
    left_ring="Jhakri Ring",
    right_ring="Archon Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }
	
	    sets.BlueMagic.INT.MAB.DT = {
    ammo="Hydrocera",
    head={ name="Amalric Coif", augments={'MP+60','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    body="Malignance Tabard",
    hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    legs={ name="Herculean Trousers", augments={'Pet: Haste+1','"Mag.Atk.Bns."+28','Accuracy+19 Attack+19','Mag. Acc.+19 "Mag.Atk.Bns."+19',}},
    feet={ name="Amalric Nails +1", augments={'Mag. Acc.+20','"Mag.Atk.Bns."+20','"Conserve MP"+7',}},
    neck="Sanctity Necklace",
    waist="Eschan Stone",
    left_ear="Regal Earring",
    right_ear="Friomisi Earring",
    left_ring="Strendu Ring",
    right_ring="Archon Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }
    
    sets.BlueMagic.INT.MACC = {
    ammo="Hydrocera",
    head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Luhlaza shalwar +3",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Porous Rope",
    left_ear="Digni. Earring",
    right_ear="Hermetic Earring",
    left_ring="Stikini Ring",
    right_ring="Weather. Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }
    -----------------------------------------

    --CP cap 50%, CP Received cap 30%--
    sets.BlueMagic.Cures = {
    ammo="Staunch Tathlum +1",
    head={ name="Amalric Coif", augments={'MP+60','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    body="Nyame Mail",
    hands={ name="Leyline Gloves", augments={'Accuracy+14','Mag. Acc.+13','"Mag.Atk.Bns."+13','"Fast Cast"+2',}},
    legs="Gyve Trousers",
    feet={ name="Medium's Sabots", augments={'MP+50','MND+8','"Conserve MP"+6','"Cure" potency +3%',}},
    neck="Phalaina Locket",
    waist="Witful Belt",
    left_ear="Mendi. Earring",
    right_ear="Halasz Earring",
    left_ring="Weather. Ring",
    right_ring="Lebeche Ring",
    back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','"Fast Cast"+10','Spell interruption rate down-10%',}},
    }
    
    sets.BlueMagic.SelfCures = {
    ammo="Hydrocera",
    head={ name="Amalric Coif", augments={'MP+60','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    body="Pinga tunic",
    hands={ name="Leyline Gloves", augments={'Accuracy+14','Mag. Acc.+13','"Mag.Atk.Bns."+13','"Fast Cast"+2',}},
    legs="Gyve Trousers",
    feet={ name="Medium's Sabots", augments={'MP+50','MND+8','"Conserve MP"+6','"Cure" potency +3%',}},
    neck="Phalaina Locket",
    waist="Witful Belt",
    left_ear="Mendi. Earring",
    right_ear="Halasz Earring",
    left_ring="Stikini Ring",
    right_ring="Lebeche Ring",
    back="Solemnity Cape",
    }
	
	  sets.BlueMagic.WhiteWind = {
    ammo="Hydrocera",
    head={ name="Amalric Coif", augments={'MP+60','Mag. Acc.+15','"Mag.Atk.Bns."+15',}},
    body="Luhlaza jubbah +3",
    hands={ name="Leyline Gloves", augments={'Accuracy+14','Mag. Acc.+13','"Mag.Atk.Bns."+13','"Fast Cast"+2',}},
    legs="Gyve Trousers",
    feet={ name="Medium's Sabots", augments={'MP+50','MND+8','"Conserve MP"+6','"Cure" potency +3%',}},
    neck="Phalaina Locket",
    waist="Witful Belt",
    left_ear="Mendi. Earring",
    right_ear="Halasz Earring",
    left_ring="Stikini Ring",
    right_ring="Lebeche Ring",
    back="Solemnity Cape",
    }

    --Conserve MP Gear--
    sets.BlueMagic.Buffs = {
    ammo="Staunch Tathlum +1",
    head={ name="Carmine Mask", augments={'Accuracy+15','Mag. Acc.+10','"Fast Cast"+3',}},
    body="Amalric doublet",
    hands={ name="Leyline Gloves", augments={'Accuracy+14','Mag. Acc.+13','"Mag.Atk.Bns."+13','"Fast Cast"+2',}},
    legs={ name="Carmine Cuisses +1", augments={'Accuracy+20','Attack+12','"Dual Wield"+6',}},
    feet={ name="Amalric Nails +1", augments={'Mag. Acc.+20','"Mag.Atk.Bns."+20','"Conserve MP"+7',}},
    neck="Loricate Torque +1",
    waist="Siegel Sash",
    left_ear="Loquac. Earring",
    right_ear="Halasz Earring",
    right_ring="Weather. Ring",
    left_ring="Evanescence Ring",
    back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','"Fast Cast"+4','Spell interruption rate down-10%',}},
    }

    sets.BlueMagic.Battery = set_combine(sets.BlueMagic.Buffs, {
        head = "Amalric Coif",
        waist = "Gishdubar Sash"
    })

    --Telchine Regen+ potency augments--
    sets.BlueMagic.Regeneration = set_combine(sets.BlueMagic.Buffs, {
        Body = "Telchine Chasuble",
		Feet = "Taeon Boots"
    })

    sets.BlueMagic.Stun = {
    ammo="Hydrocera",
    head={ name="Luh. Keffiyeh +3", augments={'Enhances "Convergence" effect',}},
    body="Assim. Jubbah +3",
    hands="Malignance Gloves",
    legs="Hashishin Tayt +1",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Porous Rope",
    left_ear="Digni. Earring",
    right_ear="Hermetic Earring",
    left_ring="Stikini Ring",
    right_ring="Weather. Ring",
    back={ name="Cornflower Cape", augments={'MP+26','DEX+1','Accuracy+2','Blue Magic skill +10',}},
    }

    sets.BlueMagic.HeavyStrike = set_combine(sets.BlueMagic.STR, {})

	--Just for landing things like sleep--
    sets.BlueMagic.MagicAccuracy = {
    ammo="Pemphredo tathlum",
    head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Porous Rope",
    left_ear="Digni. Earring",
    right_ear="Hermetic Earring",
    left_ring="Stikini Ring",
    right_ring="Weather. Ring",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','INT+10','"Mag.Atk.Bns."+10','"Regen"+5',}},
    }

    --Occultation is every 50 skill, magic barrier equals skill, rest dont matter
    ---For example diamondhide caps at 500
    sets.BlueMagic.Skill = {
    ammo="Mavi Tathlum",
    head={ name="Luh. Keffiyeh +3", augments={'Enhances "Convergence" effect',}},
    body="Assim. Jubbah +3",
    hands={ name="Leyline Gloves", augments={'Accuracy+14','Mag. Acc.+13','"Mag.Atk.Bns."+13','"Fast Cast"+2',}},
    legs="Hashishin Tayt +1",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +1", augments={'Path: A',}},
    waist="Eschan Stone",
    left_ear="Regal Earring",
    right_ear="Hermetic Earring",
    left_ring="Stikini Ring",
    right_ring="Kishar Ring",
    back={ name="Cornflower Cape", augments={'MP+26','DEX+1','Accuracy+2','Blue Magic skill +10',}},
    }

    sets.BlueMagic.Enmity = {
    ammo="Iron Gobbet",
    head={ name="Carmine Mask", augments={'Accuracy+15','Mag. Acc.+10','"Fast Cast"+3',}},
    body="Emet Harness +1",
    hands="Nyame Gauntlets",
    legs="Nyame Flanchard",
    feet="Ahosi Leggings",
    neck="Warder's Charm +1",
    waist="Kasiri Belt",
    left_ear="Cryptic Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Eihwaz Ring",
    right_ring="Provocare Ring",
    back={ name="Cornflower Cape", augments={'MP+26','DEX+1','Accuracy+2','Blue Magic skill +10',}},
    }


    --Enhancing Sets--
    
    sets.Enhancing = set_combine(sets.BlueMagic.Buffs, {
        head = "Telchine Cap",
        neck = "Incanter's Torque",
        ear1 = "Andoaa Earring",
        body = "Telchine Chasuble",
        back = "Perimede Cape",
        legs = "Carmine Cuisses +1"
    })
    
    sets.Enhancing.Phalanx = set_combine(sets.BlueMagic.Buffs, {
    ammo="Staunch Tathlum +1",
    head={ name="Carmine Mask", augments={'Accuracy+15','Mag. Acc.+10','"Fast Cast"+3',}},
    body={ name="Herculean Vest", augments={'Blood Pact Dmg.+1','Mag. Acc.+13 "Mag.Atk.Bns."+13','Phalanx +5','Accuracy+16 Attack+16',}},
    hands={ name="Herculean Gloves", augments={'"Store TP"+1','Magic dmg. taken -1%','Phalanx +2','Accuracy+3 Attack+3',}},
    legs="Malignance Tights",
    feet={ name="Herculean Boots", augments={'Accuracy+18','"Dual Wield"+1','Phalanx +2','Accuracy+8 Attack+8',}},
    neck="Loricate Torque +1",
    waist="Siegel Sash",
    left_ear="Loquac. Earring",
    right_ear="Halasz Earring",
    right_ring="Weather. Ring",
    left_ring="Evanescence Ring",
    back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','"Fast Cast"+4','Spell interruption rate down-10%',}},
    })
    
    sets.Enhancing.Aquaveil = set_combine(sets.BlueMagic.Buffs, {
        head = "Amalric Coif",
    })
    
    sets.Enhancing.ProShell = set_combine(sets.BlueMagic.Buffs, {
        ring2 = "Sheltered Ring"
    })

    ----------------
    --Utility Sets--
    ----------------
    --These sets are either called in rules (like TH or Herp-a-Derp DT) or locked in manually
    --Manual locking macro
    --/console gs equip sets.  <name>
    --/console gs c lockgearindex
    --Hit it again to take it off
    sets.Utility = {}
    
    sets.Utility.TH = {
        waist = "Chaac Belt",
		head={ name="Herculean Helm", augments={'AGI+6','Accuracy+9','"Treasure Hunter"+2','Accuracy+1 Attack+1','Mag. Acc.+20 "Mag.Atk.Bns."+20',}},
		---legs = HerculeanLegs.TH,
        ---feet = HerculeanFeet.TH
    }
	--Comes on when slept, terrored, stunned, and petrified--
    --Capped DT and -43% MDT, assumes shell etc may be gone after being unable to act--
    sets.Utility.DerpDT = {
    ammo="Staunch Tathlum +1",
    head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck="Bathy Choker +1",
    waist="Flume Belt +1",
    left_ear="Sanare Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Defending ring",
    right_ring="Eihwaz Ring",
    back="Moonbeam Cape",
    }
    
    sets.Utility.Doom = {
        ring1 = "Purity Ring",
        ring2 = "Saida Ring",
        waist = "Gishdubar Sash"
    }

    --Shell II only, need 36%--
    sets.Utility.MDTII = {
    ammo="Staunch Tathlum +1",
    head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck="Bathy Choker +1",
    waist="Flume Belt +1",
    left_ear="Sanare Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Defending ring",
    right_ring="Eihwaz Ring",
    back="Moonbeam Cape",
    }

    --No Shell--
    sets.Utility.MDTNO = {
    ammo="Staunch Tathlum +1",
    head="Malignance Chapeau",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck="Bathy Choker +1",
    waist="Flume Belt +1",
    left_ear="Sanare Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Defending ring",
    right_ring="Eihwaz Ring",
    back="Moonbeam Cape",
    
    }

    --Set I made for something niche--
    sets.Utility.RSleep = set_combine(sets.DT.MEVA, {
        neck = "Invidia Torque",
        waist = "Acipayam Belt",
    })

    --Job Ability Sets--

    sets.JA = {}

    sets.JA.ChainAffinity = { feet = "Assim. Charuqs +3" }

    sets.JA.BurstAffinity = { feet = "Hashishin Basmak +1" }

    sets.JA.Efflux = { legs = "Hashishin Tayt +1",  }

    sets.JA.AzureLore = { hands = "Luhlaza bazubands" }

    sets.JA.Diffusion = set_combine(sets.BlueMagic.Buffs, { feet = "Luhlaza Charuqs +1" })

    sets.JA.Provoke = set_combine(sets.BlueMagic.Enmity, {})

    sets.JA.Warcry = set_combine(sets.BlueMagic.Enmity, {})


    --Precast Sets--
    sets.precast = {}

    sets.precast.FastCast = {}

    sets.precast.FastCast.Standard = {
    ammo="Staunch Tathlum +1",
    head={ name="Carmine Mask", augments={'Accuracy+15','Mag. Acc.+10','"Fast Cast"+3',}},
    body="Luhlaza jubbah +3",
    hands={ name="Leyline Gloves", augments={'Accuracy+14','Mag. Acc.+13','"Mag.Atk.Bns."+13','"Fast Cast"+2',}},
    legs="Aya. Cosciales +2",
    feet={ name="Carmine Greaves +1", augments={'HP+80','MP+80','Phys. dmg. taken -4',}},
    neck="Loricate Torque +1",
    waist="Witful Belt",
    left_ear="Loquac. Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Weather. Ring",
    right_ring="Lebeche Ring",
    back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','"Fast Cast"+4','Spell interruption rate down-10%',}},
    }

    --Empy body stacks with FC, 80% cap, empy hands must be on at time of casting (mid) for effect--
    sets.precast.FastCast.Blue = set_combine(sets.precast.FastCast.Standard, {
        --body = "Hashishin Mintan"
    })

---End of Gear---------------------------------------------------------------------------------------------------------------------------------------------------------

-------------------------------------
---------                   ---------
------                         ------
---         Start of Maps         ---
------                         ------
---------                   ---------
------------------------------------- 

-------------------------
--   BLU Spells List   --
-------------------------

--Place spells into either Physical or Magical, and then further seperate them into type--
--Anything In Physical or Magical is only for making a rule, it won't swap simply for being in that category--
function maps()
    --All physical spells go here then they are filtered specifically. Add accordingly.
    PhysicalSpells = S {
        'Asuran Claws', 'Bilgestorm', 'Bludgeon', 'Body Slam', 'Feather Storm', 'Mandibular Bite', 'Queasyshroom',
        'Power Attack', 'Ram Charge', 'Saurian Slide', 'Screwdriver', 'Sickle Slash', 'Smite of Rage',
        'Spinal Cleave', 'Spiral Spin', 'Sweeping Gouge', 'Terror Touch', 'Battle Dance', 'Bloodrake',
        'Death Scissors', 'Dimensional Death', 'Empty Thrash', 'Quadrastrike', 'Uppercut', 'Tourbillion',
        'Thrashing Assault', 'Vertical Cleave', 'Whirl of Rage', 'Amorphic Spikes', 'Barbed Crescent',
        'Claw Cyclone', 'Disseverment', 'Foot Kick', 'Frenetic Rip', 'Goblin Rush', 'Hysteric Barrage',
        'Paralyzing Triad', 'Seedspray', 'Sinker Drill', 'Vanity Dive', 'Cannonball', 'Delta Thrust',
        'Glutinous Dart', 'Grand Slam', 'Quad. Continuum', 'Sprout Smack', 'Benthic Typhoon', 'Helldive',
        'Hydro Shot', 'Jet Stream', 'Pinecone Bomb', 'Wild Oats', 'Heavy Strike'
    }

    PhysicalBlueMagic_STR = S {
        'Asuran Claws', 'Bilgestorm', 'Battle Dance', 'Bludgeon', 'Bloodrake', 'Death Scissors', 
        'Dimensional Death', 'Empty Thrash', 'Quadrastrike', 'Uppercut', 'Tourbillion', 'Sinker Drill', 
        'Thrashing Assault', 'Vertical Cleave', 'Whirl of Rage', 'Saurian Slide', 'Sinal Cleave', 
        'Paralyzing Triad'
    }

    PhysicalBlueMagic_DEX = S {
        'Amorphic Spikes', 'Barbed Crescent', 'Claw Cyclone', 'Disseverment', 'Foot Kick',
        'Frenetic Rip', 'Goblin Rush', 'Hysteric Barrage', 'Seedspray',
        'Vanity Dive'
    }

    PhysicalBlueMagic_VIT = S {
        'Cannonball', 'Delta Thrust', 'Glutinous Dart', 'Grand Slam', 'Quad. Continuum',
        'Sprout Smack'
    }

    PhysicalBlueMagic_AGI = S {
        'Benthic Typhoon', 'Helldive', 'Hydro Shot', 'Jet Stream', 'Pinecone Bomb', 'Wild Oats',
        'Spiral Spin'
    }
    --Heavy Strike has -100 acc penalty--
    BlueMagic_PhysicalAcc = S {
        'Heavy Strike'
    }
    --All nuking spells go here then they are filtered specifically. Add accordingly.
    MagicalSpells = S {
        'Acrid Stream', 'Anvil Lightning', 'Crashing Thunder', 'Charged Whisker', 'Droning Whirlwind',
        'Firespit', 'Foul Waters', 'Gates of Hades', 'Leafstorm', 'Molting Plumage', 'Magic Barrier', 'Nectarous Deluge',
        'Polar Roar', 'Regurgitation', 'Rending Deluge', 'Scouring Spate', 'Searing Tempest', 'Silent Storm',
        'Spectral Floe', 'Subduction', 'Sudden Lunge', 'Tem. Upheaval', 'Thermal Pulse', 'Thunderbolt', 'Uproot',
        'Water Bomb', 'Atra. Libations', 'Blood Saber', 'Dark Orb', 'Death Ray', 'Eyes On Me', 'Blazing Bound',
        'Evryone. Grudge', 'Palling Salvo', 'Tenebral Crush', 'Blinding Fulgor', 'Diffusion Ray', 'Ice Break',
        'Magic Hammer', 'Rail Cannon', 'Retinal Glare', 'Embalming Earth', 'Entomb', 'Sandspin', 'Vapor Spray', 'Cruel Joke',
    }
    --Any nuking spell that doesnt have certain armor to enhance it like the pixie hairpin +1 for dark nukes--
    BlueMagic_INT = S {
        'Acrid Stream', 'Anvil Lightning', 'Crashing Thunder', 'Charged Whisker', 'Droning Whirlwind', 'Firespit',
        'Foul Waters', 'Gates of Hades', 'Leafstorm', 'Molting Plumage', 'Nectarous Deluge', 'Polar Roar',
        'Regurgitation', 'Rending Deluge', 'Scouring Spate', 'Searing Tempest', 'Silent Storm', 'Spectral Floe',
        'Subduction', 'Tem. Upheaval', 'Thermal Pulse', 'Thunderbolt', 'Uproot', 'Water Bomb'
    }

    BlueMagic_Dark = S {
        'Blood Saber', 'Dark Orb', 'Death Ray', 'Eyes On Me',
        'Evryone. Grudge', 'Palling Salvo', 'Tenebral Crush'
    }

    BlueMagic_Light = S {
        'Blinding Fulgor', 'Diffusion Ray', 'Magic Hammer', 'Rail Cannon', 'Retinal Glare'
    }

    --- here if you need it for earth spells but down below, nuking these spells goes to the same int nuke set at others. I don't carry the neck
    BlueMagic_Earth = S {
        'Embalming Earth', 'Entomb', 'Sandspin'
    }

    BlueMagic_Accuracy = S {
        '1000 Needles', 'Absolute Terror', 'Auroral Drape', 'Awful Eye', 'Blastbomb', 'Blank Gaze', 'Blistering Roar', 'Blitzstrahl',
        'Blood Drain', 'Blood Saber', 'Chaotic Eye', 'Cimicine Discharge', 'Cold Wave', 'Digest', 'Corrosive Ooze',
        'Demoralizing Roar', 'Dream Flower', 'Enervation', 'Feather Tickle', 'Filamented Hold', 'Frightful Roar',
        'Geist Wall', 'Hecatomb Wave', 'Infrasonics', 'Light of Penance', 'Lowing', 'Mind Blast', 'Mortal Ray',
        'MP Drainkiss', 'Osmosis', 'Reaving Wind', 'Sheep Song', 'Soporific', 'Sound Blast', 'Stinking Gas',
        'Venom Shell', 'Voracious Trunk', 'Yawn',  'Cruel Joke'
    }

    BlueMagic_Breath = S {
        'Bad Breath', 'Flying Hip Press', 'Final Sting', 'Frost Breath', 'Heat Breath', 'Magnetite Cloud',
        'Poison Breath', 'Radiant Breath', 'Self Destruct', 'Thunder Breath', 'Vapor Spray', 'Wind Breath'
    }

    BlueMagic_Buffs = S {
        'Barrier Tusk', 'Cocoon', 'Erratic Flutter', 'Harden Shell', 'Orcish Counterstance',
        'Plasma Charge', 'Pyric Bulwark', 'Memento Mori', 'Nat. Meditation', 'Reactor Cool', 'Saline Coat', 
        'Feather Barrier','Refueling','Warm-Up', 'Zephyr Mantle', 'Reactor Cool', 'Plasma Charge', 'Amplification'
    }

    BlueMagic_Skill = S {
        'Diamondhide', 'Metallic Body', 'Magic Barrier', 'Occultation', 'Atra. Libations'
    }

    BlueMagic_Healing = S {
        'Healing Breeze', 'Magic Fruit', 'Plenilune Embrace', 'Pollen', 'Restoral', 'Wild Carrot'
    }
--- Acc + Macc "Stun" set ---
    BlueMagic_Stun = S {
        'Frypan', 'Head Butt', 'Sudden Lunge', 'Tail slap', 'Sub-zero Smash', 'Sweeping Gouge'
    }
    BlueMagic_Enmity = S {
        'Actinic Burst', 'Exuviation', 'Fantod', 'Jettatura', 'Temporal Shift'
    }
    BlueMagic_Diffusion = S {
         'Harden Shell', 'Mighty Guard', 'Carcharian Verve', 'Magic Barrier'
    }
end

------------------------
--   Town Gear List   --
------------------------ 

Town = S {
    "Ru'Lude Gardens", "Upper Jeuno", "Lower Jeuno", "Port Jeuno",
    "Port Windurst", "Windurst Waters", "Windurst Woods", "Windurst Walls", "Heavens Tower",
    "Port San d'Oria", "Northern San d'Oria", "Southern San d'Oria", "Chateau d'Oraguille",
    "Port Bastok", "Bastok Markets", "Bastok Mines", "Metalworks",
    "Aht Urhgan Whitegate", "Nashmau",
    "Selbina", "Mhaura", "Norg", "Kazham", "Tavanazian Safehold",
    "Eastern Adoulin", "Western Adoulin", "Celennia Memorial Library"
}

---End of Maps----------------------------------------------------------------------------------------------------------------------------------------------------------

--------------------------------------
---------                    ---------
------                          ------
---         Start of Rules         ---
------                          ------
---------                    ---------
-------------------------------------- 


----------------------------------------------
--   Macro and Style Change on Job Change   --
----------------------------------------------
function set_macros(sheet,book)
    if book then 
        send_command('@input /macro book '..tostring(book)..';wait .1;input /macro set '..tostring(sheet))
        return
    end
    send_command('@input /macro set '..tostring(sheet))
end

function set_style(sheet)
    send_command('@input ;wait 5.0;input /lockstyleset '..sheet)
    add_to_chat (55, 'You are on '..('BLU '):color(5)..''..('btw. '):color(55)..''..('Macros set!'):color(121))
--    add_to_chat (60, 'https://www.bg-wiki.com/bg/Out_of_the_BLU')
end

set_macros(1,11)
---Name the Lockstyle below after the default set number-- 
set_style(61) 
-------------------------------
--         Variables         --
-------------------------------
SetLocked = false --Used to Check if set is locked before changing equipment
LockedEquipSet = {} --Placeholder to store desired lock set
LockGearSet = {}
equipSet = {} --Currently Equiped Gearset
LockGearIndex = false
TargetDistance = 0
TH = false
DT = false

--TH rule description--
--TH in this GS works as follows. alt T or macro the command in to turn it on and off
--It will not equip in your idle set, or while casting buffs, enhancing, cures, skill based BLU spells, diffusion based spells, or blue cures
--It will equip when engaging, and after an action is performed by you it comes off until you re-engage or toggle it on and off.
---You can change this, but I found it silly to full time it.
--If you are idle, and cast either physical blue spells or offensive magical blue spells it will equip on top of your sets.
---Diaga and stuff don't apply. Feel free to add it.
--When you return to being strictly idle, it doesn't equip either, becuase that would be pointless.

--So basically, TH gear (add yours in where applicable) comes on when engaging unti a new action is performed, and while idle using physical or offensive magical nukes.

------------------------------------
--         Windower Hooks         --
------------------------------------

function buff_change(n, gain, buff_table)
    local name
    name = string.lower(n)
    if S{"terror","petrification","sleep","stun"}:contains(name) then
        if gain then
            ChangeGear(sets.Utility.DerpDT)
        elseif not has_any_buff_of({"terror","petrification","sleep","stun"}) then
            if player.status == 'Engaged' then
                if LockGearIndex then
                    ChangeGear(LockGearSet)
                elseif not LockGearIndex then
                    if DT == true then
                        ChangeGear(sets.DT[sets.DT.index[DT_ind]])
                   -- elseif TizonaAM3 == true then
                    --    ChangeGear(sets.TizonaAM3[sets.TizonaAM3.index[TizonaAM3_ind]])
                    else
                        ChangeGear(sets.TP[sets.TP.index[TP_ind]])
                    end
                end
            elseif player.status == 'Idle' then
                if LockGearIndex then
                    ChangeGear(LockGearSet)
                elseif not LockGearIndex then
                    ChangeGear(sets.Idle[sets.Idle.index[Idle_ind]])
                end
            end
        end
    elseif name == "doom" then
        if gain then
            ChangeGear(sets.Utility.Doom)
            send_command('@input /p Doomed {~o~:} !')
            disable('ring1','ring2','waist')
        else
            if player.status == 'Engaged' then
                if LockGearIndex then
                    send_command('@input /p Doom is off {^_^}')
                    enable('ring1','ring2','waist')
                    ChangeGear(LockGearSet)
                else
                    send_command('@input /p Doom is off {^_^}')
                    enable('ring1','ring2','waist')
                    if DT == true then
                        ChangeGear(sets.DT[sets.DT.index[DT_ind]])
                    --elseif TizonaAM3 == true then
                    --    ChangeGear(sets.TizonaAM3[sets.TizonaAM3.index[TizonaAM3_ind]])
                    else
                        ChangeGear(sets.TP[sets.TP.index[TP_ind]])
                    end
                end
            elseif player.status == 'Idle' then
                if LockGearIndex then
                    send_command('@input /p Doom is off {^_^}')
                    enable('ring1','ring2','waist')
                    ChangeGear(LockGearSet)
                else
                    send_command('@input /p Doom is off {^_^}')
                    enable('ring1','ring2','waist')
                    ChangeGear(sets.Idle[sets.Idle.index[Idle_ind]])
                end
            end
        end
    elseif name == "charm" then
        if gain then
            send_command('@input /p Charmed {<3_<3:} !')
        else
            send_command('@input /p Charm is off {~_^}')
        end
    elseif name == "weakness" then
        if gain then
            enable('ring1','ring2','waist')
        end
    end
    
   -- if name == "aftermath: lv.3" and player.equipment.main == 'Tizona' then -- Mythic AM3
   --     if gain then
    --        TizonaAM3 = true
      --      send_command('timers create "Mythic AM3" 180 down')
        --     if LockGearIndex then
          --      ChangeGear(LockGearSet)
            --elseif DT == true then
              --  ChangeGear(sets.DT[sets.DT.index[DT_ind]])
     --       else
       --         ChangeGear(sets.TizonaAM3[sets.TizonaAM3.index[TizonaAM3_ind]])
         --   end 
    --    else
      --      TizonaAM3 = false
        --    send_command('timers delete "Mythic AM3";gs c -cd AM3 Lost!!!')
     --   end
  --  end
end

function has_any_buff_of(buff_set)--returns true if you have any of the buffs given
    for i,v in pairs(buff_set) do
        if buffactive[v] ~= nil then return true end
    end
end
---------------------------
--         Binds         --
---------------------------
function user_setup()

send_command('bind f9 gs c toggle TP set') --This means if you hit f9 it toggles the sets
send_command('bind f10 gs c toggle CDC set')
send_command('bind f11 gs c toggle Other Sword sets')
send_command('bind f12 gs c toggle Idle set')
send_command('bind ^f8 input /ws "Sanguine Blade" <t>')
send_command('bind ^f9 input /ws "Chant du Cygne" <t>') -- ^ means cntrl, so hit cntrl + f9
send_command('bind ^f10 input /ws "Expiacion" <t>')
send_command('bind ^f11 input /ws "Requiescat" <t>')
send_command('bind ^f12 input /ws "Savage Blade" <t>')
send_command('bind !f7 gs c toggle DT set') -- ! means alt. this exists only for toggling outside of this mode being active, otherwise f9
send_command('bind !f8 gs c toggle DT') -- ! means alt.  DT on or off
send_command('bind !f9 gs c toggle backwards')
send_command('bind !f10 gs c toggle Club sets') -- Toggles macc and mab nuke sets
send_command('bind !f11 gs c changemaccmab')
send_command('bind !f12 gs c lockgearindex')

send_command('bind !e input /item "Echo Drops" <me>')
send_command('bind !o input /item "Remedy" <me>')
send_command('bind !h input /item "Holy Water" <me>')
send_command('bind !w input /equip ring2 "Warp Ring"; /echo Warping; wait 11; input /item "Warp Ring" <me>;')
send_command('bind !q input /equip ring2 "Dim. Ring (Holla)"; /echo Reisenjima; wait 11; input /item "Dim. Ring (Holla)" <me>;')
send_command('bind !t gs c toggle TH') -- alt + t toggles TH mode



--Unload Binds
function file_unload()
    send_command('unbind ^f8')
    send_command('unbind ^f9')
    send_command('unbind ^f10')
    send_command('unbind ^f11')
    send_command('unbind ^f12')
    send_command('unbind !f8')
    send_command('unbind !f9')
    send_command('unbind !f10')
    send_command('unbind !f11')
    send_command('unbind !f12')
    send_command('unbind f9')
    send_command('unbind f10')
    send_command('unbind f11')
    send_command('unbind f12')
    
    send_command('unbind !e')
    send_command('unbind !r')
    send_command('unbind !p')
    send_command('unbind !h')
    send_command('unbind !w')
    send_command('unbind !q')
    send_command('unbind !t')
	send_command('unbind numpad2')
end
end
--------------------------------------
--         Console Commands         --
--------------------------------------



function job_state_change(stateField, newValue, oldValue)
    if state.WeaponLock.value == true then
        disable('ranged')
    else
        enable('ranged')
    end

    equip(sets[state.WeaponSet.current])

end

function job_update(cmdParams, eventArgs)
    equip(sets[state.WeaponSet.current])
    handle_equipping_gear(player.status)
end

function self_command(command)
    if command == 'togglelock' then
        if SetLocked == false then
            SetLocked = true
        msg("Equipment Set LOCKED !!!")
        else
            SetLocked = false
            msg("Equipment Set UNLOCKED!")
        end
    elseif command == 'lockgearindex' then
        if LockGearIndex == false then
            LockGearIndex = true
            LockGearSet = {
                ammo = player.equipment.ammo,
                head = player.equipment.head,
                neck = player.equipment.neck,
                ear1 = player.equipment.left_ear,
                ear2 = player.equipment.right_ear,
                body = player.equipment.body,
                hands = player.equipment.hands,
                ring1 = player.equipment.left_ring,
                ring2 = player.equipment.right_ring,
                back = player.equipment.back,
                waist = player.equipment.waist,
                legs = player.equipment.legs,
                feet = player.equipment.feet
            }
            msg("Gear Index Locked")
        else
            LockGearIndex = false
            msg("Gear Index Unlocked")
            if player.status == 'Engaged' then
                if DT == true then
                    ChangeGear(sets.DT[sets.DT.index[DT_ind]])
                elseif TizonaAM3 == true then
                    ChangeGear(sets.TizonaAM3[sets.TizonaAM3.index[TizonaAM3_ind]])
                else
                    ChangeGear(sets.TP[sets.TP.index[TP_ind]])
                end
            else
                ChangeGear(sets.Idle[sets.Idle.index[Idle_ind]])
            end
        end
    end
    if command == 'toggle TP set' then
        if DT == true then
            DT_ind = DT_ind + 1
            if DT_ind > #sets.DT.index then DT_ind = 1 end
            send_command('@input /echo <----- DT Set changed to ' .. sets.DT.index[DT_ind] .. ' ----->')
            ChangeGear(sets.DT[sets.DT.index[DT_ind]])
        elseif DT == false then
        TP_ind = TP_ind + 1
     --   TizonaAM3_ind = TizonaAM3_ind + 1
        if TP_ind > #sets.TP.index then TP_ind = 1 end
       -- if TizonaAM3_ind > #sets.TizonaAM3.index then TizonaAM3_ind = 1 end
        send_command('@input /echo <----- TP Set changed to ' .. sets.TP.index[TP_ind] .. ' ----->')
            if player.status == 'Engaged' then
              --  if TizonaAM3 == true then
               --     ChangeGear(sets.TizonaAM3[sets.TizonaAM3.index[TizonaAM3_ind]])
              --  else
                    ChangeGear(sets.TP[sets.TP.index[TP_ind]])
                --end
            end
        end
    elseif command == 'toggle Idle set' then
        Idle_ind = Idle_ind + 1
        if Idle_ind > #sets.Idle.index then Idle_ind = 1 end
        send_command('@input /echo <----- Idle Set changed to ' .. sets.Idle.index[Idle_ind] .. ' ----->')
        if player.status == 'Idle' then
            ChangeGear(sets.Idle[sets.Idle.index[Idle_ind]])
        end
    elseif command == 'toggle CDC set' then
        CDC_ind = CDC_ind + 1
        if CDC_ind > #sets.CDC.index then CDC_ind = 1 end
        send_command('@input /echo <----- CDC Set changed to ' .. sets.CDC.index[CDC_ind] .. ' ----->')
    elseif command == 'toggle Other Sword sets' then
        SavageBlade_ind = SavageBlade_ind + 1
        Expiacion_ind = Expiacion_ind + 1
        Requiescat_ind = Requiescat_ind + 1
        if SavageBlade_ind > #sets.SavageBlade.index then SavageBlade_ind = 1 end
        if Expiacion_ind > #sets.Expiacion.index then Expiacion_ind = 1 end
        if Requiescat_ind > #sets.Requiescat.index then Requiescat_ind = 1 end
        send_command('@input /echo <----- Savage/Expiacion/Req Set changed to ' .. sets.SavageBlade.index[SavageBlade_ind] .. ' ----->')
    elseif command == 'toggle Club sets' then
        BlackHalo_ind = BlackHalo_ind + 1
        Realmrazer_ind = Realmrazer_ind + 1
        Judgement_ind = Judgement_ind + 1
        FlashNova_ind = FlashNova_ind + 1
        if BlackHalo_ind > #sets.BlackHalo.index then BlackHalo_ind = 1 end
        if Realmrazer_ind > #sets.Realmrazer.index then Realmrazer_ind = 1 end
        if Judgement_ind > #sets.Judgement.index then Judgement_ind = 1 end
        if FlashNova_ind > #sets.FlashNova.index then FlashNova_ind = 1 end
        send_command('@input /echo <----- All Club WS Sets changed to ' .. sets.BlackHalo.index[BlackHalo_ind] .. ' ----->')
    elseif command == 'toggle DT set' then
        DT_ind = DT_ind + 1
        if DT_ind > #sets.DT.index then DT_ind = 1 end
        send_command('@input /echo <----- DT Set changed to ' .. sets.DT.index[DT_ind] .. ' ----->')
            if DT == true then
                ChangeGear(sets.DT[sets.DT.index[DT_ind]])
            end
    elseif command == 'toggle DT' then
        if DT == true then
            DT = false
            send_command('@input /echo <----- DT TP: [Off] ----->')
        else
            DT = true
            send_command('@input /echo <----- DT TP: [On] ----->')
        end
        status_change(player.status)
    elseif command == 'toggle TH' then
        if TH == true then
            TH = false
            send_command('@input /echo <----- Treasure Hunter TP: [Off] ----->')
        else
            TH = true
            send_command('@input /echo <----- Treasure Hunter TP: [On] ----->')
        end
        status_change(player.status)
    elseif command == 'toggle backwards' then
        if DT == true then
            DT_ind = DT_ind -1
            if DT_ind == 0 then
                DT_ind = #sets.DT.index
            end
        send_command('@input /echo <----- DT Set changed to ' .. sets.DT.index[DT_ind] .. ' ----->')
        ChangeGear(sets.DT[sets.DT.index[DT_ind]])
        elseif DT == false then
            TP_ind = TP_ind -1
            TizonaAM3_ind = TizonaAM3_ind -1
            if TP_ind == 0 then
                TP_ind = #sets.TP.index
            end
            if TizonaAM3_ind == 0 then
                TizonaAM3_ind = #sets.TizonaAM3.index
            end
            send_command('@input /echo <----- TP Set changed to ' .. sets.TP.index[TP_ind] .. ' ----->')
            if player.status == 'Engaged' then
                if TizonaAM3 == true then
                    ChangeGear(sets.TizonaAM3[sets.TizonaAM3.index[TizonaAM3_ind]])
                else
                    ChangeGear(sets.TP[sets.TP.index[TP_ind]])
                end
            end
        end
    elseif command == 'ZoneChange' then
        IdleState()
    elseif command == 'changemaccmab' then
        MAB_ind = MAB_ind + 1
        if MAB_ind > #sets.BlueMagic.INT.index then MAB_ind = 1 end
        send_command('@input /echo <-----Blue Magic INT Type Changed To: ' .. sets.BlueMagic.INT.index[MAB_ind] .. '----->')
    elseif string.sub(command, 0, 4) == '-cd ' then     --If the first 4 characters of the command are '-cd '
        add_to_chat (30, string.sub(command, 5, string.len(command)))      --add everything after '-cd ' to a message in the chat
    end
    
end

--------------------------------------
--         Character States         --
--------------------------------------
function IdleState()
    if LockGearIndex then
        ChangeGear(LockGearSet)
    elseif DT == true then
        ChangeGear(sets.DT[sets.DT.index[DT_ind]])
    else
        ChangeGear(sets.Idle[sets.Idle.index[Idle_ind]])
    end
    
    if player.mpp <= 50 and Idle_ind == 1 then
        ChangeGear({waist = "Fucho-no-obi"})
    end
    
    if Town:contains(world.area) then
        ChangeGear(sets.Idle.Town)
    end
end

windower.raw_register_event('zone change',function()
windower.send_command('@wait 9; input //gs c ZoneChange')
end)

function RestingState()

end

function EngagedState()
    if LockGearIndex then
        ChangeGear(LockGearSet)
    elseif not LockGearIndex then
        if DT == true then
            ChangeGear(sets.DT[sets.DT.index[DT_ind]])
      --  elseif buffactive["Aftermath: Lv.3"] and player.equipment.main == 'Tizona' then --am3
         --   TizonaAM3 = true
         --   ChangeGear(sets.TizonaAM3[sets.TizonaAM3.index[TizonaAM3_ind]])
        else
            TizonaAM3 = false
            ChangeGear(sets.TP[sets.TP.index[TP_ind]])
        end
    end
end
 
-----------------------------
--      Spell control      --
-----------------------------
unusable_buff = {
	spell={'Charm','Mute','Omerta','Petrification','Silence','Sleep','Stun','Terror'},
    ability={'Amnesia','Charm','Impairment','Petrification','Sleep','Stun','Terror'}}
  --check_recast('ability',spell.recast_id)  check_recast('spell',spell.recast_id)
function check_recast(typ,id) --if spell can be cast(not in recast) return true
    local recasts = windower.ffxi['get_'..typ..'_recasts']()
    if id and recasts[id] and recasts[id] == 0 then
        return true
    else
        return false
    end
end
 --return true if spell/ability is unable to be used at this time
function spell_control(spell)
	if spell.type == "Item" then
		return false
	--Stops spell if you do not have a target
	elseif spell.target.name == nil and not spell.target.raw:contains("st") then
		return true
	--Stops spell if a blocking buff is active
	elseif spell.action_type == 'Ability' and spell.type ~= 'WeaponSkill' and (has_any_buff_of(unusable_buff.ability) or not check_recast('ability',spell.recast_id)) then
		return true
	elseif spell.type == 'WeaponSkill' and player.tp < 1000 then
		return true
	elseif spell.type == 'WeaponSkill' and (has_any_buff_of(unusable_buff.ability)) then
		msg("Weapon Skill Canceled, Can't")
		return true
	elseif spell.action_type == 'Magic' and (has_any_buff_of(unusable_buff.spell)
      or not check_recast('spell',spell.recast_id)) then
		return true
    --Stops spell if you do not have enuf mp/tp to use
	elseif spell.mp_cost and spell.mp_cost > player.mp and not has_any_buff_of({'Manawell','Manafont'}) then
        msg("Spell Canceled, Not Enough MP")
		return true
	end
    --Calculate how many finishing moves your char has up to 6
	local fm_count = 0
	for i, v in pairs(buffactive) do
		if tostring(i):startswith('finishing move') or tostring(i):startswith('?????????') then
			fm_count = tonumber(string.match(i, '%d+')) or 1
		end
	end
    --Stops flourishes if you do not have enough finishing moves
	local min_fm_for_flourishes = {['Animated Flourish']=1,['Desperate Flourish']=1,['Violent Flourish']=1,['Reverse Flourish']=1,['Building Flourish']=1,
                                   ['Wild Flourish']=2,['Climactic Flourish']=1,['Striking Flourish']=2,['Ternary Flourish']=3,}
	if min_fm_for_flourishes[spell.en] then
		if min_fm_for_flourishes[spell.en] > fm_count and not buffactive[507] then
			return true
		end
	end
	--Reomves Sneak when casting Spectral Jig
	if spell.en == 'Spectral Jig' then
		send_command('cancel 71')
	end
	if spell.name == 'Utsusemi: Ichi' and overwrite and buffactive['Copy Image (3)'] then
		return true
	end
	if player.tp >= 1000 and player.target and player.target.distance and player.target.distance > 7 and spell.type == 'WeaponSkill' then
		msg("Weapon Skill Canceled  Target Out of Range")
		return true
	end
end
-----------------------------
--         Precast         --
-----------------------------
function pc_JA(spell, act)
    if spell.english == 'Azure Lore' then
        ChangeGear(sets.JA.AzureLore)
    elseif spell.english == 'Provoke' then
        ChangeGear(sets.JA.Provoke)
    elseif spell.english == 'Warcry' then
        ChangeGear(sets.JA.Warcry)
    end
    
    IgnoreWS = S { "Sanguine Blade", "Red Lotus Blade", "Seraph Blade", "Flash Nova", "Realmrazer" } -- Excluded from Moonshade TP override rule.
    
    if spell.type == 'WeaponSkill' then
        if spell.english == 'Requiescat' then
            ChangeGear(sets.Requiescat[sets.Requiescat.index[Requiescat_ind]])
        elseif spell.english == 'Chant du Cygne' or spell.english == 'Vorpal Blade' then
            ChangeGear(sets.CDC[sets.CDC.index[CDC_ind]])
        elseif spell.english == 'Expiacion' then
            ChangeGear(sets.Expiacion[sets.Expiacion.index[Expiacion_ind]])
        elseif spell.english == 'Savage Blade' then
            ChangeGear(sets.Expiacion[sets.Expiacion.index[Expiacion_ind]])
        elseif spell.english == 'True Strike' or spell.english == 'Judgment' then
            ChangeGear(sets.Expiacion[sets.Expiacion.index[Expiacion_ind]])
        elseif spell.english == 'Realmrazer' then
            ChangeGear(sets.Realmrazer[sets.Realmrazer.index[Realmrazer_ind]])
        elseif spell.english == 'Judgement' then
            ChangeGear(sets.Judgement[sets.Judgement.index[Judgement_ind]])
        elseif spell.english == 'Black Halo' then
            ChangeGear(sets.BlackHalo[sets.BlackHalo.index[BlackHalo_ind]])
        elseif spell.english == 'Flash Nova' or spell.english == 'Red Lotus Blade' or spell.english == 'Seraph Blade' then
            ChangeGear(sets.FlashNova[sets.FlashNova.index[FlashNova_ind]])
        elseif spell.english == 'Circle Blade' then
            ChangeGear(sets.CircleBlade)
        elseif spell.english == 'Sanguine Blade' then
            ChangeGear(sets.SanguineBlade)
        end
        if player.tp > 2025 and player.equipment.main == 'Sequence' and buffactive['TP Bonus'] then
            if IgnoreWS:contains(spell.english) then
                do return end
            elseif spell.english =='Chant du Cygne' then
                equip(set_combine(equipSet, { ear2 = "Brutal Earring" })) --Watch for ear conflicts between TP sets and WS sets
                msg("Brutal Earring equiped !!!!")
            else
                equip(set_combine(equipSet, { ear1 = "Ishvara Earring" }))
                msg("Ishvara Earring equiped !!!!")
            end
        elseif player.tp > 2275 and player.equipment.main == 'Sequence' then
            if IgnoreWS:contains(spell.english) then
                do return end
            elseif spell.english =='Chant du Cygne' then
                equip(set_combine(equipSet, { ear2 = "Brutal Earring" })) --Watch for ear conflicts between TP sets and WS sets
                msg("Brutal Earring equiped !!!!")
            else
                equip(set_combine(equipSet, { ear1 = "Ishvara Earring" }))
                msg("Ishvara Earring equiped !!!!")
            end
		elseif player.tp > 1750 and player.equipment.sub == 'Machaera +2' then
            if IgnoreWS:contains(spell.english) then
                do return end
            elseif spell.english =='Expiacion' then
                equip(set_combine(equipSet, { left_ear = "Mache Earring +1" })) 
                msg("Mache Earring equiped !!!!")
            else
                equip(set_combine(equipSet, { left_ear = "Moonshade Earring" }))
                msg("Moonshade Earring equiped !!!!")
            end
        elseif player.tp > 2550 and buffactive['TP Bonus'] then
            if IgnoreWS:contains(spell.english) then
                do return end
            elseif spell.english =='Chant du Cygne' then
                equip(set_combine(equipSet, { ear2 = "Brutal Earring" })) --Watch for ear conflicts between TP sets and WS sets
                msg("Brutal Earring equiped !!!!")
            else
                equip(set_combine(equipSet, { ear1 = "Ishvara Earring" }))
                msg("Ishvara Earring equiped !!!!")
            end
        elseif player.tp > 2775 then
            if IgnoreWS:contains(spell.english) then
                do return end
            elseif spell.english =='Chant du Cygne' then
                equip(set_combine(equipSet, { ear2 = "Brutal Earring" })) --Watch for ear conflicts between TP sets and WS sets
                msg("Brutal Earring equiped !!!!")
            else
                equip(set_combine(equipSet, { ear1 = "Ishvara Earring" }))
                msg("Ishvara Earring equiped !!!!")
            end
        end
    end

    if spell.type == 'Step' then
        ChangeGear(set_combine(sets.TP.AccuracyFull, sets.Utility.TH))
    elseif spell.english == 'Animated Flourish' then
        ChangeGear(sets.BlueMagic.Enmity)
    end
end

function job_precast(spell, action, spellMap, eventArgs)
    equip(sets[state.WeaponSet.current])
	end

function pc_Magic(spell, act)
    if spell.skill == 'Blue Magic' then
        ChangeGear(sets.precast.FastCast.Blue)
    else
        ChangeGear(sets.precast.FastCast.Standard)
    end
end

function pc_Item(spell, act)
end


-----------------------------
--         Midcast         --
-----------------------------
function mc_JA(spell, act)
end

function mc_Magic(spell, act)
    if spell.skill == 'Healing Magic' then
        if spell.target and spell.target.type == 'SELF' then
            ChangeGear(sets.BlueMagic.SelfCures)
        else
            ChangeGear(sets.BlueMagic.Cures)
        end
    end
    if spell.skill == 'Enhancing Magic' then
        if spell.english == 'Refresh' then
            ChangeGear(sets.BlueMagic.Battery)
        elseif string.find(spell.english,'Shell') or string.find(spell.english,'Protect') then
            ChangeGear(sets.Enhancing.ProShell)
        elseif spell.english=="Phalanx" then
            ChangeGear(sets.Enhancing.Phalanx)
		elseif spell.english=="Aquaveil" then
            ChangeGear(sets.Enhancing.Aquaveil)
        else
            ChangeGear(sets.Enhancing)
        end
    end
    if spell.skill == 'Divine Magic' then
        if spell.english == 'Flash' then
            ChangeGear(sets.BlueMagic.Enmity)
        else
            ChangeGear(sets.BlueMagicMagicAccuracy)
        end
    end
    if spell.skill == 'Enfeebling Magic' then
        ChangeGear(sets.BlueMagic.MagicAccuracy)
    end
    if spell.skill == 'Dark Magic' then
            ChangeGear(sets.BlueMagic.MagicAccuracy)
    elseif spell.skill == 'Elemental Magic' then
        ChangeGear(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]])
    end
    if spell.skill == 'Blue Magic' then
        if spell.english == 'Battery Charge' then
            ChangeGear(sets.BlueMagic.Battery)
        elseif spell.english == 'Regeneration' or string.find(spell.english,'Regen') then
            ChangeGear(sets.BlueMagic.Regeneration)
        else
            ChangeGear(sets.precast.FastCast.Blue)
        end
    end
       -- if BlueMagic_Diffusion:contains(spell.english) then
         --   ChangeGear(sets.JA.Diffusion)
        --end
        
        --if PhysicalSpells:contains(spell.english) then
          --  if PhysicalBlueMagic_STR:contains(spell.english) then
            --    ChangeGear(sets.BlueMagic.STR)
            --elseif PhysicalBlueMagic_DEX:contains(spell.english) then
              --  ChangeGear(sets.BlueMagic.STRDEX)
            --elseif PhysicalBlueMagic_VIT:contains(spell.english) then
              --  ChangeGear(sets.BlueMagic.STRVIT)
            --elseif PhysicalBlueMagic_AGI:contains(spell.english) then
              --  ChangeGear(sets.BlueMagic.AGI)
            --elseif BlueMagic_PhysicalAcc:contains(spell.english) then
              --  ChangeGear(sets.BlueMagic.HeavyStrike)
            --end
          --  if buffactive['Chain Affinity'] then
            --    ChangeGear(sets.JA.ChainAffinity)
           -- end
            --if buffactive['Efflux'] then
              --  ChangeGear(sets.JA.Efflux)
            --end
        --end
        
        if MagicalSpells:contains(spell.english) then
            if BlueMagic_INT:contains(spell.english) then
                ChangeGear(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]])
            elseif BlueMagic_Dark:contains(spell.english) then
                ChangeGear(set_combine(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]],{head = "Pixie Hairpin +1", ring1 = "Archon Ring"}))
            elseif BlueMagic_Light:contains(spell.english) then
				if spell.english == 'Magic Hammer' then
					ChangeGear(set_combine(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]],{
						head = 'Assim. Keffiyeh +3',
					--	hands = "Hashishin Bazubands +1", - For a chunk of time off of Magic Hammer if desired, maybe the +2/3 one day when released
					}))
				else
					ChangeGear(set_combine(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]],{
					--	ring2 = "Weatherspoon Ring"
					}))
				end
            elseif BlueMagic_Earth:contains(spell.english) then
                ChangeGear(set_combine(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]],{
					neck = "Quanpur Necklace"
				}))
            end
			
            if buffactive['Burst Affinity'] then
                ChangeGear(sets.JA.BurstAffinity)
            end
            if world.day_element == spell.element or world.weather_element == spell.element then
                ChangeGear(set_combine(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]], { waist = 'Hachirin-no-Obi' }))
            end
        end

        if BlueMagic_Accuracy:contains(spell.english) then
            ChangeGear(sets.BlueMagic.MagicAccuracy)
        elseif BlueMagic_Stun:contains(spell.english) then
            ChangeGear(sets.BlueMagic.Stun)
        elseif BlueMagic_Enmity:contains(spell.english) then
            ChangeGear(sets.BlueMagic.Enmity)
        elseif BlueMagic_Buffs:contains(spell.english) then
            ChangeGear(sets.BlueMagic.Buffs)
        elseif BlueMagic_Skill:contains(spell.english) then
            ChangeGear(sets.BlueMagic.Skill)
        elseif buffactive.Diffusion then
            ChangeGear(sets.JA.Diffusion)
        elseif spell.english == 'White Wind' then
            ChangeGear(sets.BlueMagic.WhiteWind)
        elseif BlueMagic_Healing:contains(spell.english) then 
            if spell.target and spell.target.type == 'SELF' then
                ChangeGear(sets.BlueMagic.SelfCures)
            else
                ChangeGear(sets.BlueMagic.Cures)
            end
        end
		
		--if spell.type == 'Trust' then
		--	ChangeGear(set_combine(sets.precast.FastCast.Standard, { body = "Sylvie Unity Shirt",}))
		--end
    end    


function mc_Item(spell, act)
end


------------------------------------------
-- After Cast               --
------------------------------------------
function ac_JA(spell)
end

function ac_Magic(spell)
end

function ac_Item(spell)
end

function ac_Global()
    if LockGearIndex == true then
        ChangeGear(LockGearSet)
        msg("Lock Gear is ON -- Swapping Gear")
    else
        if player.status == 'Engaged' then
            EngagedState()
        else
            IdleState()
        end
    end
end

------------------------------------------
-- Framework Core            --
------------------------------------------
function status_change(new, old)
    if new == 'Idle' then
        IdleState()
    elseif new == 'Resting' then
        RestingState()
    elseif new == 'Engaged' then
        EngagedState();
    end
    
    if player.status == 'Engaged' and TH == true then
        ChangeGear(set_combine(equipSet, sets.Utility.TH))            
    end
    
    if DT == true then
        ChangeGear(sets.DT[sets.DT.index[DT_ind]])
    end
end

function precast(spell, act)
    if spell_control(spell) then
        cancel_spell()
        return
    end
    if spell.action_type == 'Ability' then 
        pc_JA(spell, act)
    elseif spell.action_type == 'Magic' then
        pc_Magic(spell, act)
    else
        pc_Item(spell, act)
    end
end

function midcast(spell, act)
    if spell.action_type == 'Ability' then
        mc_JA(spell, act)
    elseif spell.action_type == 'Magic' then 
        if TH == true and player.status == 'Idle' then
            if BlueMagic_Buffs:contains(spell.english) or BlueMagic_Diffusion:contains(spell.english) or BlueMagic_Healing:contains(spell.english) or BlueMagic_Skill:contains(spell.english) or spell.skill == 'Enhancing Magic' or spell.skill == 'Healing Magic' then
                mc_Magic(spell, act)
            elseif PhysicalSpells:contains(spell.english) then
                ChangeGear(set_combine(sets.BlueMagic.STR, sets.Utility.TH))
            elseif MagicalSpells:contains(spell.english) then
                ChangeGear(set_combine(sets.BlueMagic.INT[sets.BlueMagic.INT.index[MAB_ind]], sets.Utility.TH))
            end
        else 
            mc_Magic(spell, act)
        end
    else
        mc_Item(spell, act)
    end
    
    if spell.name == 'Utsusemi: Ichi' and overwrite then
        send_command('cancel Copy Image|Copy Image (2)')
    end

end

function aftercast(spell, act, spellMap, eventArgs)
    if spell.action_type == 'Ability' then
        ac_JA(spell)
    elseif spell.action_type == 'Magic' then
        ac_Magic(spell)
    else
        ac_Item(spell)
    end
    ac_Global()
    
    --Countdowns--
    if not spell.interrupted then
        if spell.english == "Sheep Song" then
            send_command('wait 30;gs c -cd '..spell.name..': [Off In 10~30 Seconds!];wait 10;gs c -cd '..spell.name..': [Off In 0~20 Seconds!]')
            send_command('timers create "Sheep Song" 40 down')
        elseif spell.english == "Yawn" then
            send_command('wait 60;gs c -cd '..spell.name..': [Off In 10~30 Seconds!];wait 10;gs c -cd '..spell.name..': [Off In 0~20 Seconds!]')
            send_command('timers create "Yawn" 70 down')
        elseif spell.english == "Dream Flower" then
            send_command('wait 80;gs c -cd '..spell.name..': [Off In 10~40 Seconds!];wait 10;gs c -cd '..spell.name..': [Off In 0~30 Seconds!]')
            send_command('timers create "Dream Flower" 90 down')
       elseif spell.english == "Entomb" then
            send_command('timers create "Entomb Petrification" 60 down')
        end 
    end
    
    if not spell.interrupted then
        if spell.name == 'Utsusemi: Ichi' then
            overwrite = false
        elseif spell.name == 'Utsusemi: Ni' then
            overwrite = true
        end
    end
    
end

function ChangeGear(GearSet)
    equipSet = GearSet
    equip(GearSet)
end

function LockGearSet(GearSet)
    LockedEquipSet = GearSet
    equip(GearSet)
    SetLocked = true
end

function UnlockGearSet()
    locked = false
    equip(equipSet)
end

function msg(str)
    send_command('@input /echo <----- ' .. str .. ' ----->')
end

---End of Rules---------------------------------------------------------------------------------------------------------------------------------------------------------