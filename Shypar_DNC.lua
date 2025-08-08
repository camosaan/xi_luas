function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} -- 3 Levels Of Accuracy Sets For TP/WS/Hybrid. Default ACC Set Is LowACC. The First TP Set Of Your Main Weapon Is LowACC. Add More ACC Sets If Needed Then Create Your New ACC Below --
	IdleIndex = 1
	IdleArray = {"Movement","Regen"} -- Default Idle Set Is Movement --
	Armor = 'None'
	Skillchain = false
	Auto_AM = 'OFF'
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --

	sc_map = {SC1="Exenterator", SC2="FeatherStep", SC3="HasteSamba"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --
	

	sets.Idle = {
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Horos Casaque +3",
		hands="Macu. Bangles +1",
		legs={ name="Horos Tights +3", augments={'Enhances "Saber Dance" effect',}},
		feet={ name="Horos T. Shoes +3", augments={'Enhances "Closed Position" effect',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Damage taken-5%',}},
			}
		
	-- Idle/Town Sets --
	sets.Idle.Regen = {
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Horos Casaque +3",
		hands="Macu. Bangles +1",
		legs={ name="Horos Tights +3", augments={'Enhances "Saber Dance" effect',}},
		feet={ name="Horos T. Shoes +3", augments={'Enhances "Closed Position" effect',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Damage taken-5%',}},
			}
	sets.Idle.Movement = set_combine(sets.Idle.Regen,{
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Horos Casaque +3",
		hands="Macu. Bangles +1",
		legs={ name="Horos Tights +3", augments={'Enhances "Saber Dance" effect',}},
		feet={ name="Horos T. Shoes +3", augments={'Enhances "Closed Position" effect',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Damage taken-5%',}},
			})

	-- Normal TP Sets --
	sets.TP = {
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			}
			
	sets.TP.LowACC = {
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			}			
			
	sets.TP.MidACC = set_combine(sets.TP,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})
			
	sets.TP.HighACC = set_combine(sets.TP.MidACC,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})

	-- Normal TP Sets (AM up) --
	sets.TP.AM3 = {
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			}
			
	sets.TP.LowACC.AM3 = set_combine(sets.TP.AM3,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})		
		
	sets.TP.MidACC.AM3 = set_combine(sets.TP.LowACC.AM3,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})
		
	sets.TP.HighACC.AM3 = set_combine(sets.TP.MidACC.AM3,{ammo="Ginsen",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})
	
	-- March x2 + (Haste or Samba) --
	-- March + Haste + Samba --
	-- (Embrava or Geo Haste) + (March or Haste or Samba) --
	sets.TP.MidHaste = {ammo="Ginsen",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			}
		
	sets.TP.MidACC.MidHaste = set_combine(sets.TP.MidHaste,{})
	sets.TP.HighACC.MidHaste = set_combine(sets.TP.MidACC.MidHaste,{})
	
	--AM
	-- March x2 + (Haste or Samba) --
	-- March + Haste + Samba --
	-- (Embrava or Geo Haste) + (March or Haste or Samba) --
	sets.TP.MidHaste.AM3 = {ammo="Ginsen",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			}

	sets.TP.LowACC.MidHaste.AM3 = set_combine(sets.TP.MidHaste.AM3,{
		ammo="Ginsen",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})	
			
	sets.TP.MidACC.MidHaste.AM3 = set_combine(sets.TP.MidACC.MidHaste,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})
		
	sets.TP.HighACC.MidHaste.AM3 = set_combine(sets.TP.MidACC.MidHaste,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})	

	-- March x2 + Haste + Samba --
	-- Embrava + (March or Haste) + Samba --
	-- Geo Haste + (March or Haste or Embrava) + Samba --
	-- Max Haste: Can Drop All DW Gear --
	sets.TP.MaxHaste = {ammo="Ginsen",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body={ name="Adhemar Jacket +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			}
		
	sets.TP.MidACC.MaxHaste = set_combine(sets.TP.MaxHaste,{})
	sets.TP.HighACC.MaxHaste = set_combine(sets.TP.MidACC.MaxHaste,{})
	
	--AM
	-- March x2 + Haste + Samba --
	-- Embrava + (March or Haste) + Samba --
	-- Geo Haste + (March or Haste or Embrava) + Samba --
	-- Max Haste: Can Drop All DW Gear --
	sets.TP.MaxHaste.AM3 = {ammo="Ginsen",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
		}
	sets.TP.MidACC.MaxHaste.AM3 = set_combine(sets.TP.MaxHaste,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})
		
	sets.TP.HighACC.MaxHaste.AM3 = set_combine(sets.TP.MidACC.MaxHaste,{
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Malignance Tabard",
		hands={ name="Adhemar Wrist. +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		legs="Volte Tights",
		feet="Volte Spats",
		neck="Lissome Necklace",
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back="Moonbeam Cape",
			})	

	-- Saber Dance TP Set --
	sets.TP['Saber Dance'] = {
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Malignance Tights",
		feet={ name="Horos T. Shoes +3", augments={'Enhances "Closed Position" effect',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Damage taken-5%',}}
			}
		
	-- Am w/ Saber Dance
	sets.TP['Saber Dance'].AM3 = {
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Malignance Tights",
		feet={ name="Horos T. Shoes +3", augments={'Enhances "Closed Position" effect',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist="Windbuffet Belt +1",
		left_ear="Telos Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Damage taken-5%',}}
			}		
		
	-- Climactic Flourish TP Set --
	sets.TP['Climactic Flourish'] = {
		head="Maculele Tiara +1",
		body="Meghanada Cuirie +2",
		}
		
	sets.TP['Striking Flourish'] = {
		body="Maculele Casaque +1"
		}
	
	-- PDT/MDT Sets --
	sets.PDT = {
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Malignance Tights",
		feet="Malignance Boots",
		neck="Loricate Torque +1",
		waist="Windbuffet Belt +1",
		left_ear="Sherida Earring",
		right_ear="Brutal Earring",
		left_ring="Epona's Ring",
		right_ring="Defending Ring",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10','Damage taken-5%',}},
		}

	sets.MDT = set_combine(sets.PDT,{})

	-- Hybrid/Evasion Sets --
	sets.TP.Hybrid = set_combine(sets.PDT,{
		ammo="Ginsen",
		head="Malignance Chapeau",
		body="Malignance Tabard",
		hands="Malignance Gloves",
		legs="Malignance Tights",
		feet="Malignance Boots",
		neck="Etoile Gorget +2",
		waist="Windbuffet Belt +1",
		left_ear="Sherida Earring",
		right_ear="Brutal Earring",
		left_ring="Epona's Ring",
		right_ring="Gere Ring",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Dbl.Atk."+10','Damage taken-5%',}},
	})
	sets.TP.Hybrid.MidACC = set_combine(sets.TP.Hybrid,{})
	sets.TP.Hybrid.HighACC = set_combine(sets.TP.Hybrid.MidACC,{})

	sets.Evasion = set_combine(sets.PDT,{})

	-- WS Base Set --
	sets.WS = {
		ammo="Ginsen",
		head={ name="Herculean Helm", augments={'Weapon skill damage +3%','Accuracy+14','Attack+12',}},
		body={ name="Herculean Vest", augments={'Attack+8','Weapon skill damage +4%','INT+3',}},
		hands={ name="Herculean Gloves", augments={'Pet: STR+2','Magic dmg. taken -5%','Weapon skill damage +8%','Accuracy+19 Attack+19','Mag. Acc.+1 "Mag.Atk.Bns."+1',}},
		legs={ name="Horos Tights +3", augments={'Enhances "Saber Dance" effect',}},
		feet={ name="Herculean Boots", augments={'Weapon skill damage +4%','STR+10','Accuracy+10','Attack+7',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Sherida Earring",
		right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		left_ring="Ilabrat Ring",
		right_ring="Regal Ring",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
		}

	-- WS Sets --
	sets.WS.Exenterator = {ammo="Aurgelmir Orb +1",
		head={ name="Herculean Helm", augments={'Attack+9','Weapon skill damage +5%','STR+7','Accuracy+10',}},
		body={ name="Herculean Vest", augments={'Weapon skill damage +4%','STR+7','Accuracy+11',}},
		hands="Meg. Gloves +2",
		legs="Meg. Chausses +2",
		feet="Mummu Gamash. +2",
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Brutal Earring",
		left_ring="Regal Ring",
		right_ring="Ilabrat Ring",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}}
	sets.WS.Exenterator.MidACC = set_combine(sets.WS.Exenterator,{})
	sets.WS.Exenterator.HighACC = set_combine(sets.WS.Exenterator.MidACC,{})

	sets.WS["Pyrrhic Kleos"] = {  
		ammo="Ginsen",
		head="Gleti's Mask",
		body="Gleti's Cuirass",
		hands="Gleti's Gauntlets",
		legs="Gleti's Breeches",
		feet={ name="Lustra. Leggings +1", augments={'Attack+20','STR+8','"Dbl.Atk."+3',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Sherida Earring",
		right_ear="Mache Earring +1",
		left_ring="Gere Ring",
		right_ring="Regal Ring",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','	"Dbl.Atk."+10','Damage taken-5%',}},
	}
	sets.WS["Pyrrhic Kleos"].MidACC = set_combine(sets.WS["Pyrrhic Kleos"],{})
	sets.WS["Pyrrhic Kleos"].HighACC = set_combine(sets.WS["Pyrrhic Kleos"].MidACC,{})

	sets.WS["Rudra's Storm"] = {
		    ammo="Ginsen",
			head={ name="Herculean Helm", augments={'Weapon skill damage +3%','Accuracy+14','Attack+12',}},
			body={ name="Herculean Vest", augments={'Attack+8','Weapon skill damage +4%','INT+3',}},
			hands={ name="Herculean Gloves", augments={'Pet: STR+2','Magic dmg. taken -5%','Weapon skill damage +8%','Accuracy+19 Attack+19','Mag. Acc.+1 "Mag.Atk.Bns."+1',}},
			legs={ name="Horos Tights +3", augments={'Enhances "Saber Dance" effect',}},
			feet={ name="Herculean Boots", augments={'Weapon skill damage +4%','STR+10','Accuracy+10','Attack+7',}},
			neck={ name="Etoile Gorget +2", augments={'Path: A',}},
			waist={ name="Sailfi Belt +1", augments={'Path: A',}},
			left_ear="Sherida Earring",
			right_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
			left_ring="Karieyh Ring",
			right_ring="Regal Ring",
			back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Weapon skill damage +10%',}},
	}
	sets.WS["Rudra's Storm"].MidACC = set_combine(sets.WS["Rudra's Storm"],{})
	sets.WS["Rudra's Storm"].HighACC = set_combine(sets.WS["Rudra's Storm"].MidACC,{})
	
	sets.WS["Shark Bite"] = {}
	sets.WS["Shark Bite"].MidACC = set_combine(sets.WS["Shark Bite"],{})
	sets.WS["Shark Bite"].HighACC = set_combine(sets.WS["Shark Bite"].MidACC,{})	
	
	sets.WS["Savage Blade"] = {}
	sets.WS["Savage Blade"].MidACC = set_combine(sets.WS["Savage Blade"],{})
	sets.WS["Savage Blade"].HighACC = set_combine(sets.WS["Savage Blade"].MidACC,{})	

	sets.WS.Evisceration = {
		ammo="Aurgelmir Orb +1",
		head={ name="Adhemar Bonnet +1", augments={'DEX+12','AGI+12','Accuracy+20',}},
		body="Meg. Cuirie +2",
		hands="Mummu Wrists +2",
		legs={ name="Lustr. Subligar +1", augments={'Accuracy+20','DEX+8','Crit. hit rate+3%',}},
		feet="Mummu Gamash. +2",
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Mache Earring +1",
		right_ear="Brutal Earring",
		left_ring="Gere Ring",
		right_ring="Ilabrat Ring",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},}
	sets.WS.Evisceration.MidACC = set_combine(sets.WS.Evisceration,{})
	sets.WS.Evisceration.HighACC = set_combine(sets.WS.Evisceration.MidACC,{})

	-- JA Sets --
	sets.JA = {}
	sets.JA.Trance = {head="Horos Tiara +1"}
	sets.JA['No Foot Rise'] = {body="Horos Casaque +3"}

	-- Jig Set --
	sets.Jig = {legs="Horos Tights +3",feet="Maxixi Toe shoes +2"}

	-- Step Base Set --
	sets.Step = {
		ammo="Ginsen",
		head="Maxixi Tiara +2",
		body="Mummu Jacket +2",
		hands="Maxixi Bangles +2",
		legs={ name="Horos Tights +3", augments={'Enhances "Saber Dance" effect',}},
		feet={ name="Horos T. Shoes +3", augments={'Enhances "Closed Position" effect',}},
		neck={ name="Etoile Gorget +2", augments={'Path: A',}},
		waist="Kentarch Belt +1",
		left_ear="Sherida Earring",
		right_ear="Mache Earring +1",
		left_ring="Chirich Ring +1",
		right_ring="Regal Ring",
		back={ name="Senuna's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','"Store TP"+10','Damage taken-5%',}},
	}
	sets.Step['Feather Step'] = set_combine(sets.Step,{feet="Macu. Toeshoes +1"})

	-- Samba Set --
	sets.Samba = {head="Maxixi Tiara +2"}

	-- Flourish Base Set --
	sets.Flourish = {}
	sets.Flourish['Reverse Flourish'] = set_combine(sets.Flourish,{hands="Macu. Bangles +1",back="Toetapper Mantle"})
	sets.Flourish['Climactic Flourish'] = {head="Maculele Tiara +1"}
	sets.Flourish['Striking Flourish'] = set_combine(sets.Flourish,{body="Macu. Casaque +1"})
	sets.Flourish['Violent Flourish'] = set_combine(sets.Flourish)
	sets.Flourish['Desperate Flourish'] = set_combine(sets.Flourish)
	sets.Flourish['Wild Flourish'] = set_combine(sets.Flourish)

	sets.Skillchain = {hands="Macu. Bangles +1"}

	-- Waltz Set --
	sets.Waltz = {
	ammo="Yamarang",
    head="Maxixi Tiara +2",
    body="Maxixi Casaque +2",
    hands="Maxixi Bangles +2",
    legs="Dashing Subligar",
    feet="Maxixi Toe shoes +2",
    neck={ name="Etoile Gorget +2", augments={'Path: A',}},
    waist={ name="Sailfi Belt +1", augments={'Path: A',}},
    left_ear="Sherida Earring",
    right_ear="Mache Earring +1",
    left_ring="Chirich Ring +1",
    right_ring="Regal Ring",
    back="Toetapper Matle",
	}

	sets.Precast = {}
	-- Fastcast Set --
	sets.Precast.FastCast = {}
	-- Utsusemi Precast Set --
	sets.Precast.Utsusemi = set_combine(sets.Precast.FastCast,{neck="Magoraga Beads"})

	sets.Midcast = {}
	-- Magic Haste Set --
	sets.Midcast.Haste = set_combine(sets.PDT,{})
end

function pretarget(spell, action)
   -- if spell.action_type == 'Ability' and spell.type ~= "WeaponSkill" then
		--if spell and (windower.ffxi.get_ability_recasts()[spell.recast_id] < 1) then
		--	cancel_spell()
		--	add_to_chat(123, spell.name..' Canceled: [ On timer! ]')
		--	return
	--	end	
	--end
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')

    end		
	if spell.english == "Berserk" and buffactive.Berserk then
		cancel_spell()
		send_command('Aggressor')
	end
	if spell.type == "WeaponSkill" and spell.target.distance > target_distance and player.status == 'Engaged' then -- Cancel WS If You Are Out Of Range --
		cancel_spell()
		add_to_chat(123, spell.name..' Canceled: [Out of Range]')
		return
	end
-- Mythic Auto-AM controls
	if player.equipment.main == "Terpsichore" then
		if spell.english ~="Pyrrhic Kleos" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp >999 then
			if player.tp <3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')
				return
			elseif player.tp > 2999 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Pyrrhic Kleos]')
				send_command('input /ws "Pyrrhic Kleos" <t>')				
				return
			end
		elseif spell.english == "Pyrrhic Kleos" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp < 3000 then
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
		return
		end	
	end
end

function precast(spell, action)
	if spell.type == "WeaponSkill" then
			equipSet = sets.WS
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
			if Skillchain then
				equipSet = set_combine(equipSet,sets.Skillchain)
			end
			if buffactive['Climactic Flourish'] then
				equipSet = set_combine(equipSet,sets.TP['Climactic Flourish'])
			end		
			if buffactive['Striking Flourish'] then
				equipSet = set_combine(equipSet,sets.TP['Striking Flourish'])
			end					
			if buffactive['Reive Mark'] then -- Equip Ygnas's Resolve +1 During Reive --
				equipSet = set_combine(equipSet,{neck="Ygnas's Resolve +1"})
			end
			equip(equipSet)
			
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
			if spell.english == 'Trance' and buffactive['Saber Dance'] then
				cast_delay(0.2)
				send_command('cancel Saber Dance')
			end
			equip(sets.JA[spell.english])
		end
	elseif spell.action_type == 'Magic' then
		if spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ni' then
				if buffactive['Copy Image (3)'] then
					cancel_spell()
					add_to_chat(123, spell.name .. ' Canceled: [3 Images]')
					return
				else
					equip(sets.Precast.Utsusemi)
				end
			else
				equip(sets.Precast.Utsusemi)
			end
		else
			equip(sets.Precast.FastCast)
		end
	elseif spell.type == "Step" then
		if not buffactive.Presto then
			if not buffactive['Finishing Move (8+)'] then
				add_to_chat(158,'Current Step: ['..spell.english..']')
				cancel_spell()
				add_to_chat(158,'No Presto Up - Popping Presto!')
				send_command('Presto;wait 2;//'..spell.name)
			else
				add_to_chat(123,'Skipping Presto.')
			end
		elseif sets.Step[spell.english] then
			equip(sets.Step[spell.english])
		else
			equip(sets.Step)
		end
	elseif spell.type == "Waltz" then
		if buffactive['Saber Dance'] then
			cast_delay(0.2)
			send_command('cancel Saber Dance')
		end
		equip(sets.Waltz)
	elseif spell.type == "Jig" then
		if spell.english == 'Spectral Jig' and buffactive.Sneak then
			cast_delay(0.2)
			send_command('cancel Sneak')
		end
		equip(sets.Jig)
	elseif spell.type == 'Samba' then
		if buffactive['Fan Dance'] then
			cast_delay(0.2)
			send_command('cancel Fan Dance')
		end
		equip(sets.Samba)
	elseif spell.type:endswith('Flourish') then
		if sets.Flourish[spell.english] then
			equip(sets.Flourish[spell.english])
		end
	end
end

function midcast(spell, action)
	if spell.action_type == 'Magic' then
		if spell.english:startswith('Utsusemi') then
			if spell.english == 'Utsusemi: Ichi' and (buffactive['Copy Image'] or buffactive['Copy Image (2)'] or buffactive['Copy Image (3)']) then
				send_command('@wait 1.7;cancel Copy Image*')
			end
			equip(sets.Midcast.Haste)
		elseif spell.english == 'Monomi: Ichi' then
			if buffactive['Sneak'] then
				send_command('@wait 1.7;cancel sneak')
			end
			equip(sets.Midcast.Haste)
		else
			equip(sets.Midcast.Haste)
		end
	end
end

function aftercast(spell, action)
	if spell.english == "Wild Flourish" and not spell.interrupted then
		Skillchain = true
		send_command('wait 7;gs c clear Skillchain')
	elseif spell.type == "WeaponSkill" and not spell.interrupted then
		Skillchain = not Skillchain
		send_command('wait 0.2;gs c TP;wait 7;gs c clear Skillchain')
	else
		status_change(player.status)
	end
	if spell.english == 'Haste Samba' then
		timer_haste_samba()
	end
	status_change(player.status)
end

function status_change(new,old)
	if Armor == 'PDT' then
		equip(sets.PDT)
	elseif Armor == 'MDT' then
		equip(sets.MDT)
	elseif Armor == 'EVA' then
		equip(sets.Evasion)
	elseif new == 'Engaged' then
		equipSet = sets.TP
		if Armor == 'Hybrid' and equipSet["Hybrid"] then
			equipSet = equipSet["Hybrid"]
		end
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if (buffactive.Embrava and (buffactive.March or buffactive.Haste) and buffactive['Haste Samba']) or (buffactive.March == 2 and buffactive.Haste and buffactive['Haste Samba']) or (buffactive[580] and (buffactive.March or buffactive.Haste or buffactive.Embrava) and buffactive['Haste Samba']) and equipSet["MaxHaste"] then
			equipSet = equipSet["MaxHaste"]
		end
		if ((buffactive.Embrava or buffactive[580]) and (buffactive.March or buffactive.Haste or buffactive['Haste Samba'])) or (buffactive.March == 1 and buffactive.Haste and buffactive['Haste Samba']) or (buffactive.March == 2 and (buffactive.Haste or buffactive['Haste Samba'])) and equipSet["MidHaste"] then
			equipSet = equipSet["MidHaste"]
		end
		if buffactive["Protect"] and equipSet["AM3"] then
			equipSet = equipSet["AM3"]
		end	
--		if buffactive["Aftermath: Lv.3"] and equipSet["AM3"] then
--			equipSet = equipSet["AM3"]
--		end			
		if buffactive['Saber Dance'] then
			equipSet = set_combine(equipSet,sets.TP['Saber Dance'])
		end		
		equip(equipSet)
	else
		equipSet = sets.Idle
		if equipSet[IdleArray[IdleIndex]] then
			equipSet = equipSet[IdleArray[IdleIndex]]
		end
		if buffactive['Reive Mark'] then -- Equip Ygnas's Resolve +1 During Reive --
			equipSet = set_combine(equipSet,{neck="Ygnas's Resolve +1"})
		end
		if world.area:endswith('Adoulin') then
			equipSet = set_combine(equipSet,{body="Councilor's Garb"})
		end
		equip(equipSet)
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
	elseif buff == 'haste samba' and not gain then
		send_command('timers delete "Haste Samba"')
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
	if command == 'C1' then -- Accuracy Level Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		status_change(player.status)
		add_to_chat(158,'Accuracy Level: ' .. AccArray[AccIndex])
	elseif command == 'C5' then -- Auto Update Gear Toggle --
		status_change(player.status)
		add_to_chat(158,'Auto Update Gear')
	elseif command == 'C2' then -- Hybrid Toggle --
		if Armor == 'Hybrid' then
			Armor = 'None'
			add_to_chat(123,'Hybrid Set: [Unlocked]')
		else
			Armor = 'Hybrid'
			add_to_chat(158,'Hybrid Set: '..AccArray[AccIndex])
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
	elseif command == 'autoam' then -- AM Toggle --
		if Auto_AM == 'ON' then
			Auto_AM = 'OFF'
			add_to_chat(123,'Auto-AM : [Disabled]')
		else
			Auto_AM = 'ON'
			add_to_chat(158,'Auto-AM: [Enabled]')
		end
		status_change(player.status)		
	elseif command == 'C15' then -- MDT Toggle --
		if Armor == 'MDT' then
			Armor = 'None'
			add_to_chat(123,'MDT Set: [Unlocked]')
		else
			Armor = 'MDT'
			add_to_chat(158,'MDT Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'C3' then -- Evasion Toggle --
		if Armor == 'EVA' then
			Armor = 'None'
			add_to_chat(123,'Evasion Set: [Unlocked]')
		else
			Armor = 'EVA'
			add_to_chat(158,'Evasion Set: [Locked]')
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
		status_change(player.status)
		add_to_chat(158,'Idle Set: ' .. IdleArray[IdleIndex])
	elseif command == 'TP' then
		add_to_chat(158,'TP Return: ['..tostring(player.tp)..']')
	elseif command:match('^SC%d$') then
		send_command('//' .. sc_map[command])
	end
end


function timer_haste_samba()
	local duration = 90

	if player.main_job == 'DNC' then
		if player.equipment.head == "Dancer's Tiara" or player.equipment.head == "Dancer's Tiara +1" then
			duration = duration + 30
		elseif player.equipment.head == 'Maxixi Tiara' then
			duration = duration + 40
		elseif player.equipment.head == 'Maxixi Tiara +2' then
			duration = duration + 45
		end

		if buffactive['Saber Dance'] then
			local merits = player.merits.saber_dance
			if merits > 1 then
				local extend = (merits - 1) * 5
				duration = math.floor(duration + (duration * extend / 100))
			end
		end
	end

	send_command('timers create "Haste Samba" '..tostring(duration)..' down abilities/00216.png')
end

-- function refine_waltz(spell,action)
	-- if spell.type ~= 'Waltz' then
		-- return
	-- end

	-- if spell.name == "Healing Waltz" or spell.name == "Divine Waltz" or spell.name == "Divine Waltz II" then
		-- return
	-- end

	-- local newWaltz = spell.english
	-- local waltzID

	-- local missingHP

	-- if spell.target.type == "SELF" then
		-- missingHP = player.max_hp - player.hp
	-- elseif spell.target.isallymember then
		-- local target = find_player_in_alliance(spell.target.name)
		-- local est_max_hp = target.hp / (target.hpp/100)
		-- missingHP = math.floor(est_max_hp - target.hp)
	-- end

	-- if missingHP ~= nil then
		-- if player.main_job == 'DNC' then
			-- if missingHP < 40 and spell.target.name == player.name then
				-- add_to_chat(123,'Full HP!')
				-- cancel_spell()
				-- return
			-- elseif missingHP < 200 then
				-- newWaltz = 'Curing Waltz'
				-- waltzID = 190
			-- elseif missingHP < 600 then
				-- newWaltz = 'Curing Waltz II'
				-- waltzID = 191
			-- elseif missingHP < 1100 then
				-- newWaltz = 'Curing Waltz III'
				-- waltzID = 192
			-- elseif missingHP < 1500 then
				-- newWaltz = 'Curing Waltz IV'
				-- waltzID = 193
			-- else
				-- newWaltz = 'Curing Waltz V'
				-- waltzID = 311
			-- end
		-- else
			-- return
		-- end
	-- end

	-- local waltzTPCost = {['Curing Waltz'] = 20, ['Curing Waltz II'] = 35, ['Curing Waltz III'] = 50, ['Curing Waltz IV'] = 65, ['Curing Waltz V'] = 80}
	-- local tpCost = waltzTPCost[newWaltz]

	-- local downgrade

	-- if player.tp < tpCost and not buffactive.trance then

		-- if player.tp < 20 then
			-- add_to_chat(123, 'Insufficient TP ['..tostring(player.tp)..']. Cancelling.')
			-- cancel_spell()
			-- return
		-- elseif player.tp < 35 then
			-- newWaltz = 'Curing Waltz'
		-- elseif player.tp < 50 then
			-- newWaltz = 'Curing Waltz II'
		-- elseif player.tp < 65 then
			-- newWaltz = 'Curing Waltz III'
		-- elseif player.tp < 80 then
			-- newWaltz = 'Curing Waltz IV'
		-- end

		-- downgrade = 'Insufficient TP ['..tostring(player.tp)..']. Downgrading to '..newWaltz..'.'
	-- end

	-- if newWaltz ~= spell.english then
		-- send_command('@input /ja "'..newWaltz..'" '..tostring(spell.target.raw))
		-- if downgrade then
			-- add_to_chat(158, downgrade)
		-- end
		-- cancel_spell()
		-- return
	-- end

	-- if missingHP > 0 then
		-- add_to_chat(158,'Trying to cure '..tostring(missingHP)..' HP using '..newWaltz..'.')
	-- end
-- end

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

function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WAR' then
		set_macro_page(1, 20)
	elseif player.sub_job == 'NIN' then
		set_macro_page(2, 20)
	elseif player.sub_job == 'SAM' then
		set_macro_page(3, 20)
	else
		set_macro_page(1, 20)
	end
end