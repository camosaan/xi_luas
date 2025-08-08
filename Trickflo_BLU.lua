--------------------------------------------------------------------------------------------------
-- FILE: blu.lua
--------------------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------------------
-- NAME: Get Sets.
--------------------------------------------------------------------------------------------------
function get_sets()
    -- Global Include --
    include('inc.lua')
    inc_init()
	Auto_AM = 'Enabled'


			

    sets.idle = 
    {
    	ammo="Dosis tathlum",
		ring1="Stikini Ring +1",
        head="Rawhide Mask",
        neck  = "Sanctity Necklace",
        ear1="Eabani Earring",
        ear2="Etiolation Earring",
        body="Luhlaza Jubbah +3",
        hands="Gleti's Gauntlets",
        ring2="Stikini Ring +1",
        back={ name="Rosmerta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Evasion+10','Enmity+10','Evasion+6',}},
        waist="Fucho-no-obi",
        legs="Carmine Cuisses +1",
        feet={ name="Herculean Boots", augments={'Weapon skill damage +2%','Attack+6','"Refresh"+1','Accuracy+11 Attack+11','Mag. Acc.+11 "Mag.Atk.Bns."+11',}}
    }

                sets.obi = {
    Fire =
    {
    waist="Hachirin-no-Obi"
    },
    Earth = 
    {
    waist="Hachirin-no-Obi"
    },
    Water = 
    {
    waist="Hachirin-no-Obi"
    },
    Wind =
    {
    waist="Hachirin-no-Obi"
    },
    Ice = 
    {
    waist="Hachirin-no-Obi"
    },
    Lightning = 
    {
    waist="Hachirin-no-Obi"
    },
    Light = 
    {
    waist="Hachirin-no-Obi"
    },
    Dark = {
    waist="Hachirin-no-Obi"
    },
   
    }
    
        sets.day = 
    {
    Fire =
    {
    waist="Hachirin-no-Obi"
    },
    Earth = 
    {
    waist="Hachirin-no-Obi"
    },
    Water = 
    {
    waist="Hachirin-no-Obi"
    },
    Wind =
    {
    waist="Hachirin-no-Obi"
    },
    Ice = 
    {
    waist="Hachirin-no-Obi"
    },
    Lightning = 
    {
    waist="Hachirin-no-Obi"
    },
    Light = 
    {
    waist="Hachirin-no-Obi"
    },
    Dark = {
    waist="Hachirin-no-Obi"
    },
   
    }
    
    sets.defense.mdt = 
    {
	head="Malignance Chapeau",
	body="Malignance Tabard",
	legs="Malignance Tights",
	feet="Malignance Boots",
	hands="Malignance Gloves",

	ring1="Defending Ring"
           
    }
	
	    sets.defense.tur = 
    {
	head="Nyame Helm",
	body="Nyame Mail",
	legs="Nyame Flanchard",
	hands="Nyame Gauntlets",
	feet="Nyame Sollerets",
	ear1="Eabani Earring",
        ear2="Tuisto Earring",
		ammo="Amar Cluster",
	ring1="Ilabrat Ring",
	neck= "Bathy Choker +1",
	waist="Svelt. Gouriz +1",
	back={ name="Rosmerta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Evasion+10','Enmity+10','Evasion+6',}},
	ring2="Defending Ring"
           
    }

    sets.defense.pdt = 
    {
	head="Nyame Helm",
	body="Nyame Mail",
	legs="Carmine Cuisses +1",
	hands="Nyame Gauntlets",
	feet="Nyame Sollerets",
	ear1="Eabani Earring",
    ear2="Tuisto Earring",
	ring1="Ilabrat Ring",
	ammo="Amar Cluster",
	neck= "Loricate Torque +1",
	waist="Svelt. Gouriz +1",
	back={ name="Rosmerta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Evasion+10','Enmity+10','Evasion+6',}},
	ring2="Defending Ring"  
        
    }

    sets.fc =
    {
    ammo="Impatiens",
    head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}}, --14
    body="Luhlaza Jubbah +3", --9
    hands="Leyline Gloves", --7
    legs="Pinga Pants +1", --13
    feet={ name="Carmine Greaves +1", augments={'Accuracy+12','DEX+12','MND+20',}}, --8
    neck="Orunmila's Torque", --5
    waist="Witful Belt", --3
    right_ear="Etiolation Earring",
    left_ear="Eabani Earring",
    left_ring="Defending Ring",
    right_ring="Kishar Ring", --4
    back="Moonbeam Cape"

    }                        
    -- 56% Fast Cast
	
	    sets.fc['Blue Magic'] =
    {
    	    ammo="Impatiens",
    head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}}, --14
    body="Hashishin Mintan +1", --9
    hands="Leyline Gloves", --7
    legs="Pinga Pants +1", --13
    feet={ name="Carmine Greaves +1", augments={'Accuracy+12','DEX+12','MND+20',}}, --8
    neck="Orunmila's Torque", --5
    waist="Witful Belt", --3
    right_ear="Etiolation Earring",
    right_ear="Eabani Earring",
    left_ring="Defending Ring",
    right_ring="Kishar Ring", --4
    back="Moonbeam Cape"
	}
    sets.midcast =
    {
       	ammo = "Crepuscular Pebble", --2 d
    	head  = "Nyame Helm", --2d
    	body  = "Nyame Mail",  --4d
        neck  = "Loricate Torque +1", --5d
        ring2 = "Defending Ring", --10d
        back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
        waist = "Tempus Fugit", --4p
        legs = "Nyame Flanchard", --5d
        hands = "Nyame Gauntlets", --2d
        Feet = "Nyame Sollerets" --2d
    }

    sets.fc['Enhancing Magic'] =
    {
        waist = "Siegel Sash"
    }

    sets.midcast['Enhancing Magic'] =    --Gain, En, Temper, Bar, Phalanx*, Spikes
    {
    	head  = "Befouled Crown",
        body  = "Viti. Tabard +3",
        hands = "Viti. Gloves +3",
        ring1 = "Stikini Ring +1",
        ring2 = "Stikini Ring +1",
         back="Ghostfyre Cape",
        waist = "Olympus Sash",
        legs  = "Atrophy Tights +3",
        feet  = "Leth. Houseaux +1",
        neck  = "Incanter's Torque",
        ear1  = "Mimir Earring",
        ear2  = "Andoaa earring"
    }
	
		sets.midcast['Phalanx'] =
		{
		    head={ name="Taeon Chapeau", augments={'Phalanx +3',}},
    body={ name="Taeon Tabard", augments={'Spell interruption rate down -10%','Phalanx +3',}},
    hands={ name="Taeon Gloves", augments={'Phalanx +3',}},
    legs={ name="Taeon Tights", augments={'Phalanx +3',}},
    feet={ name="Taeon Boots", augments={'Phalanx +3',}},
    neck="Incanter's Torque",
    waist="Olympus Sash",
    left_ear="Mimir Earring",
    right_ear="Andoaa Earring",
    left_ring="Stikini Ring +1 +1",
    right_ring="Stikini Ring +1 +1"
	}
    
            sets.midcast['regen'] =    --regen
    {
    	head  = "Estq. Chappel +2",
        body  = "Estq. Sayon +2",
        hands = "Atrophy gloves",
        back  = "Estoqueur's Cape",
        waist = "Cascade belt",
        legs  = "Estqr. Fuseau +2",
        feet  = "Estq. Houseaux +2"
    }
    
    


    sets.fc['Cure'] =
    {
        sub  = "Dominie's Grip",
        back = "Pahtli Cape"
    }
    

    sets.midcast['Cure'] = 
    {
        ammo="Crepuscular Pebble",
        head="Carmine Mask +1",
        neck="Cuamiz Collar",
        ear1="Mendi. Earring",
        ear2="Etiolation earring",
        body="Malignance Tabard",
        hands="Telchine gloves",
        ring1="Defending ring",
        ring2="Stikini ring +1",
        waist="Luminary Sash",
        back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Phys. dmg. taken-10%',}},
        legs="Pinga Pants +1",
        feet="Malignance Boots"
    }

    sets.fc['Stoneskin'] =
    {
        legs = "Shedir Seraweels",
        head  = "Umuthi hat"
    }

    sets.midcast['Stoneskin'] =
    {
        neck  = "Stone Gorget",
        ear1  = "Earthcry Earring",
        waist = "Siegel Sash",
        legs  = "Shedir seraweels"
    }
    
    

    
        	sets.midcast['BluENM'] =
    {
    ammo="Staunch Tathlum +1",
    head="Rabid Visor",
    body={ name="Taeon Tabard", augments={'Spell interruption rate down -10%','Phalanx +3',}},
    hands={ name="Rawhide Gloves", augments={'HP+50','Accuracy+15','Evasion+20',}},
    legs="Assim. Shalwar +3",
    feet={ name="Taeon Boots", augments={'Accuracy+22','Spell interruption rate down -10%','HP+47',}},
    neck="Unmoving Collar +1",
    waist="Rumination Sash",
    left_ear="Cryptic Earring",
    right_ear="Magnetic Earring",
    left_ring="Eihwaz Ring",
    right_ring="Evanescence Ring",
    back={ name="Rosmerta's Cape", augments={'HP+60','Eva.+20 /Mag. Eva.+20','Evasion+10','Enmity+10','Evasion+6',}},
    }

    sets.midcast['BluP'] =
    {
    ammo="Ginsen",
    head="Luh. Keffiyeh +3",
    body={ name="Luhlaza Jubbah +3", augments={'Enhances "Enchainment" effect',}},
    hands={ name="Luh. Bazubands +3", augments={'Enhances "Azure Lore" effect',}},
    legs="Jhakri Slops +2",
    feet="Luhlaza Charuqs +3",
    neck={ name="Mirage Stole +2", augments={'Path: A',}},
    waist={ name="Sailfi Belt +1", augments={'Path: A',}},
    left_ear="Telos Earring",
    right_ear="Mache Earring +1",
    left_ring="Shukuyu Ring",
    right_ring="Rufescent Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
    }
	    sets.midcast['Glutinous Dart'] =
    {
    ammo="Lucky Egg",
    head={ name="Herculean Helm", augments={'Rng.Acc.+23','Weapon skill damage +3%','STR+15','Accuracy+13','Attack+5',}},
    body={ name="Luhlaza Jubbah +3", augments={'Enhances "Enchainment" effect',}},
    hands={ name="Luh. Bazubands +3", augments={'Enhances "Azure Lore" effect',}},
   legs={ name="Herculean Trousers", augments={'"Mag.Atk.Bns."+17','Blood Pact Dmg.+10','"Treasure Hunter"+2','Accuracy+7 Attack+7',}},
    feet="Luhlaza Charuqs +3",
    neck={ name="Mirage Stole +2", augments={'Path: A',}},
    waist="Chaac Belt",
    left_ear="Telos Earring",
    right_ear="Mache Earring +1",
    left_ring="Shukuyu Ring",
    right_ring="Rufescent Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
    }

    
    sets.midcast['BluM'] =
    {
    ammo="Per. Lucky Egg",
    head={ name="Herculean Helm", augments={'Mag. Acc.+18 "Mag.Atk.Bns."+18','"Store TP"+1','MND+6','Mag. Acc.+14','"Mag.Atk.Bns."+7',}},
    body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    neck="Sanctity Necklace",
    waist="Sacro Cord",
    left_ear="Regal Earring",
    right_ear="Friomisi Earring",
    left_ring="Acumen Ring",
    right_ring="Shiva Ring +1",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}}
    }
    
    sets.midcast['BluAE'] =
    {
    	    	ammo="Ginsen",
        head="Jhakri Coronal +2",
        neck="Mirage Stole +2",
        ear1="Lifestorm Earring",      
        body="Jhakri Robe +2",
        hands="Jhakri Cuffs +2",
        ring1="Stikini Ring +1",
        ring2="Stikini ring +1",
        back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}},
        ear2="Psystorm Earring",
        waist="Eschan Stone",
        legs="Jhakri Slops +2",
        feet="Jhakri Pigaches +2"
    }
    

             sets.midcast['BluMacc'] =
    {
    	ring1="Stikini ring +1",
		ammo="Hydrocera",
        head="Assim. Keffiyeh +2",
        neck="Mirage Stole +2",
        ear1="Digni. earring",
        ear2="Regal earring",
        body="Amalric Doublet +1",
        hands="Malignance Gloves",
        
        ring2="Stikini ring +1",
        back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}},
        waist="Luminary sash",
        legs="Malignance Tights",
        feet="Jhakri Pigaches +2"
    }
	
	sets.midcast['Dream Flower'] =
	{
		    ammo="Hydrocera",
    head="Assim. Keffiyeh +2",
    body="Malignance Tabard",
    hands="Malignance Gloves",
    legs="Malignance Tights",
    feet="Malignance Boots",
    neck={ name="Mirage Stole +2", augments={'Path: A',}},
    waist="Luminary Sash",
    left_ear="Digni. Earring",
    right_ear="Regal Earring",
    left_ring="Stikini Ring +1",
    right_ring="Defending Ring",
    back="Moonbeam Cape"
	}
	
	    sets.midcast['Magic Hammer'] =
    {
    ammo="Hydrocera",
    head="Assim. Keffiyeh +2",
    body={ name="Amalric Doublet +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    hands={ name="Amalric Gages +1", augments={'INT+12','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    legs={ name="Luhlaza Shalwar +3", augments={'Enhances "Assimilation" effect',}},
    feet={ name="Amalric Nails +1", augments={'MP+80','Mag. Acc.+20','"Mag.Atk.Bns."+20',}},
    neck="Sanctity Necklace",
    waist="Sacro Cord",
    left_ear="Regal Earring",
    right_ear="Friomisi Earring",
    left_ring="Acumen Ring",
    right_ring="Shiva Ring +1",
    back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}}
    }
    
                 sets.midcast['Tenebral Crush'] =
    {
      	head  = "Pixie Hairpin +1",
        neck  = "Sanctity Necklace",
        ear1="Regal Earring",
        ear2="Friomisi earring",
        body  = "Amalric Doublet +1",
        hands = "Amalric Gages +1",
        ring1 = "Acumen Ring",
        ring2 = "Archon Ring",
        waist = "Eschan Stone",
       legs="Amalric Slops +1",
        ammo  = "Dosis tathlum",
        back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}},
        feet  = "Amalric Nails +1"
    }
    
    sets.midcast['Battery Charge'] =
    {
    	head="Amalric Coif +1"
    }
    
    sets.midcast['BluSkill'] =
    {
    	ring1="Gelatinous Ring +1",
		ammo="Mavi Tathlum",
        head="Luhlaza Keffiyeh +3",
        neck="Mirage Stole +2",
        body="Assim. Jubbah +3",
        hands="Rawhide Gloves",
		ear1="Njordr Earring",
		ear2="Etiolation Earring",
        back="Cornflower Cape",
		waist="Flume Belt +1",
        legs="Hashishin Tayt +1",
		ring2="Defending Ring",
        feet="Luhlaza Charuqs +3"	
    }
	
	sets.midcast['Occultation'] =
	{
	ammo="Staunch Tathlum +1",
    head={ name="Luh. Keffiyeh +3", augments={'Enhances "Convergence" effect',}},
    body="Assim. Jubbah +3",
    hands="Nyame Gauntlets",
    legs="Hashishin Tayt +1",
    feet="Nyame Sollerets",
    neck={ name="Mirage Stole +2", augments={'Path: A',}},
    waist="Flume Belt +1",
    left_ear="Njordr Earring",
    right_ear="Odnowa Earring +1",
    left_ring="Gelatinous Ring +1",
    right_ring="Defending Ring",
    back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Phys. dmg. taken-10%',}}
	}
	
		sets.midcast['Diamondhide'] =
	{
	ammo="Mavi Tathlum",
    head={ name="Luh. Keffiyeh +3", augments={'Enhances "Convergence" effect',}},
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    legs="Hashishin Tayt +1",
    feet="Nyame Sollerets",
    neck={ name="Mirage Stole +2", augments={'Path: A',}},
    waist="Flume Belt +1",
    left_ear="Njordr Earring",
    right_ear="Etiolation Earring",
    left_ring="Gelatinous Ring +1",
    right_ring="Defending Ring",
    back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Phys. dmg. taken-10%',}}
	}
	
	
    sets.midcast['BluCure'] =
    {
        ammo="Egoist's Tathlum",
        head="Nyame Helm",
        neck="Loricate Torque +1",
        ear1="Mendi. Earring",
        ear2="Etiolation earring",
        body="Vrikodara Jupon",
        hands="Telchine gloves",
        ring2="Defending ring",
        ring1="Ilabrat ring",
        waist="Flume belt +1",
        back={ name="Rosmerta's Cape", augments={'MND+20','Eva.+20 /Mag. Eva.+20','MND+10','"Cure" potency +10%','Phys. dmg. taken-10%',}},
        legs="Pinga Pants +1",
        feet="Nyame Sollerets"
    }

    
    sets.midcast['White Wind'] =
    {
        ammo="Egoist's Tathlum",
        head="Nyame Helm",
        neck="Sanctity Necklace",
        ear1="Mendi. Earring",
        ear2="Tuisto earring",
        body="Vrikodara Jupon",
        hands="Telchine gloves",
        ring1="Ilabrat ring",
        ring2="Meridian ring",
        waist="Tempus Fugit",
        back="Moonbeam Cape",
        legs="Pinga Pants +1",
        feet="Nyame Sollerets"
    }
    
     sets.midcast['Mighty Guard'] =
     {
     	 feet="Luhlaza Charuqs +3"
     }
     
          sets.midcast['Nat. Meditation'] =
     {
     	 feet="Luhlaza Charuqs +3"
     }
	 
	           sets.midcast['Carcharian Verve'] =
     {
     	 feet="Luhlaza Charuqs +3"
     }
	 
	 	           sets.midcast['Aquaveil'] =
     {
     	 head="Amalric Coif +1",
		 legs="Shedir Seraweels"
     }
	 
	 	 	           sets.midcast['Refresh'] =
     {
     	 head="Amalric Coif +1"
     }




    
    sets.offense.atk =
    {   
        ammo="Coiste Bodhar",
        head="Adhemar Bonnet +1",
        neck="Mirage Stole +2", 
        ear1="Suppanomimi", 
        ear2="Dedition Earring",
        body="Adhemar Jacket +1",
        hands="Adhemar Wristbands +1",
        ring1="Epona's ring",
        ring2="Chirich ring +1",
         back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
        waist="Windbuffet belt +1",
        legs="Samnuha Tights",
        feet={ name="Herculean Boots", augments={'Accuracy+22','"Triple Atk."+4','DEX+4','Attack+5',}}
    }
    
        sets.offense.acc =
    {   
        ammo="Coiste Bodhar",
        head="Malignance Chapeau",
        neck="Mirage Stole +2", 
        ear1="Eabani Earring", 
        ear2="Dedition Earring",
        body="Malignance Tabard",
        hands="Adhemar Wristbands +1",
        ring1="Epona's ring",
        ring2="Chirich ring +1",
         back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
        waist="Reiki Yotai",
        legs="Samnuha Tights",
        feet="Malignance Boots"
    }
    
            sets.offense.mp =
    {   
        ammo="Coiste Bodhar",
        head="Malignance Chapeau",
        neck="Mirage Stole +2", 
        ear1="Eabani Earring", 
        ear2="Telos Earring",
        body="Malignance Tabard",
        hands="Adhemar Wristbands +1",
        ring1="Epona's ring",
        ring2="Chirich ring +1",
         back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Phys. dmg. taken-10%',}},
        waist="Reiki Yotai",
        legs="Samnuha Tights",
        feet="Malignance Boots"
    }
    
      
   sets.ws['Chant du Cygne'] =        --Chant du Cygne
    {
        ammo="Jukukik feather",
        head="Adhemar Bonnet +1",
        neck="Mirage Stole +2",
        ear2="Mache earring +1",
        ear1="Odr Earring",
        body="Gleti's Cuirass",
        hands="Adhemar Wristbands +1",
        ring1="Epona's ring",
        ring2="Begrudging ring",
        back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10',}},
        waist="Fotia Belt",
        legs="Gleti's Breeches",
        feet="Gleti's Boots"
    }   
	
	   sets.ac['Chant du Cygne'] =        --Chant du Cygne
    {
        ammo="Jukukik feather",
        head="Adhemar Bonnet +1",
        neck="Mirage Stole +2",
        ear2="Mache earring +1",
        ear1="Odr Earring",
        body="Abnoba Kaftan",
        hands="Adhemar Wristbands +1",
        ring1="Epona's ring",
        ring2="Begrudging ring",
        back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10',}},
        waist="Fotia Belt",
        legs="Samnuha tights",
        feet="Gleti's Boots"
    } 
	

    
       sets.ws['Vorpal blade'] =        --Vorpal blade
    {
        ammo="Jukukik feather",
        head="Gleti's Mask",
        neck="Soil Gorget",
        ear2="Moonshade earring",
        ear1="Odr Earring",
        body="Abnoba Kaftan",
        hands="Adhemar Wristbands +1",
        ring1="Epona's ring",
        ring2="Begrudging ring",
        back={ name="Rosmerta's Cape", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10',}},
        waist="Flame Belt",
        legs="Gleti's Breeches",
        feet="Gleti's Boots"
    }   
    
           sets.ws['Circle blade'] =        --Circle blade
    {
        ammo="Jukukik feather",
        head="Adhemar Bonnet +1",
        neck="Rancor Collar",
        ear2="Moonshade earring",
        ear1="Brutal earring",
        body="Assim. Jubbah +3",
        hands="Adhemar Wristbands +1",
        ring1="Epona's ring",
        ring2="Rajas ring",
         back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
        waist="Soil Belt",
        legs="Samnuha tights",
        feet={ name="Herculean Boots", augments={'Accuracy+22','"Triple Atk."+4','DEX+4','Attack+5',}}
    }   
    
      
        sets.ws['Sanguine Blade'] =       --Sanguine blade, Burning blade, Shining blade, Red lotus blade, Seraph Blade
    {
      	head  = "Pixie Hairpin +1",
        neck  = "Sanctity Necklace",
        ear1  = "Friomisi Earring",
        ear2  = "Moonshade Earring",
        body  = "Amalric Doublet +1",
        hands = "Nyame Gauntlets",
        ring1 = "Karieyh Ring",
        ring2 = "Archon Ring",
        waist = "Sacro Cord",
        legs="Luhlaza Shalwar +3",
        ammo  = "Dosis tathlum",
        back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}},
        feet  = "Nyame Sollerets"
    } 
	
	        sets.ws['Seraph Blade'] =       --Sanguine blade, Burning blade, Shining blade, Red lotus blade, Seraph Blade
    {
      	head  = "Nyame Helm",
        neck  = "Sanctity Necklace",
        ear1  = "Friomisi Earring",
        ear2  = "Moonshade Earring",
        body  = "Amalric Doublet +1",
        hands = "Nyame Gauntlets",
        ring1 = "Karieyh Ring",
        ring2 = "Acumen Ring",
        waist = "Sacro Cord",
        legs="Luhlaza Shalwar +3",
        ammo  = "Dosis tathlum",
        back={ name="Rosmerta's Cape", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','"Mag.Atk.Bns."+10',}},
        feet  = "Nyame Sollerets"
    } 
    
   sets.ws['Expiacion'] =      --Death blossom
    {
       ammo="Crepuscular Pebble",
        head  = "Nyame Helm",
        neck  = "Mirage Stole +2",
        ear2="Moonshade earring",
        ear1="Ishvara Earring",
        body  = "Assim. Jubbah +3",
        hands="Nyame Gauntlets",
        ring1="Beithir Ring",
        ring2="Karieyh Ring",
          back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
        waist = "Sailfi Belt +1",
        legs="Luhlaza Shalwar +3",
        feet="Nyame Sollerets"
    }   
    
	   sets.ws['Black Halo'] =      --Death blossom
    {
        ammo="Crepuscular Pebble",
        head  = "Nyame Helm",
        neck  = "Mirage Stole +2",
        ear2="Moonshade earring",
        ear1="Ishvara Earring",
        body  = "Assim. Jubbah +3",
        hands="Nyame Gauntlets",
        ring1="Beithir Ring",
        ring2="Karieyh Ring",
          back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
        waist = "Sailfi Belt +1",
        legs="Luhlaza Shalwar +3",
        feet="Nyame Sollerets"
    }  
	
		   sets.ws['Judgment'] =      --Death blossom
    {
        ammo="Crepuscular Pebble",
        head  = "Nyame Helm",
        neck  = "Mirage Stole +2",
        ear2="Moonshade earring",
        ear1="Ishvara Earring",
        body  = "Assim. Jubbah +3",
        hands="Nyame Gauntlets",
        ring1="Beithir Ring",
        ring2="Karieyh Ring",
          back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
        waist = "Sailfi Belt +1",
        legs="Luhlaza Shalwar +3",
        feet="Nyame Sollerets"
    }  
       sets.ws['Savage Blade'] =      --Savage blade
    {
        ammo="Crepuscular Pebble",
        head  = "Nyame Helm",
        neck  = "Mirage Stole +2",
        ear2="Moonshade earring",
        ear1="Ishvara Earring",
        body  = "Assim. Jubbah +3",
        hands="Nyame Gauntlets",
        ring1="Beithir Ring",
        ring2="Karieyh Ring",
          back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}},
        waist = "Sailfi Belt +1",
        legs="Luhlaza Shalwar +3",
        feet="Nyame Sollerets"
    }
    
           sets.ws['Requiescat'] =      --Req
    {
    ammo="Ginsen",
    head="Jhakri Coronal +2",
    body="Nyame Mail",
    hands="Nyame Gauntlets",
    legs="Nyame Flanchard",
    feet="Nyame Sollerets",
    neck="Soil Gorget",
    waist="Fotia Belt",
    left_ear="Telos Earring",
    right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    left_ring="Rufescent Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
    }
	
	           sets.ws['Realmrazer'] =      --Req
    {
    ammo="Ginsen",
    head="Luh. Keffiyeh +3",
    body={ name="Luhlaza Jubbah +3", augments={'Enhances "Enchainment" effect',}},
    hands="Luh. Bazubands +3",
    legs="Gleti's Breeches",
    feet={ name="Luhlaza Charuqs +3", augments={'Enhances "Diffusion" effect',}},
    neck="Soil Gorget",
    waist="Fotia Belt",
    left_ear="Telos Earring",
    right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
    left_ring="Rufescent Ring",
    right_ring="Epona's Ring",
    back={ name="Rosmerta's Cape", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%',}}
    }
      
    
    
        sets.ja['Chain Affinity'] = 
    {
        head="Mavi kuvuk +1",
        feet="Assim. charuqs +1"
    }
    
        sets.ja['Burst Affinity'] = 
    {
        feet="Hashishin basmak +1"
    }
    
        sets.ja['Efflux'] = 
    {
        legs="Hashishin tayt +1"
    }
    
        sets.ja['Azure lore'] = 
    {
        hands="Luh. bazubands +3"
    }
    
        sets.ja['Diffusion'] = 
    {
        feet="Luhlaza charuqs +3"
    }
	
	sets.sword =
	{
	main="Tizona"
	}
	sets.club =
	{
	main="Maxentius"
	}
    
end

--------------------------------------------------------------------------------------------------
-- NAME: Pretarget.
--------------------------------------------------------------------------------------------------
function pretarget(spell)
    if((spell.english == 'Phalanx II') and (spell.target.type == 'SELF')) then
        change_spell('phalanx')
    end
    if spell.type == 'WeaponSkill' and player.status == 'Engaged' then
        if spell.english ~="Expiacion" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp >999 then
            if player.tp <3000 then
                cancel_spell()
                add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')        
                return
            elseif player.tp > 2999 then
                cancel_spell()
                add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Expiacion]')
                send_command('input /ws "Expiacion" <t>')                
                return
            end
        end
        if spell.english == "Expiacion" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp < 3000 then
            cancel_spell()
            add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
            return
        end    
    end      
end
--------------------------------------------------------------------------------------------------
-- NAME: Precast.
--------------------------------------------------------------------------------------------------
function precast(spell)
    eq_default_precast(spell)
end

--------------------------------------------------------------------------------------------------
-- NAME: Midcast.
--------------------------------------------------------------------------------------------------
function midcast(spell)
    eq_default_midcast(spell)  
end

--------------------------------------------------------------------------------------------------
-- NAME: Aftercast.
--------------------------------------------------------------------------------------------------
function aftercast(spell)
    eq_default()
    eq_balrahn()
end

--------------------------------------------------------------------------------------------------
-- NAME: Status Change.
--------------------------------------------------------------------------------------------------
function status_change(new, old)
    eq_default()
    eq_balrahn()
end

--------------------------------------------------------------------------------------------------
-- NAME: Self Command.
--------------------------------------------------------------------------------------------------
function self_command(command)
    -- Follow --
    if(command == 'numpad0') then
        send_command('stun')
    end
    
    -- Offense/Defense Toggles --
    if(command == 'numpad1') then toggle_offense() end
    if(command == 'numpad2') then toggle_defense() end
    if(command == 'numpad3') then toggle_swap() end
	if(command == 'numpad5') then toggle_ac() end
	if(command == 'numpad8') then toggle_Auto_AM() end

    -- Macro Bar --
	
		if(command == 'ca1') then send_command('Reaving Wind stnpc')    end
		if(command == 'ca2') then send_command('Feather Tickle stnpc')    end
		if(command == 'ca3') then send_command('Light of Penance')    end
		if(command == 'ca4') then send_command('Silent Storm')    end
 
		if(command == 'shi1') then send_command('Delta Thrust')    end
		if(command == 'shi2') then send_command('Saurian Slide')    end
		if(command == 'shi3') then send_command('Auroral Drape')    end
		if(command == 'shi4') then send_command('Filamented Hold')    end
		if(command == 'shi5') then send_command('Mind Blast')    end
		if(command == 'shi6') then send_command('Light Of Penance')    end
		if(command == 'shi7') then send_command('Retinal Glare')    end
		if(command == 'shi8') then send_command('Actinic Burst')    end
		if(command == 'shi9') then send_command('Jettatura')    end
		if(command == 'shi0') then send_command('Exuviation')    end
		if(command == 'shi-') then send_command('gs equip sets.club')    end
		if(command == 'shi=') then send_command('gs equip sets.sword')    end

        if(command == 'alt1') then send_command('Sudden lunge')    end
        if(command == 'alt2') then send_command('Expiacion')  end
		if(command == 'alt2') then send_command('Judgment')  end
        if(command == 'alt3') then send_command('Requiescat') end
        if(command == 'alt4') then send_command('Barrier Tusk')  end
        if(command == 'alt5') then send_command('Erratic Flutter')    end
        if(command == 'alt6') then send_command('Nat. Meditation')    end
        if(command == 'alt7') then send_command('Battery charge')    end
        if(command == 'alt8') then send_command('Voracious Trunk')    end
		if(command == 'alt8') then send_command('Blank Gaze')    end
		if(command == 'alt8') then send_command('Geist Wall')    end
		if(command == 'alt8') then send_command('Osmosis')    end
        if(command == 'alt9') then send_command('Magic fruit <stpc>')    end
        if(command == 'alt0') then send_command('White Wind')    end
        if(command == 'alt-') then send_command('Chain Affinity')    end
        if(command == 'alt=') then send_command('Efflux')    end
        
  
        if(command == 'std1') then send_command('Savage Blade')      end
		if(command == 'std1') then send_command('Black Halo')      end
        if(command == 'std2') then send_command('Chant du Cygne')     end
		if(command == 'std2') then send_command('Realmrazer')     end
        if(command == 'std3') then send_command('Sanguine Blade') end
        if(command == 'std4') then send_command('Sweeping Gouge')     end
        if(command == 'std5') then send_command('cocoon')     end
        if(command == 'std6') then send_command('Occultation')   end
        if(command == 'std7') then send_command('Tenebral Crush')    end
        if(command == 'std8') then send_command('Glutinous dart')    end
        if(command == 'std9') then send_command('Thrashing assault')    end
        if(command == 'std0') then send_command('Subduction')    end
        if(command == 'std-') then send_command('Burst Affinity')     end
        if(command == 'std=') then send_command('Sheep Song')    end
		if(command == 'std=') then send_command('Dream Flower')    end
        if(command == 'clt-') then send_command('Burst Affinity') end
        if(command == 'clt5') then send_command('Magic Hammer') end
        if(command == 'clt6') then send_command('Diamondhide') end
		if(command == 'clt0') then send_command('Diffusion') end
        
    if(player.sub_job == 'THF') then
        if(command == 'ctl1') then send_command('sneakattack')   end
        if(command == 'ctl2') then send_command('trickattack')   end

    elseif(player.sub_job == 'WAR') then
        if(command == 'ctl1') then send_command('Berserk')   end
        if(command == 'ctl2') then send_command('Warcry') end
        if(command == 'ctl3') then send_command('verticalcleave') end
        
        if(command == 'ctl9') then send_command('Provoke') end
        if(command == 'ctl0') then send_command('Defender') end
    elseif(player.sub_job == 'NIN') then
        if(command == 'ctl2') then send_command('utsusemini')   end
        if(command == 'ctl1') then send_command('utsusemiichi') end

    elseif(player.sub_job == 'DNC') then
        if(command == 'ctl1') then send_command('curingwaltz stpc') end
        if(command == 'ctl2') then send_command('curingwaltz2 stpc') end
        if(command == 'clt3') then send_command('boxstep') end


    elseif(player.sub_job == 'DRG') then
        if(command == 'ctl1') then send_command('ja jump') end
        if(command == 'ctl2') then send_command('highjump') end
        if(command == 'ctl3') then send_command('superjump') end
        
    elseif(player.sub_job == 'RUN') then
    	if(command == 'ctl1') then send_command('Ignis')    end
        if(command == 'ctl2') then send_command('Gelus')  end
        if(command == 'ctl3') then send_command('Flabra') end
        if(command == 'ctl4') then send_command('Tellus')  end
        if(command == 'ctl5') then send_command('Sulpor')    end
        if(command == 'ctl6') then send_command('Unda')    end
        if(command == 'ctl7') then send_command('Lux')    end
        if(command == 'ctl8') then send_command('Tenebrae')    end
		if(command == 'ctl9') then send_command('Vallation')    end
		if(command == 'ctl0') then send_command('Pflug')    end
		
			elseif(player.sub_job == 'DRK') then
        if(command == 'ctl1') then send_command('lastresort')   end
        if(command == 'ctl2') then send_command('weaponbash') end
        if(command == 'ctl3') then send_command('souleater') end
		if(command == 'ctl4') then send_command('stun') end
		
					elseif(player.sub_job == 'PLD') then
        if(command == 'ctl1') then send_command('Sentinel')   end
        if(command == 'ctl2') then send_command('flash') end
        if(command == 'ctl3') then send_command('exuviation') end
		if(command == 'ctl4') then send_command('fantod') end
		if(command == 'ctl8') then send_command('actinicburst') end
		if(command == 'ctl9') then send_command('temporalshift') end
		
		

        
        
     elseif(player.sub_job == 'SAM') then
		if(command == 'ctl1') then send_command('sekkanoki') end
        if(command == 'ctl3') then send_command('meditate') end
        if(command == 'ctl5') then send_command('hasso') end
        if(command == 'ctl6') then send_command('seigan') end
        if(command == 'ctl7') then send_command('thirdeye') end   
        
end
end