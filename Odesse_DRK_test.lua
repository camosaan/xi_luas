	function get_sets()
	AccIndex = 1
	AccArray = {"LowACC","MidACC","HighACC"} 
	WeaponIndex = 1
	WeaponArray = {"Caladbolg","Apocalypse","dw","Liberator","Anguta","TwoHand","Redemption"} 
	IdleIndex = 1
	IdleArray = {"Movement","Regen","Refresh"} -- Default Idle Set Is Movement --
	Armor = 'None'
	Twilight = 'None'
	Attack = 'OFF' -- Set Default WS Attack Set ON or OFF Here --
	Defense = 'OFF' -- Set Default WS Defense Set ON or OFF Here --
	Rancor = 'OFF' -- Set Default Rancor ON or OFF Here --
	Samurai_Roll = 'ON' -- Set Default SAM Roll ON or OFF Here --
	SubtleBlow = 'OFF' -- Set Default SubtleBlow ON or OFF Here --	
	Third_Eye = 'ON' -- Set Default Third Eye Set ON or OFF Here --
	HP = 'OFF' -- Set Default HP Set ON or OFF Here --
	MEVA = 'OFF' -- Set Default MEVA mode ON or OFF Here --	
	Auto_AM = 'OFF' -- Set Default for Auto-AM control --	
	Terror_Mode = 'OFF' -- Set Default for Auto-AM control --		
	target_distance = 5 -- Set Default Distance Here --
	select_default_macro_book() -- Change Default Macro Book At The End --
	Elemental_WS_List = S{
            'Shadow of Death',
			'Freezbite'} 

-- SAMPLE KEYBIND --
-- The following binds Ctrl+B to Blade Bash
-- send_command('bind ^b input /ja "Blade Bash" <t>')
-- The following binds F9 to your accuracy toggle (from the TOGGLE INDEX)
-- send_command('bind f9 gs c acc')                         
	
--||||||||||||||||||||||||||||||||||--
--********** CUSTOM BINDS **********--
--||||||||||||||||||||||||||||||||||--	
	
    -- Keybind Swaps --
	send_command('wait 6;input /lockstyleset 39')
	send_command('bind f10 gs c acc') -- ACC toggle
	send_command('bind ] gs c autoam') -- Auto-AM Toggle
	send_command('bind f9 gs c weap') -- Weapon Toggle
	send_command('bind [ gs c stylelock') -- Auto Lockstyle Update
	send_command('bind f11 gs c hybrid') -- Hybrid
	send_command('bind f12 gs c meva') -- Meva
	send_command('bind f7 gs c subtle') -- SB
	send_command('bind ; gs c idle') -- Idle
	send_command('bind end gs c attmode') -- attmode
	send_command('bind end gs c defmode') -- defmode
	
	--organizer addon
	include('organizer-lib')
	
	
--|||||||||||||||||||||||||||||||||||||||||--
--********** ELEMENTAL MISC BITS **********--
--|||||||||||||||||||||||||||||||||||||||||--	
	
	-- Gavialis Helm --
	elements = {}
	elements.equip = {head="Gavialis Helm"}
	elements.Resolution = S{"Lightning","Wind","Earth"}
	elements.Entropy = S{"Dark","Water","Earth"}
	elements.Catastrophe = S{"Dark","Earth"}
	elements.Insurgency = S{"Light","Dark","Fire"}
	
	   -- Elemental Obi --
    sets.Obi = {}
    sets.Obi.Lightning = {waist="Hachirin-no-Obi"}
    sets.Obi.Water = {waist="Hachirin-no-Obi"}
    sets.Obi.Fire = {waist="Hachirin-no-Obi"}
    sets.Obi.Ice = {waist="Hachirin-no-Obi"}
    sets.Obi.Wind = {waist="Hachirin-no-Obi"}
    sets.Obi.Earth = {waist="Hachirin-no-Obi"}
    sets.Obi.Light = {waist="Korin Obi"}
    sets.Obi.Dark = {waist="Anrin Obi"}    

	sc_map = {SC1="Entropy", SC2="Insurgency", SC3="LastResort"} -- 3 Additional Binds. Can Change Whatever JA/WS/Spells You Like Here. Remember Not To Use Spaces. --
    
--|||||||||||||||||||||||||||||||--
--********** IDLE SETS **********--
--|||||||||||||||||||||||||||||||--		
	
	sets.Idle = {
		ammo="Staunch Tathlum +1",
		head="Hjarrandi Helm", --need
		body="Sacro Breastplate", --need
		hands="Sakpata's Gauntlets",
		legs="Carmine Cuisses +1",
		feet="Sakpata's Leggings",
		neck="Bathy Choker +1", --need
		waist="Flume Belt +1",
		left_ear="Odnowa Earring +1",
		right_ear="Infused Earring", --need
		left_ring="Chirich Ring +1", --need
		right_ring="Chirich Ring +1",
		back="Moonlight Cape",
			}
		
	-- Regen Set --
	sets.Idle.Regen = {
		ammo="Staunch Tathlum +1",
		head="Hjarrandi Helm", --need
		body="Sacro Breastplate", --need
		hands="Sakpata's Gauntlets",
		legs="Carmine Cuisses +1",
		feet="Sakpata's Leggings",
		neck="Bathy Choker +1", --need
		waist="Flume Belt +1",
		left_ear="Odnowa Earring +1",
		right_ear="Infused Earring", --need
		left_ring="Chirich Ring +1", --need
		right_ring="Chirich Ring +1",
		back="Moonlight Cape",
			}
			
	sets.Idle.Regen.Liberator = set_combine(sets.Idle.Regen,{
			main="Liberator",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Liberator.SAM = set_combine(sets.Idle.Regen,{
			main="Liberator",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Caladbolg = set_combine(sets.Idle.Regen,{
			main="Caladbolg",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Caladbolg.SAM = set_combine(sets.Idle.Regen,{
			main="Caladbolg",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Apocalypse = set_combine(sets.Idle.Regen,{
			main="Apocalypse",
			sub="Utu Grip"})
			
    sets.Idle.Regen.Apocalypse.SAM = set_combine(sets.Idle.Regen,{
			main="Apocalypse",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Anguta = set_combine(sets.Idle.Regen,{
			main="Anguta",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Anguta.SAM = set_combine(sets.Idle.Regen,{
			main="Anguta",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Redemption = set_combine(sets.Idle.Regen,{
			main="Redemption",
			sub="Utu Grip"})
			
	sets.Idle.Regen.Redemption.SAM = set_combine(sets.Idle.Regen,{
			main="Redemption",
			sub="Utu Grip"})

    sets.Idle.Regen.dw = set_combine(sets.Idle.Regen,{})
	
	sets.Idle.Regen.dw.SAM = set_combine(sets.Idle.Regen,{})
			
	-- Movement Sets --
	sets.Idle.Movement = set_combine(sets.Idle.Regen,{
			legs="Carmine Cuisses +1"})
			
	sets.Idle.Movement.Liberator = set_combine(sets.Idle.Movement,{
			main="Liberator",
			sub="Utu Grip"})
			
	sets.Idle.Movement.Liberator.SAM = set_combine(sets.Idle.Movement,{
			main="Liberator",
			sub="Utu Grip"})
			
	sets.Idle.Movement.Caladbolg = set_combine(sets.Idle.Movement,{
			main="Caladbolg",
			sub="Utu Grip"
				})
			
	sets.Idle.Movement.Caladbolg.SAM = set_combine(sets.Idle.Movement,{
			main="Caladbolg",
			sub="Utu Grip"
				})
			
	sets.Idle.Movement.Apocalypse = set_combine(sets.Idle.Movement,{
			main="Apocalypse",
			sub="Utu Grip"
				})
				
	sets.Idle.Movement.Apocalypse.SAM = set_combine(sets.Idle.Movement,{
			main="Apocalypse",
			sub="Utu Grip"
				})
				
	sets.Idle.Movement.Anguta = set_combine(sets.Idle.Regen,{
			main="Anguta",
			sub="Utu Grip"
				})	
			
	sets.Idle.Movement.Anguta.SAM = set_combine(sets.Idle.Regen,{
			main="Anguta",
			sub="Utu Grip"
				})
				
	sets.Idle.Movement.Redemption = set_combine(sets.Idle.Regen,{
			main="Redemption",
			sub="Utu Grip"
				})	
			
	sets.Idle.Movement.Redemption.SAM = set_combine(sets.Idle.Regen,{
			main="Redemption",
			sub="Utu Grip"
				})

	-- Refresh Sets --
	sets.Idle.Refresh = set_combine(sets.Idle.Regen,{body="Lugra Cloak +1",left_ring="Stikini Ring +1",right_ring="Stikini Ring +1",})
	
	sets.Idle.Refresh.Liberator = set_combine(sets.Idle.Refresh,{
			main="Liberator",
			sub="Utu Grip"
				})
				
	sets.Idle.Refresh.Liberator.SAM = set_combine(sets.Idle.Refresh,{
			main="Liberator",
			sub="Utu Grip"
				})
				
	sets.Idle.Refresh.Caladbolg = set_combine(sets.Idle.Refresh,{
			main="Caladbolg",
			sub="Utu Grip"
				})
				
	sets.Idle.Refresh.Caladbolg.SAM = set_combine(sets.Idle.Refresh,{
			main="Caladbolg",
			sub="Utu Grip"
				})
				
	sets.Idle.Refresh.Apocalypse = set_combine(sets.Idle.Refresh,{
			main="Apocalypse",
			sub="Utu Grip"
				})
				
	sets.Idle.Refresh.Apocalypse.SAM = set_combine(sets.Idle.Refresh,{
			main="Apocalypse",
			sub="Utu Grip"
				})
				
	sets.Idle.Refresh.Anguta = set_combine(sets.Idle.Regen,{
			main="Anguta",
			sub="Utu Grip"
				})
				
	sets.Idle.Refresh.Anguta.SAM = set_combine(sets.Idle.Regen,{
			main="Anguta",
			sub="Utu Grip"
				})

	sets.Twilight = {head="Twilight Helm",body="Twilight Mail"}
	
	sets.Terror = {feet={ name="Founder's Greaves", augments={'VIT+5','"Mag.Atk.Bns."+1','Mag. Evasion+2',}},}	

--|||||||||||||||||||||||||||||--
--********** TP SETS **********--
--|||||||||||||||||||||||||||||--		
	
	-- TP Base Set --
	sets.TP = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Schere Earring",
		right_ear="Cessance Earring",
		left_ring="Hetairoi Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}},
			}

--|||||||||||||||||||||||||||||||||||||||--
--********** LIBERATOR TP SETS **********--
--|||||||||||||||||||||||||||||||||||||||--				
	
	-- Liberator(AM3 Down) TP Sets --
	sets.TP.Liberator = {
		main="Liberator",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breastplate",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Schere Earring",
		right_ear="Telos Earring",
		right_ring="Niqmaddu Ring",
		left_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --need dbl atk cape
			}
			
	sets.TP.Liberator.MidACC = set_combine(sets.TP.Liberator,{})
	
	sets.TP.Liberator.HighACC = set_combine(sets.TP.Liberator.MidACC,{})

	-- Liberator(AM3 Up) TP Sets --
	sets.TP.Liberator.AM3 = set_combine(sets.TP.Liberator,{
		ammo="Yetshila +1",
		head="Stinger Helm +1", 
		body="Hjarrandi Breast.",
		hands="Flam. Manopolas +2",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet={ name="Valorous Greaves", augments={'"Store TP"+7','STR+5','Accuracy+13','Attack+3',}}, 
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		right_ear="Cessance Earring", 
		left_ear="Dedition Earring",
		right_ring="Hetairoi Ring",
		left_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}	--need crit hit
			})
	
	sets.TP.Liberator.MidACC.AM3 = set_combine(sets.TP.Liberator.AM3,{})
	sets.TP.Liberator.HighACC.AM3 = set_combine(sets.TP.Liberator.MidACC.AM3,{})

	-- Liberator(AM3 Down: High Haste) TP Sets --
	sets.TP.Liberator.HighHaste = set_combine(sets.TP.Liberator,{})
	sets.TP.Liberator.MidACC.HighHaste = set_combine(sets.TP.Liberator.HighHaste,{})
	sets.TP.Liberator.HighACC.HighHaste = set_combine(sets.TP.Liberator.MidACC.HighHaste,{})

	-- Liberator(AM3 Up: High Haste) TP Sets --
	sets.TP.Liberator.AM3.HighHaste = set_combine(sets.TP.Liberator.AM3,{
		ammo="Yetshila +1",
		head={ name="Blistering Sallet +1", augments={'Path: A',}},
		body="Hjarrandi Breast.",
		hands="Flam. Manopolas +2",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+23','"Store TP"+6','Attack+12',}},
		feet={ name="Valorous Greaves", augments={'Accuracy+24 Attack+24','"Store TP"+5','VIT+8','Accuracy+9','Attack+3',}}, 
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		right_ear="Digni. Earring", 
		left_ear="Dedition Earring",
		right_ring="Hetairoi Ring",
		left_ring="Flamma Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10',}}
			})
			
	sets.TP.Liberator.MidACC.AM3.HighHaste = set_combine(sets.TP.Liberator.AM3.HighHaste,{})
	sets.TP.Liberator.HighACC.AM3.HighHaste = set_combine(sets.TP.Liberator.MidACC.AM3.HighHaste,{})

	-- Liberator(AM3 Down: SAM Roll) TP Sets --
	sets.TP.Liberator.STP = set_combine(sets.TP.Liberator,{
	ammo="Aurgelmir Orb +1", 
	head="Flam. Zucchetto +2",
    body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
    hands="Sakpata's Gauntlets",
    legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
    feet={ name="Valorous Greaves", augments={'"Store TP"+7','STR+5','Accuracy+13','Attack+3',}},
    neck={ name="Abyssal Beads +2", augments={'Path: A',}},
    waist="Ioskeha Belt +1",
    left_ear="Telos Earring",
    right_ear="Dedition Earring",
    left_ring="Chirich Ring +1", 
    right_ring="Moonlight Ring",
    back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --need dbl atk cape
		})
		
	sets.TP.Liberator.MidACC.STP = set_combine(sets.TP.Liberator.MidACC,{})
	sets.TP.Liberator.HighACC.STP = set_combine(sets.TP.Liberator.HighACC,{})

	-- Liberator(AM3 Up: SAM Roll) TP Sets --
	sets.TP.Liberator.STP = set_combine(sets.TP.Liberator,{
		ammo="Aurgelmir Orb +1", 
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet={ name="Valorous Greaves", augments={'"Store TP"+7','STR+5','Accuracy+13','Attack+3',}},
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Dedition Earring",
		left_ring="Chirich Ring +1", 
		right_ring="Moonlight Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}} --need dbl atk cape
			})  
	
	sets.TP.Liberator.MidACC.AM3.STP = set_combine(sets.TP.Liberator.MidACC.AM3,{})
	sets.TP.Liberator.HighACC.AM3.STP = set_combine(sets.TP.Liberator.HighACC.AM3,{})

	-- Liberator(AM3 Down: High Haste + SAM Roll) TP Sets --
	sets.TP.Liberator.HighHaste.STP = set_combine(sets.TP.Liberator.HighHaste,{
		ammo="Aurgelmir Orb +1", 
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet={ name="Valorous Greaves", augments={'"Store TP"+7','STR+5','Accuracy+13','Attack+3',}},
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Dedition Earring",
		left_ring="Chirich Ring +1", 
		right_ring="Moonlight Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}
			})
			
	sets.TP.Liberator.MidACC.HighHaste.STP = set_combine(sets.TP.Liberator.MidACC.HighHaste,{})
	sets.TP.Liberator.HighACC.HighHaste.STP = set_combine(sets.TP.Liberator.HighACC.HighHaste,{})

	-- Liberator(AM3 Up: High Haste + SAM Roll) TP Sets --
	sets.TP.Liberator.AM3.HighHaste.STP = set_combine(sets.TP.Liberator.HighHaste,{ 
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet={ name="Valorous Greaves", augments={'"Store TP"+7','STR+5','Accuracy+13','Attack+3',}},
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Dedition Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Moonlight Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}},
			}) 
		
	sets.TP.Liberator.MidACC.AM3.HighHaste.STP = set_combine(sets.TP.Liberator.MidACC.HighHaste,{})
	sets.TP.Liberator.HighACC.AM3.HighHaste.STP = set_combine(sets.TP.Liberator.HighACC.HighHaste,{})
	
--**|| /SAM ||**--	
	
	-- Liberator(AM3 Down) /SAM TP Sets --
	sets.TP.Liberator.SAM = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Hetairoi Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}
			}
			
	sets.TP.Liberator.SAM.MidACC = set_combine(sets.TP.Liberator.SAM,{right_ring="Chirich Ring +1",right_ear="Cessance Earring",})
	sets.TP.Liberator.SAM.HighACC = set_combine(sets.TP.Liberator.SAM.MidACC,{})

	-- Liberator(AM3 Up) /SAM TP Sets --
	sets.TP.Liberator.SAM.AM3 = set_combine(sets.TP.Liberator.SAM,{
		ammo="Yetshila +1",
		head="Sulevia's Mask +2",
		body="Hjarrandi Breast.",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		right_ear="Cessance Earring",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		right_ring="Hetairoi Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}},
		hands="Flam. Manopolas +2",
		feet={ name="Valorous Greaves", augments={'"Store TP"+7','STR+5','Accuracy+13','Attack+3',}}
			})
		
	sets.TP.Liberator.SAM.MidACC.AM3 = set_combine(sets.TP.Liberator.SAM.AM3,{})
	sets.TP.Liberator.SAM.HighACC.AM3 = set_combine(sets.TP.Liberator.SAM.MidACC.AM3,{})

	-- Liberator(AM3 Down: High Haste) /SAM TP Sets --
	sets.TP.Liberator.SAM.HighHaste = set_combine(sets.TP.Liberator.SAM,{})
	sets.TP.Liberator.SAM.MidACC.HighHaste = set_combine(sets.TP.Liberator.SAM.HighHaste,{})
	sets.TP.Liberator.SAM.HighACC.HighHaste = set_combine(sets.TP.Liberator.SAM.MidACC.HighHaste,{})

	-- Liberator(AM3 Up: High Haste) /SAM TP Sets --
	sets.TP.Liberator.SAM.AM3.HighHaste = set_combine(sets.TP.Liberator.SAM.AM3,{})
	sets.TP.Liberator.SAM.MidACC.AM3.HighHaste = set_combine(sets.TP.Liberator.SAM.AM3.HighHaste,{})
	sets.TP.Liberator.SAM.HighACC.AM3.HighHaste = set_combine(sets.TP.Liberator.SAM.MidACC.AM3.HighHaste,{})

	-- Liberator(AM3 Down: SAM Roll) /SAM TP Sets --
	sets.TP.Liberator.SAM.STP = set_combine(sets.TP.Liberator.SAM.HighHaste,{legs={ name="Odyssean Cuisses", augments={'Accuracy+23','"Store TP"+6','Attack+12',}},right_ring="Flamma Ring",})
	sets.TP.Liberator.SAM.MidACC.STP = set_combine(sets.TP.Liberator.SAM.MidACC,{})
	sets.TP.Liberator.SAM.HighACC.STP = set_combine(sets.TP.Liberator.SAM.HighACC,{})

	-- Liberator(AM3 Up: SAM Roll) /SAM TP Sets --
	sets.TP.Liberator.SAM.AM3.STP = set_combine(sets.TP.Liberator.SAM.AM3,{right_ear="Dedition Earring",right_ring="Flamma Ring",})
	sets.TP.Liberator.SAM.MidACC.AM3.STP = set_combine(sets.TP.Liberator.SAM.MidACC.AM3,{})
	sets.TP.Liberator.SAM.HighACC.AM3.STP = set_combine(sets.TP.Liberator.SAM.HighACC.AM3,{})

	-- Liberator(AM3 Down: High Haste + SAM Roll) /SAM TP Sets --
	sets.TP.Liberator.SAM.HighHaste.STP = set_combine(sets.TP.Liberator.SAM.HighHaste,{})
	sets.TP.Liberator.SAM.MidACC.HighHaste.STP = set_combine(sets.TP.Liberator.SAM.MidACC.HighHaste,{})
	sets.TP.Liberator.SAM.HighACC.HighHaste.STP = set_combine(sets.TP.Liberator.SAM.HighACC.HighHaste,{})

	-- Liberator(AM3 Up: High Haste + SAM Roll) /SAM TP Sets --
	sets.TP.Liberator.SAM.AM3.HighHaste.STP = set_combine(sets.TP.Liberator.SAM.AM3.STP,{})
	sets.TP.Liberator.SAM.MidACC.AM3.HighHaste.STP = set_combine(sets.TP.Liberator.SAM.MidACC.HighHaste,{})
	sets.TP.Liberator.SAM.HighACC.AM3.HighHaste.STP = set_combine(sets.TP.Liberator.SAM.HighACC.HighHaste,{})

--||||||||||||||||||||||||||||||||||||--
--********** ANGUTA TP SETS **********--
--||||||||||||||||||||||||||||||||||||--		
	
	-- Anguta TP Sets --
	sets.TP.Anguta = {
		main="Anguta",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands={ name="Emi. Gauntlets +1", augments={'HP+65','DEX+12','Accuracy+20',}},
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Flamma Ring",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			}
			
	sets.TP.Anguta.MidACC = set_combine(sets.TP.Anguta,{})
	sets.TP.Anguta.HighACC = set_combine(sets.TP.Anguta.MidACC,{})

	-- Anguta(High Haste) TP Sets --
	sets.TP.Anguta.HighHaste = set_combine(sets.TP.Anguta,{})
	sets.TP.Anguta.MidACC.HighHaste = set_combine(sets.TP.Anguta.HighHaste,{})
	sets.TP.Anguta.HighACC.HighHaste = set_combine(sets.TP.Anguta.MidACC.HighHaste,{})

	-- Anguta(SAM Roll) TP Sets --
	sets.TP.Anguta.STP = set_combine(sets.TP.Anguta,{
		body={ name="Valorous Mail", augments={'Accuracy+24 Attack+24','"Store TP"+6','VIT+5','Accuracy+10','Attack+7',}},
		legs={ name="Odyssean Cuisses", augments={'Accuracy+23','"Store TP"+6','Attack+12',}},
		feet={ name="Valorous Greaves", augments={'Accuracy+24 Attack+24','"Store TP"+5','VIT+8','Accuracy+9','Attack+3',}},
		right_ear="Dedition Earring",
		left_ring="Flamma Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','Crit.hit rate+10',}},
		hands={ name="Acro Gauntlets", augments={'Accuracy+19 Attack+19','"Store TP"+5','Crit. hit damage +3%',}},
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			})
			
	sets.TP.Anguta.MidACC.STP = set_combine(sets.TP.Anguta.MidACC,{})
	sets.TP.Anguta.HighACC.STP = set_combine(sets.TP.Anguta.HighACC,{})

	-- Anguta(High Haste + SAM Roll) TP Sets --
	sets.TP.Anguta.HighHaste.STP = set_combine(sets.TP.Anguta.HighHaste,{})
	sets.TP.Anguta.MidACC.HighHaste.STP = set_combine(sets.TP.Anguta.MidACC.HighHaste,{})
	sets.TP.Anguta.HighACC.HighHaste.STP = set_combine(sets.TP.Anguta.HighACC.HighHaste,{})
	
--**|| /SAM ||**--		
	
	-- Anguta(AM Down) /SAM TP Sets --
	sets.TP.Anguta.SAM = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+24 Attack+24','"Store TP"+6','VIT+5','Accuracy+10','Attack+7',}},
		hands={ name="Acro Gauntlets", augments={'Accuracy+19 Attack+19','"Store TP"+5','Crit. hit damage +3%',}},
		legs={ name="Odyssean Cuisses", augments={'Accuracy+23','"Store TP"+6','Attack+12',}},
		feet={ name="Valorous Greaves", augments={'Accuracy+24 Attack+24','"Store TP"+5','VIT+8','Accuracy+9','Attack+3',}},
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Dedition Earring",
		right_ear="Telos Earring",
		left_ring="Flamma Ring",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Store TP"+10','Phys. dmg. taken-10%',}},
			}
			
	sets.TP.Anguta.SAM.MidACC = set_combine(sets.TP.Anguta.SAM,{})
	sets.TP.Anguta.SAM.HighACC = set_combine(sets.TP.Anguta.SAM.MidACC,{})

	-- Anguta(High Haste) /SAM TP Sets --
	sets.TP.Anguta.SAM.HighHaste = set_combine(sets.TP.Anguta.SAM,{})
	sets.TP.Anguta.SAM.MidACC.HighHaste = set_combine(sets.TP.Anguta.SAM.HighHaste,{})
	sets.TP.Anguta.SAM.HighACC.HighHaste = set_combine(sets.TP.Anguta.SAM.MidACC.HighHaste,{})

	-- Anguta(SAM Roll) /SAM TP Sets --
	sets.TP.Anguta.SAM.STP = set_combine(sets.TP.Anguta.SAM,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Schere Earring",
		right_ear="Telos Earring",
		left_ring="Flamma Ring",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			})
			
	sets.TP.Anguta.SAM.MidACC.STP = set_combine(sets.TP.Anguta.SAM.MidACC,{})
	sets.TP.Anguta.SAM.HighACC.STP = set_combine(sets.TP.Anguta.SAM.HighACC,{})

	-- Anguta(High Haste + SAM Roll) /SAM TP Sets --
	sets.TP.Anguta.SAM.HighHaste.STP = set_combine(sets.TP.Anguta.SAM.STP,{})
	sets.TP.Anguta.SAM.MidACC.HighHaste.STP = set_combine(sets.TP.Anguta.SAM.MidACC.HighHaste,{})
	sets.TP.Anguta.SAM.HighACC.HighHaste.STP = set_combine(sets.TP.Anguta.SAM.HighACC.HighHaste,{})
	
--||||||||||||||||||||||||||||||||||||||||--
--********** REDEPMTION TP SETS **********--
--||||||||||||||||||||||||||||||||||||||||--	
	
	-- Redemption(AM3 Down) TP Sets --
	sets.TP.Redemption = {
		main="Redemption",
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+24 Attack+24','"Store TP"+6','VIT+5','Accuracy+10','Attack+7',}},
		hands={ name="Emi. Gauntlets +1", augments={'HP+65','DEX+12','Accuracy+20',}},
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Dedition Earring",
		right_ear="Telos Earring",
		left_ring="Flamma Ring",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
			
	sets.TP.Redemption.MidACC = set_combine(sets.TP.Redemption,{})
	sets.TP.Redemption.HighACC = set_combine(sets.TP.Redemption.MidACC,{})

	-- Redemption(High Haste) TP Sets --
	sets.TP.Redemption.HighHaste = set_combine(sets.TP.Redemption,{})
	sets.TP.Redemption.MidACC.HighHaste = set_combine(sets.TP.Redemption.HighHaste,{})
	sets.TP.Redemption.HighACC.HighHaste = set_combine(sets.TP.Redemption.MidACC.HighHaste,{})

	-- Redemption(SAM Roll) TP Sets --
	sets.TP.Redemption.STP = set_combine(sets.TP.Redemption,{
		body={ name="Valorous Mail", augments={'Accuracy+24 Attack+24','"Store TP"+6','VIT+5','Accuracy+10','Attack+7',}},
		legs={ name="Odyssean Cuisses", augments={'Accuracy+23','"Store TP"+6','Attack+12',}},
		feet={ name="Valorous Greaves", augments={'Accuracy+24 Attack+24','"Store TP"+5','VIT+8','Accuracy+9','Attack+3',}},
		right_ear="Dedition Earring",
		left_ring="Flamma Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+3','Crit.hit rate+10',}},
		hands={ name="Acro Gauntlets", augments={'Accuracy+19 Attack+19','"Store TP"+5','Crit. hit damage +3%',}},
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			})
			
	sets.TP.Redemption.MidACC.STP = set_combine(sets.TP.Redemption.MidACC,{})
	sets.TP.Redemption.HighACC.STP = set_combine(sets.TP.Redemption.HighACC,{})

	-- Redemption(High Haste + SAM Roll) TP Sets --
	sets.TP.Redemption.HighHaste.STP = set_combine(sets.TP.Redemption.HighHaste,{})
	sets.TP.Redemption.MidACC.HighHaste.STP = set_combine(sets.TP.Redemption.MidACC.HighHaste,{})
	sets.TP.Redemption.HighACC.HighHaste.STP = set_combine(sets.TP.Redemption.HighACC.HighHaste,{})
	
	-- Redemption (AM3 Up) sets ---
	sets.TP.Redemption.AM3 = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear="Brutal Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
	
--**|| /SAM ||**--		

	-- Redemption(AM3 Down) /SAM TP Sets --
	sets.TP.Redemption.SAM = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+24 Attack+24','"Store TP"+6','VIT+5','Accuracy+10','Attack+7',}},
		hands={ name="Acro Gauntlets", augments={'Accuracy+19 Attack+19','"Store TP"+5','Crit. hit damage +3%',}},
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Dedition Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
			
	sets.TP.Redemption.SAM.MidACC = set_combine(sets.TP.Redemption.SAM,{})
	sets.TP.Redemption.SAM.HighACC = set_combine(sets.TP.Redemption.SAM.MidACC,{})
	
	-- Redemption (AM3 Up) /SAM sets ---
	sets.TP.Redemption.SAM.AM3 = {
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear="Brutal Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}, 
			}
			
	sets.TP.Redemption.SAM.MidACC = set_combine(sets.TP.Redemption.SAM,{})
	sets.TP.Redemption.SAM.HighACC = set_combine(sets.TP.Redemption.SAM.MidACC,{})
	
	-- Redemption(SAM Roll +AM3) /SAM TP Sets --
	sets.TP.Redemption.SAM.AM3.STP = set_combine(sets.TP.Redemption.SAM.HighHaste,{
		ammo={ name="Coiste Bodhar", augments={'Path: A',}},
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear="Brutal Earring",
		left_ring="Niqmaddu Ring",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}, --add dex with dye
			})
	
	-- Redemption(High Haste) /SAM TP Sets --
	sets.TP.Redemption.SAM.HighHaste = set_combine(sets.TP.Redemption.SAM,{})
	sets.TP.Redemption.SAM.MidACC.HighHaste = set_combine(sets.TP.Redemption.SAM.HighHaste,{})
	sets.TP.Redemption.SAM.HighACC.HighHaste = set_combine(sets.TP.Redemption.SAM.MidACC.HighHaste,{})

	-- Redemption(SAM Roll) /SAM TP Sets --
	sets.TP.Redemption.SAM.STP = set_combine(sets.TP.Redemption.SAM.HighHaste,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Flam. Manopolas +2",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Dedition Earring",
		left_ring="Flamma Ring",
		right_ring="Chirich Ring +1"
			})
	
	sets.TP.Redemption.SAM.MidACC.STP = set_combine(sets.TP.Redemption.SAM.MidACC,{})
	sets.TP.Redemption.SAM.HighACC.STP = set_combine(sets.TP.Redemption.SAM.HighACC,{})

	-- Redemption(High Haste + SAM Roll) /SAM TP Sets --
	sets.TP.Redemption.SAM.HighHaste.STP = set_combine(sets.TP.Redemption.SAM.HighHaste,{})
	sets.TP.Redemption.SAM.MidACC.HighHaste.STP = set_combine(sets.TP.Redemption.SAM.MidACC.HighHaste,{})
	sets.TP.Redemption.SAM.HighACC.HighHaste.STP = set_combine(sets.TP.Redemption.SAM.HighACC.HighHaste,{})

--||||||||||||||||||||||||||||||||||||||||||||--
--********** TWOHANDED SHIT TP SETS **********--
--||||||||||||||||||||||||||||||||||||||||||||--	
	
	-- TwoHand(AM3 Down) TP Sets --
	sets.TP.TwoHand = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Schere Earring",
		right_ring="Niqmaddu Ring",
		left_ring="Hetairoi Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}} --add dex with dye
			}
			
	sets.TP.TwoHand.MidACC = set_combine(sets.TP.TwoHand,{})
	sets.TP.TwoHand.HighACC = set_combine(sets.TP.TwoHand.MidACC,{})

	-- TwoHand(High Haste) TP Sets --
	sets.TP.TwoHand.HighHaste = set_combine(sets.TP.TwoHand,{})
	sets.TP.TwoHand.MidACC.HighHaste = set_combine(sets.TP.TwoHand.HighHaste,{})
	sets.TP.TwoHand.HighACC.HighHaste = set_combine(sets.TP.TwoHand.MidACC.HighHaste,{})

	-- TwoHand(SAM Roll) TP Sets --
	sets.TP.TwoHand.STP = set_combine(sets.TP.TwoHand,{})
	sets.TP.TwoHand.MidACC.STP = set_combine(sets.TP.TwoHand.MidACC,{})
	sets.TP.TwoHand.HighACC.STP = set_combine(sets.TP.TwoHand.HighACC,{})

	-- TwoHand(High Haste + SAM Roll) TP Sets --
	sets.TP.TwoHand.HighHaste.STP = set_combine(sets.TP.TwoHand.HighHaste,{})
	sets.TP.TwoHand.MidACC.HighHaste.STP = set_combine(sets.TP.TwoHand.MidACC.HighHaste,{})
	sets.TP.TwoHand.HighACC.HighHaste.STP = set_combine(sets.TP.TwoHand.HighACC.HighHaste,{})

--|||||||||||||||||||||||||||||||||||||||--
--********** CALADBOLG TP SETS **********--
--|||||||||||||||||||||||||||||||||||||||--	

	-- Caladbolg TP Sets --
	sets.TP.Caladbolg = {
		main="Caladbolg",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Brutal Earring",
		right_ring="Niqmaddu Ring",
		left_ring="Hetairoi Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			}
			
	sets.TP.Caladbolg.MidACC = set_combine(sets.TP.Caladbolg,{})
	sets.TP.Caladbolg.HighACC = set_combine(sets.TP.Caladbolg.MidACC,{})

	-- Caladbolg(High Haste) TP Sets --
	sets.TP.Caladbolg.HighHaste = set_combine(sets.TP.Caladbolg,{})
	sets.TP.Caladbolg.MidACC.HighHaste = set_combine(sets.TP.Caladbolg.HighHaste,{})
	sets.TP.Caladbolg.HighACC.HighHaste = set_combine(sets.TP.Caladbolg.MidACC.HighHaste,{})

	-- Caladbolg(SAM Roll) TP Sets --
	sets.TP.Caladbolg.STP = set_combine(sets.TP.Caladbolg,{})
	sets.TP.Caladbolg.MidACC.STP = set_combine(sets.TP.Caladbolg.MidACC,{})
	sets.TP.Caladbolg.HighACC.STP = set_combine(sets.TP.Caladbolg.HighACC,{})

	-- Caladbolg(High Haste + SAM Roll) TP Sets --
	sets.TP.Caladbolg.HighHaste.STP = set_combine(sets.TP.Caladbolg.HighHaste,{})
	sets.TP.Caladbolg.MidACC.HighHaste.STP = set_combine(sets.TP.Caladbolg.MidACC.HighHaste,{})
	sets.TP.Caladbolg.HighACC.HighHaste.STP = set_combine(sets.TP.Caladbolg.HighACC.HighHaste,{})
	
--**|| /SAM ||**--		
	
	-- Caladbolg /SAM TP Sets --
	sets.TP.Caladbolg.SAM = {
		main="Caladbolg",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring", 
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}},--add dex with dye
			}
			
	sets.TP.Caladbolg.SAM.MidACC = set_combine(sets.TP.Caladbolg.SAM,{})
	
	sets.TP.Caladbolg.SAM.HighACC = set_combine(sets.TP.Caladbolg.SAM.MidACC,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}}, --Need Vim+1
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Petrov Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}} --add dex with dye
			})

	-- Caladbolg(High Haste) /SAM TP Sets --
	sets.TP.Caladbolg.SAM.HighHaste = set_combine(sets.TP.Caladbolg.SAM,{})
	
	sets.TP.Caladbolg.SAM.MidACC.HighHaste = set_combine(sets.TP.Caladbolg.SAM.HighHaste,{})
	
	sets.TP.Caladbolg.SAM.HighACC.HighHaste = set_combine(sets.TP.Caladbolg.SAM.MidACC.HighHaste,{
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}}, --Need Vim+1
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Petrov Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			})

	-- Caladbolg(SAM Roll) /SAM TP Sets --
	sets.TP.Caladbolg.SAM.STP = set_combine(sets.TP.Caladbolg.SAM,{
		ammo="Aurgelmir Orb +1", --need coiste +1
		head="Flam. Zucchetto +2",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets", 
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			})
		
	sets.TP.Caladbolg.SAM.MidACC.STP = set_combine(sets.TP.Caladbolg.SAM.MidACC,{})
	
	sets.TP.Caladbolg.SAM.HighACC.STP = set_combine(sets.TP.Caladbolg.SAM.HighACC,{
		ammo="Aurgelmir Orb +1", --need coiste +1
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}}, --Need Vim+1
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Petrov Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			})

	-- Caladbolg(High Haste + SAM Roll) /SAM TP Sets --
	sets.TP.Caladbolg.SAM.HighHaste.STP = set_combine(sets.TP.Caladbolg.SAM.HighHaste,{
		ammo="Aurgelmir Orb +1", --need coiste +1
		head="Flam. Zucchetto +2",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			})
	
	sets.TP.Caladbolg.SAM.MidACC.HighHaste.STP = set_combine(sets.TP.Caladbolg.SAM.MidACC.HighHaste,{
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Schere Earring",
		left_ring="Chirich Ring +1",
		right_ring="Moonlight Ring",
			})
		
	sets.TP.Caladbolg.SAM.HighACC.HighHaste.STP = set_combine(sets.TP.Caladbolg.SAM.HighACC.HighHaste,{
		ammo="Aurgelmir Orb +1", --need coiste +1
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets", 
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}}, --need vim
		waist="Ioskeha Belt +1",
		left_ear="Cessance Earring",
		right_ear="Telos Earring",
		left_ring="Chirich Ring +1",
		right_ring="Petrov Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			})

--|||||||||||||||||||||||||||||||||||||||--
--********** DUAL WIELD TP SETS **********--
--||||||||||||||||||||||||||||||||||||||||--		
	
	-- DW TP Sets --
	sets.TP.DW = {
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body="Dagon Breast.",
		hands={ name="Emi. Gauntlets +1", augments={'Accuracy+25','"Dual Wield"+6','Pet: Accuracy+25',}},
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear="Schere Earring",
		right_ear="Suppanomimi",
		left_ring="Hetairoi Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			}
			
	sets.TP.DW.MidACC = set_combine(sets.TP.DW,{})
	sets.TP.DW.HighACC = set_combine(sets.TP.DW.MidACC,{})

	-- DW(High Haste) TP Sets --	
	sets.TP.DW.HighHaste = set_combine(sets.TP.DW,{})
	sets.TP.DW.MidACC.HighHaste = set_combine(sets.TP.DW.HighHaste,{})
	sets.TP.DW.HighACC.HighHaste = set_combine(sets.TP.DW.MidACC.HighHaste,{})

	-- DW(SAM Roll) TP Sets --
	sets.TP.DW.STP = set_combine(sets.TP.DW,{})
	sets.TP.DW.MidACC.STP = set_combine(sets.TP.DW.MidACC,{})
	sets.TP.DW.HighACC.STP = set_combine(sets.TP.DW.HighACC,{})

	-- DW(High Haste + SAM Roll) TP Sets --
	sets.TP.DW.HighHaste.STP = set_combine(sets.TP.DW.HighHaste,{})
	sets.TP.DW.MidACC.HighHaste.STP = set_combine(sets.TP.DW.MidACC.HighHaste,{})
	sets.TP.DW.HighACC.HighHaste.STP = set_combine(sets.TP.DW.HighACC.HighHaste,{})

--|||||||||||||||||||||||||||z||||||||||||--
--********** APOCALYPSE TP SETS **********--
--||||||||||||||||||||||||||||||||||||||||--		
	
	-- Apocalypse(AM Down) TP Sets --
	sets.TP.Apocalypse = {
		main="Apocalypse",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			}
			
	sets.TP.Apocalypse.MidACC = set_combine(sets.TP.Apocalypse,{})
	
	sets.TP.Apocalypse.HighACC = set_combine(sets.TP.Apocalypse.MidACC,{})

	-- Apocalypse(AM Up) TP Sets --
	sets.TP.Apocalypse.AM = set_combine(sets.TP.Apocalypse,{})	
	sets.TP.Apocalypse.MidACC.AM = set_combine(sets.TP.Apocalypse.AM,{})
	sets.TP.Apocalypse.HighACC.AM = set_combine(sets.TP.Apocalypse.MidACC.AM,{})
	
	-- Apocalypse(AM Up: High Haste) TP Sets --
	sets.TP.Apocalypse.HighHaste = set_combine(sets.TP.Apocalypse,{})
	sets.TP.Apocalypse.MidACC.HighHaste = set_combine(sets.TP.Apocalypse.HighHaste,{})
	sets.TP.Apocalypse.HighACC.HighHaste = set_combine(sets.TP.Apocalypse.MidACC.HighHaste,{})


	-- Apocalypse(AM Up: High Haste) TP Sets --
	sets.TP.Apocalypse.AM.HighHaste = set_combine(sets.TP.Apocalypse.AM,{})
	sets.TP.Apocalypse.MidACC.AM.HighHaste = set_combine(sets.TP.Apocalypse.AM.HighHaste,{})
	sets.TP.Apocalypse.HighACC.AM.HighHaste = set_combine(sets.TP.Apocalypse.MidACC.AM.HighHaste,{})

	-- Apocalypse(AM Down: SAM Roll) TP Sets --
	sets.TP.Apocalypse.STP = set_combine(sets.TP.Apocalypse,{})
	sets.TP.Apocalypse.MidACC.STP = set_combine(sets.TP.Apocalypse.MidACC,{})
	sets.TP.Apocalypse.HighACC.STP = set_combine(sets.TP.Apocalypse.HighACC,{})

	-- Apocalypse(AM Up: SAM Roll) TP Sets --
	sets.TP.Apocalypse.AM.STP = set_combine(sets.TP.Apocalypse.AM,{})
	sets.TP.Apocalypse.MidACC.AM.STP = set_combine(sets.TP.Apocalypse.MidACC.AM,{})
	sets.TP.Apocalypse.HighACC.AM.STP = set_combine(sets.TP.Apocalypse.HighACC.AM,{})

	-- Apocalypse(AM Down: High Haste + SAM Roll) TP Sets --
	sets.TP.Apocalypse.HighHaste.STP = set_combine(sets.TP.Apocalypse.HighHaste,{}) 
	sets.TP.Apocalypse.MidACC.HighHaste.STP = set_combine(sets.TP.Apocalypse.MidACC.HighHaste,{})
	sets.TP.Apocalypse.HighACC.HighHaste.STP = set_combine(sets.TP.Apocalypse.HighACC.HighHaste,{})

	-- Apocalypse(AM Up: High Haste + SAM Roll) TP Sets --
	sets.TP.Apocalypse.AM.HighHaste.STP = set_combine(sets.TP.Apocalypse.HighHaste,{})
	sets.TP.Apocalypse.MidACC.AM.HighHaste.STP = set_combine(sets.TP.Apocalypse.MidACC.HighHaste,{})
	sets.TP.Apocalypse.HighACC.AM.HighHaste.STP = set_combine(sets.TP.Apocalypse.HighACC.HighHaste,{})

--**|| /SAM ||**--		
	
	-- Apocalypse(AM Down) /SAM TP Sets --
	sets.TP.Apocalypse.SAM = {
		main="Apocalypse",
		sub="Utu Grip",
		ammo="Aurgelmir Orb +1",
		head="Flam. Zucchetto +2",
		body={ name="Valorous Mail", augments={'Accuracy+11 Attack+11','"Store TP"+7','STR+4',}},
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			}
			
	sets.TP.Apocalypse.SAM.MidACC = set_combine(sets.TP.Apocalypse.SAM,{})
	sets.TP.Apocalypse.SAM.HighACC = set_combine(sets.TP.Apocalypse.SAM.MidACC,{})

	-- Apocalypse(AM Up) /SAM TP Sets --
	sets.TP.Apocalypse.SAM.AM = set_combine(sets.TP.Apocalypse.SAM,{})
	sets.TP.Apocalypse.SAM.MidACC.AM = set_combine(sets.TP.Apocalypse.SAM.AM,{})
	sets.TP.Apocalypse.SAM.HighACC.AM = set_combine(sets.TP.Apocalypse.SAM.MidACC.AM,{})

	-- Apocalypse(AM Down: High Haste) /SAM TP Sets --
	sets.TP.Apocalypse.SAM.HighHaste = set_combine(sets.TP.Apocalypse.SAM,{})
	sets.TP.Apocalypse.SAM.MidACC.HighHaste = set_combine(sets.TP.Apocalypse.SAM.HighHaste,{})
	sets.TP.Apocalypse.SAM.HighACC.HighHaste = set_combine(sets.TP.Apocalypse.SAM.MidACC.HighHaste,{})

	-- Apocalypse(AM Up: High Haste) /SAM TP Sets --
	sets.TP.Apocalypse.SAM.AM.HighHaste = set_combine(sets.TP.Apocalypse.SAM.AM,{})
	sets.TP.Apocalypse.SAM.MidACC.AM.HighHaste = set_combine(sets.TP.Apocalypse.SAM.AM.HighHaste,{})
	sets.TP.Apocalypse.SAM.HighACC.AM.HighHaste = set_combine(sets.TP.Apocalypse.SAM.MidACC.AM.HighHaste,{})

	-- Apocalypse(AM Down: SAM Roll) /SAM TP Sets --
	sets.TP.Apocalypse.SAM.STP = set_combine(sets.TP.Apocalypse.SAM,{right_ring="Petrov Ring",right_ear="Dedition Earring",})
	sets.TP.Apocalypse.SAM.MidACC.STP = set_combine(sets.TP.Apocalypse.SAM.MidACC,{})
	sets.TP.Apocalypse.SAM.HighACC.STP = set_combine(sets.TP.Apocalypse.SAM.HighACC,{})

	-- Apocalypse(AM Up: SAM Roll) /SAM TP Sets --
	sets.TP.Apocalypse.SAM.AM.STP = set_combine(sets.TP.Apocalypse.SAM.STP,{})
	sets.TP.Apocalypse.SAM.MidACC.AM.STP = set_combine(sets.TP.Apocalypse.SAM.MidACC.AM,{})
	sets.TP.Apocalypse.SAM.HighACC.AM.STP = set_combine(sets.TP.Apocalypse.SAM.HighACC.AM,{})

	-- Apocalypse(AM Down: High Haste + SAM Roll) /SAM TP Sets --
	sets.TP.Apocalypse.SAM.HighHaste.STP = set_combine(sets.TP.Apocalypse.SAM.STP,{})
	sets.TP.Apocalypse.SAM.MidACC.HighHaste.STP = set_combine(sets.TP.Apocalypse.SAM.MidACC.HighHaste,{})
	sets.TP.Apocalypse.SAM.HighACC.HighHaste.STP = set_combine(sets.TP.Apocalypse.SAM.HighACC.HighHaste,{})

	-- Apocalypse(AM Up: High Haste + SAM Roll) /SAM TP Sets --
	sets.TP.Apocalypse.SAM.AM.HighHaste.STP = set_combine(sets.TP.Apocalypse.SAM.STP,{})
	sets.TP.Apocalypse.SAM.MidACC.AM.HighHaste.STP = set_combine(sets.TP.Apocalypse.SAM.MidACC.HighHaste,{})
	sets.TP.Apocalypse.SAM.HighACC.AM.HighHaste.STP = set_combine(sets.TP.Apocalypse.SAM.HighACC.HighHaste,{})


--|||||||||||||||||||||||||||||||||||||||||--
--********** UTILITY / MISC SETS **********--
--|||||||||||||||||||||||||||||||||||||||||--

	-- AM3 Rancor ON Mantle --
	sets.TP.Rancor = {}

	-- PDT/MDT Sets --
	sets.PDT = {	
		ammo="Aurgelmir Orb +1",
		head="Sakpata's Helm",
		body="Hjarrandi Breast.",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Ioskeha Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Moonlight Ring",
		right_ring="Defending Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			}

	sets.MDT = set_combine(sets.PDT,{}) --add dex with dye,})

			
	-- Hybrid Set --
	sets.TP.Hybrid = set_combine(sets.PDT,{
		ammo="Aurgelmir Orb +1",
		head="Sakpata's Helm",
		body="Hjarrandi Breast.",
		hands="Sakpata's Gauntlets",
		legs={ name="Odyssean Cuisses", augments={'Accuracy+22 Attack+22','"Store TP"+4','STR+2','Attack+10',}},
		feet={ name="Valorous Greaves", augments={'"Store TP"+7','STR+5','Accuracy+13','Attack+3',}},
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Sailfi Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Moonlight Ring",
		right_ring="Defending Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			})
			
	sets.TP.Hybrid.MidACC = set_combine(sets.TP.Hybrid,{
		ammo="Aurgelmir Orb +1",
		head="Hjarrandi Helm",
		body="Hjarrandi Breast.",
		hands="Sakpata's Gauntlets",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist="Sailfi Belt +1",
		left_ear="Telos Earring",
		right_ear="Cessance Earring",
		left_ring="Moonlight Ring",
		right_ring="Defending Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			})
			
	sets.TP.Hybrid.HighACC = set_combine(sets.TP.Hybrid.MidACC,{})
	
	-- MEVA Sets --
	sets.TP.MEVA = {
		ammo="Staunch Tathlum +1",
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets", 
		legs="Sakpata's Cuisses",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Brutal Earring",
		right_ear={ name="Schere Earring", augments={'Path: A',}},
		left_ring="Niqmaddu Ring",
		right_ring="Petrov Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Store TP"+10','Damage taken-5%',}}, --add dex with dye
			}
	
	sets.TP.MEVA.MidACC = set_combine(sets.TP.MEVA,{})
	
	sets.TP.MEVA.HighACC = set_combine(sets.TP.MEVA.MidACC,{})	

	-- Subtle Blow Sets --
	sets.TP.SB = {
		ammo="Aurgelmir Orb +1",
		head="Hjarrandi Helm",
		body="Sacro Breastplate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear="Digni. Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
	
	sets.TP.SB.MidACC = set_combine(sets.TP.SB,{})
	
	sets.TP.SB.HighACC = set_combine(sets.TP.SB.MidACC,{})

	-- Subtle Blow Sets w/ Auspice (assumes SB+25[AF3 Feet+1] because cmon now...) --
	sets.TP.SB.Auspice = {
		ammo="Aurgelmir Orb +1",
		head="Hjarrandi Helm",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear="Digni. Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
	
	sets.TP.SB.Auspice.MidACC = set_combine(sets.TP.SB.Auspice,{
		ammo="Aurgelmir Orb +1",
		head="Hjarrandi Helm",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear="Digni. Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
	
	sets.TP.SB.Auspice.HighACC = set_combine(sets.TP.SB.Auspice.MidACC,{
		ammo="Aurgelmir Orb +1",
		head="Hjarrandi Helm",
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Ioskeha Belt +1",
		left_ear={ name="Schere Earring", augments={'Path: A',}},
		right_ear="Digni. Earring",
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','Accuracy+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}}
			})
	
	sets.TP.SB.Auspice.MaxACC = set_combine(sets.TP.SB.Auspice.HighACC,{})	
			
	sets.HP = {
		ammo="Staunch Tathlum +1",
		head="Ratri Sallet",
		body="Heath. Cuirass +1",
		hands="Rat. Gadlings",
		legs="Ratri Cuisses",
		feet="Rat. Sollerets +1",
		neck="Sanctity Necklace", --need unmoving collar
		waist="Eschan Stone",
		left_ear="Odnowa Earring +1", 
		right_ear="Tuisto Earring",
		left_ring="Moonlight Ring",
		right_ring="Gelatinous Ring +1", 
		back="Moonlight Cape",
			}			

	sets.Cursna = {
		neck="Nicander's Necklace",
		waist="Gishdubar Sash",
		left_ring="Eshmun's Ring",
		right_ring="Purity Ring"	
			}	
		
	-- WS Base Set --
	sets.WS = {
		ammo="Knobkierrie",
		head="Ratri Sallet", --Need +1
		body="Ignominy Cuirass +3",
		hands="Ratri Gadlings", --Need +1
		legs={ name="Fall. Flanchard +3", augments={'Enhances "Muted Soul" effect',}},
		feet="Rat. Sollerets +1",
		neck="Abyssal Beads +2",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ring="Niqmaddu Ring",
		left_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}

	-- Resolution Sets --
	sets.WS.Resolution = {
		ammo="Knobkierrie",
		head="Flam. Zucchetto +2",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Flam. Gambieras +2",
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ear="Thrud Earring",
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}
			
	sets.WS.Resolution.MidACC = set_combine(sets.WS.Resolution,{})
	sets.WS.Resolution.HighACC = set_combine(sets.WS.Resolution.MidACC,{})
	sets.WS.Resolution.ATT = set_combine(sets.WS.Resolution,{ammo="Knobkierrie",waist={ name="Sailfi Belt +1", augments={'Path: A',}},neck={ name="Abyssal Beads +2", augments={'Path: A',}},})
	sets.WS.Resolution.DEF = set_combine(sets.WS.Resolution,{})
	
	-- Torcleaver Sets --
	sets.WS.Torcleaver = {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body="Ignominy Cuirass +3",
		hands="Nyame Gauntlets", 
		legs={ name="Fall. Flanchard +3", augments={'Enhances "Muted Soul" effect',}},
		feet="Nyame Sollerets", 
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}} --need vit cape
			}
			
	sets.WS.Torcleaver.MidACC = set_combine(sets.WS.Torcleaver,{head={ name="Nyame Helm", augments={'Path: B',}},left_ring="Regal Ring",})
	
	sets.WS.Torcleaver.HighACC = set_combine(sets.WS.Torcleaver.MidACC,{})
	
	sets.WS.Torcleaver.ATT = set_combine(sets.WS.Torcleaver,{
		ammo="Knobkierrie",
		head="Sakpata's Helm",
		body="Ignominy Cuirass +3",
		hands="Sakpata's Gauntlets",
		legs={ name="Fall. Flanchard +3", augments={'Enhances "Muted Soul" effect',}},
		feet="Nyame Sollerets",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}} --need vit cape
			})
		
	sets.WS.Torcleaver.DEF = set_combine(sets.WS.Torcleaver,{
		ammo="Knobkierrie",
		head="Nyame Helm", 
		body="Nyame Mail", 
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets", 
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring="Gelatinous Ring +1", 
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}} --need vit cape
			})
	
	-- Catastrophe Sets --
	sets.WS.Catastrophe = {
		ammo="Knobkierrie",
		head="Ratri Sallet", --need +1
		body="Ignominy Cuirass +3",
		hands="Ratri Gadlings", --need +1
		legs="Ratri Cuisses", --need +1
		feet="Ratri Sollerets +1",
		neck="Abyssal Beads +2",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		right_ring="Niqmaddu Ring",
		left_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}
			
	sets.WS.Catastrophe.MidACC = set_combine(sets.WS.Catastrophe,{})
	sets.WS.Catastrophe.HighACC = set_combine(sets.WS.Catastrophe.MidACC,{})

	-- Catastrophe(Attack) Set --
	sets.WS.Catastrophe.ATT = set_combine(sets.WS.Catastrophe,{
		ammo="Knobkierrie",
		head={ name="Stinger Helm +1", augments={'Path: A',}},
		body="Ignominy Cuirass +3",
		hands="Sakpata's Gauntlets",
		legs="Sakpata's Cuisses",
		feet="Nyame Sollerets", 
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Epaminondas's Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			})
	
	-- Catastrophe(Defense) Set --
	sets.WS.Catastrophe.DEF = set_combine(sets.WS.Catastrophe,{
		ammo="Knobkierrie",
		head="Nyame Helm", 
		body="Nyame Mail", 
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Epaminondas's Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			})

	-- Entropy Sets --
	sets.WS.Entropy = {
		ammo="Knobkierrie",
		head="Sakpata's Helm",
		body="Nyame Mail", 
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets", 
		neck="Sibyl Scarf",
		waist="Fotia Belt",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need int cape
			}
			
	sets.WS.Entropy.MidACC = set_combine(sets.WS.Entropy,{})
	sets.WS.Entropy.HighACC = set_combine(sets.WS.Entropy.MidACC,{})

	-- Entropy(Attack) Set --
	sets.WS.Entropy.ATT = set_combine(sets.WS.Entropy,{
		ammo="Knobkierrie",
		head="Sakpata's Helm",
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets", 
		legs="Sakpata's Cuisses",
		feet="Sakpata's Leggings", 
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Fotia Belt",
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need int cape
			})
	
	-- Entropy(Defense) Set --
	sets.WS.Entropy.DEF = set_combine(sets.WS.Entropy,{})

	-- Insurgency Sets --
	sets.WS.Insurgency = {
		ammo="Knobkierrie",
		head="Nyame Helm", 
		body="Nyame Mail", 
		hands="Sakpata's Gauntlets", 
		legs="Ratri Cuisses", --need +1
		feet={ name="Nyame Sollerets", augments={'Path: B',}},
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need dbl atk cape,
			}
			
	sets.WS.Insurgency.MidACC = set_combine(sets.WS.Insurgency,{})
	sets.WS.Insurgency.HighACC = set_combine(sets.WS.Insurgency.MidACC,{})
	
	-- Insurgency(Attack) Set --
	sets.WS.Insurgency.ATT = set_combine(sets.WS.Insurgency,{
		ammo="Knobkierrie",
		head="Sakpata's Helm", 
		body="Sakpata's Plate",
		hands="Sakpata's Gauntlets", 
		legs="Sakpata's Cuisses",
		feet="Nyame Sollerets",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need dbl atk cape,
			})
	
	-- Insurgency(Defense) Set --
	sets.WS.Insurgency.DEF = set_combine(sets.WS.Insurgency,{})
	
	-- Savage Blade Set ---
	
	sets.WS['Savage Blade'] = {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body="Ignominy Cuirass +3",
		hands="Nyame Gauntlets",
		legs={ name="Fall. Flanchard +3", augments={'Enhances "Muted Soul" effect',}},
		feet="Nyame Sollerets",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
	
		-- Savage Blade(Attack) Set --
	sets.WS['Savage Blade'].ATT = set_combine(sets.WS['Savage Blade'],{
		ammo="Knobkierrie", --need crep pebble
		head={ name="Stinger Helm +1", augments={'Path: A',}},
		body="Ignominy Cuirass +3",
		hands="Sakpata's Gauntlets", 
		legs="Sakpata's Cuisses",
		feet="Sulev. Leggings +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Niqmaddu Ring",
		right_ring="Epaminondas's Ring",
			})
	
	-- Savage Blade(Defense) Set --
	sets.WS['Savage Blade'].DEF = set_combine(sets.WS['Savage Blade'],{
		ammo="Knobkierrie",
		head="Nyame Helm", 
		body="Nyame Mail",
		hands="Nyame Gauntlets", 
		legs="Nyame Flanchard",
		feet="Nyame Sollerets", 
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			})
	
	-- Cross Reaper Set --
	
	sets.WS['Cross Reaper'] = {
		ammo="Knobkierrie",
		head="Ratri Sallet", --need +1
		body="Ignominy Cuirass +3",
		hands="Rat. Gadlings", --need +1
		legs="Nyame Flanchard", 
		feet="Sulev. Leggings +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Epaminondas's Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			}
	
	-- Cross Reaper (Attack) Set --
	
	sets.WS['Cross Reaper'].ATT = set_combine(sets.WS['Cross Reaper'],{ 
		ammo="Knobkierrie",
		head="Sakpata's Helm", 
		body="Ignominy Cuirass +3",
		hands="Sakpata's Gauntlets", 
		legs="Nyame Flanchard", 
		feet="Sakpata's Leggings", 
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			})
	
	-- Cross Reaper (Defense) Set --
	
	sets.WS['Cross Reaper'].DEF = set_combine(sets.WS['Cross Reaper'],{
		ammo="Knobkierrie",
		head="Nyame Helm",
		body="Nyame Mail", 
		hands="Sakpata's Gauntlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			})
	
		
	sets.WS.Quietus = {
		ammo="Knobkierrie",
		head="Ratri Sallet", --need +1
		body="Ignominy Cuirass +3",
		hands="Ratri Gadlings", --Need +1
		legs="Ratri Cuisses", --need +1
		feet="Ratri Sollerets +1",
		neck="Abyssal Beads +2",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ring="Niqmaddu Ring",
		left_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}
	
	sets.WS.Quietus.ATT = set_combine(sets.WS.Quietus,{})
	
	sets.WS.Quietus.SB = set_combine(sets.WS.Quietus,{
		ammo="Knobkierrie",
		head="Ratri Sallet", --need +1
		body="Dagon Breast.",
		hands="Sakpata's Gauntlets", 
		legs="Ratri Cuisses", --need +1
		feet="Sakpata's Leggings",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Chirich Ring +1",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}},
			})
	
	sets.WS['Shadow of Death'] = {
		ammo="Knobkierrie",
		head="Pixie Hairpin +1",
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
		hands="Nyame Gaunlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets",
		neck="Sanctity Necklace",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Archon Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}} --need int cape
			}
	
	sets.WS['Shadow of Death'].DEF = {
		ammo="Knobkierrie",
		head="Pixie Hairpin +1",
		body="Nyame Mail", 
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets", 
		neck="Sibyl Scarf",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Archon Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need int cape
			}
	
	sets.WS['Shadow of Death'].ATT = {
		ammo="Knobkierrie",
		head="Pixie Hairpin +1",
		body="Nyame Mail", 
		hands="Nyame Gauntlets", 
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets", 
		neck="Sibyl Scarf",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Archon Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need int cape
			}
	
	sets.WS['Vorpal Blade'] = {
		ammo="Yetshila +1",
		head={ name="Blistering Sallet +1", augments={'Path: A',}},
		body="Hjarrandi Breast.",
		hands="Flam. Manopolas +2",
		legs="Ig. Flanchard +3",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','"Dbl.Atk."+10','Phys. dmg. taken-10%',}},
			}
	
	
	sets.WS['Sanguine Blade'] = {
		ammo="Knobkierrie",
		head="Pixie Hairpin +1",
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets",
		neck="Sanctity Necklace",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Archon Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need int cape
			}
	
	sets.WS.Decimation = {
		ammo="Knobkierrie",
		head="Flam. Zucchetto +2",
		body={ name="Argosy Hauberk +1", augments={'STR+12','DEX+12','Attack+20',}},
		hands={ name="Argosy Mufflers +1", augments={'STR+20','"Dbl.Atk."+3','Haste+3%',}},
		legs="Ignominy Flanchard +3",
		feet="Flam. Gambieras +2",
		neck="Abyssal Beads +2",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear={ name="Moonshade Earring", augments={'Accuracy+4','TP Bonus +250',}},
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		left_ring="Regal Ring",
		right_ring="Niqmaddu Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','"Dbl.Atk."+10',}}
			}
    
	sets.WS.Scourge = {
		ammo="Knobkierrie",
		head={ name="Odyssean Helm", augments={'DEX+8','Pet: AGI+4','Weapon skill damage +9%','Mag. Acc.+4 "Mag.Atk.Bns."+4',}},
		body="Ignominy Cuirass +3",
		hands={ name="Odyssean Gauntlets", augments={'Accuracy+22','AGI+8','Weapon skill damage +7%','Mag. Acc.+18 "Mag.Atk.Bns."+18',}},
		legs={ name="Fall. Flanchard +3", augments={'Enhances "Muted Soul" effect',}},
		feet="Sulev. Leggings +2",
		neck="Abyssal Beads +2",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Lugra Earring +1", augments={'Path: A',}},
		right_ring="Niqmaddu Ring",
		left_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}
		
	sets.WS.Scourge.ATT = set_combine(sets.WS.Scourge,{
		ammo="Crepuscular Pebble",
		head={ name="Sakpata's Helm", augments={'Path: A',}},
		hands={ name="Sakpata's Gauntlets", augments={'Path: A',}},
		feet="Sakpata's Leggings",
			})
		
	sets.WS.Judgment = {
		ammo="Knobkierrie",
		head="Ratri Sallet", 
		body="Ignominy Cuirass +3",
		hands="Ratri Gadlings",
		legs={ name="Fall. Flanchard +3", augments={'Enhances "Muted Soul" effect',}},
		feet="Sulev. Leggings +2",
		neck="Abyssal Beads +2",
		waist={ name="Sailfi Belt +1", augments={'Path: A',}},
		left_ear="Thrud Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		right_ring="Niqmaddu Ring",
		left_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}
			}
		
	sets.WS.Judgment.ATT = set_combine(sets.WS.Judgment,{
		ammo="Knobkierrie",
		head="Sakpata's Helm",
		hands="Sakpata's Gauntlets", 
		feet="Sakpata's Leggings",
			})
			
	sets.WS['Armor Break'] = {
		ammo="Pemphredo Tathlum",
		head="Flam. Zucchetto +2",
		body="Flamma Korazin +2",
		hands="Flam. Manopolas +2",
		legs="Flamma Dirs +2",
		feet="Flam. Gambieras +2",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Eschan Stone",
		left_ear="Malignance Earring",
		right_ear="Digni. Earring",
		left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		back={ name="Ankou's Mantle", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10','Damage taken-5%',}},
			}
	
	sets.WS.Freezebite = {
		ammo="Knobkierrie",
		head="Nyame Helm",
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
		hands="Nyame Gauntlets",
		legs="Nyame Flanchard", 
		feet="Nyame Sollerets", 
		neck="Fotia Gorget",
		waist="Fotia Belt",
		left_ear="Friomisi Earring",
		right_ear={ name="Moonshade Earring", augments={'Attack+4','TP Bonus +250',}},
		left_ring="Acumen Ring",
		right_ring="Epaminondas's Ring",
		back={ name="Ankou's Mantle", augments={'STR+20','Accuracy+20 Attack+20','STR+10','Weapon skill damage +10%','Phys. dmg. taken-10%',}}, --need int cape
			}
	
	sets.WS.Freezebite.ATT = set_combine(sets.WS.Freezebite,{})
		
	sets.WS.Freezebite.DEF = set_combine(sets.WS.Freezebite,{})
		
	-- JA Sets --
	sets.JA = {}
	sets.JA["Blood Weapon"] = {body="Fallen's Cuirass +3"}
	sets.JA["Diabolic Eye"] = {hands="Fall. Fin. Gaunt. +3"}
	sets.JA["Nether Void"] = {legs="Heath. Flanchard +1"}
	sets.JA["Arcane Circle"] = {feet="Ig. Sollerets +3"}
	sets.JA["Last Resort"] = {feet="Fall. Sollerets +1"}
	sets.JA["Weapon Bash"] =  {hands="Ig. Gauntlets +3"}

	-- Waltz Set --
	sets.Waltz = {}

	sets.Precast = {    
		ammo="Staunch Tathlum +1",
		--head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
		hands="Leyline Gloves", 
		legs="Enif Cosciales",
		feet="Odyssean Greaves",
		neck="Voltsurge Torque",
		waist="Ioskeha Belt +1",
		left_ear="Etiolation Earring",
		right_ear="Odnowa Earring +1", 
		left_ring="Kishar Ring",
		right_ring="Defending Ring",
		back={ name="Ankou's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','"Fast Cast"+10','Mag. Evasion+15',}},
			}
	-- Fastcast Set --
	sets.Precast.FastCast = {
		ammo="Sapience Orb",
		--head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
		hands="Leyline Gloves", 
		legs="Enif Cosciales",
		feet="Odyssean Greaves",
		neck="Voltsurge Torque",
		waist="Ioskeha Belt +1",
		left_ear="Loquac. Earring",
		right_ear="Malignance Earring",
		left_ring="Kishar Ring",
		right_ring="Prolix Ring",
		back={ name="Ankou's Mantle", augments={'HP+60','Eva.+20 /Mag. Eva.+20','HP+20','"Fast Cast"+10','Mag. Evasion+15',}},
			}

	-- Precast Dark Magic --
	sets.Precast['Dark Magic'] = set_combine(sets.Precast.FastCast,{})

	-- Midcast Base Set --
	sets.Midcast = {
		ammo="Pemphredo Tathlum",
		head="Ig. Burgeonet +3",
		--body="Sacro Breastplate",
		hands="Leyline Gloves", 
		legs="Heath. Flanchard +1",
		feet="Ratri Sollerets +1",
		neck="Erra Pendant",
		--waist="Casso Sash",
		left_ear="Mani. Earring",
		right_ear="Malignance Earring",
		left_ring="Stikini Ring +1",
		--right_ring="Stikini Ring +1",
		back="Moonlight Cape"
			}

	-- Magic Haste Set --
	sets.Midcast.Haste = set_combine(sets.PDT,{waist="Tempus Fugit"})

	-- Dark Magic Set --
	sets.Midcast['Dark Magic'] = {
		ammo="Pemphredo Tathlum",
		head="Ig. Burgeonet +3",
		--body={ name="Carm. Sc. Mail +1", augments={'MP+80','INT+12','MND+12',}},
		--hands={ name="Fall. Fin. Gaunt. +3", augments={'Enhances "Diabolic Eye" effect',}},
		--legs={ name="Eschite Cuisses", augments={'"Mag.Atk.Bns."+25','"Conserve MP"+6','"Fast Cast"+5',}},
		feet="Ratri Sollerets +1",
		neck="Erra Pendant",
		--waist="Casso Sash",
		left_ear="Mani Earring",
		right_ear="Malignance Earring",
		right_ring="Evanescence Ring",
		left_ring="Stikini Ring +1",
		back={ name="Niht Mantle", augments={'Attack+ 13','Dark magic skill +9','"Drain" and "Aspir" potency +22',}},
			}
	
	--Global Aspir
	sets.Midcast.Aspir = set_combine(sets.Midcast['Dark Magic'],{
		ammo="Pemphredo Tathlum",
		body="Lugra Cloak +1",
		--hands={ name="Fall. Fin. Gaunt. +3", augments={'Enhances "Diabolic Eye" effect',}},
		--legs={ name="Eschite Cuisses", augments={'"Mag.Atk.Bns."+25','"Conserve MP"+6','"Fast Cast"+5',}},
		feet="Rat. Sollerets +1",
		neck="Erra Pendant",
		--waist="Casso Sash",
		left_ear="Mani Earring",
		right_ear="Malignance Earring",
		left_ring="Archon Ring",
		right_ring="Evanescence Ring",
		back={ name="Niht Mantle", augments={'Attack+ 13','Dark magic skill +9','"Drain" and "Aspir" potency +22',}},
			})
	
	--Global Drain
	sets.Midcast.Drain ={
		ammo="Pemphredo Tathlum",
		body="Lugra Cloak +1",
		--hands={ name="Fall. Fin. Gaunt. +3", augments={'Enhances "Diabolic Eye" effect',}},
		--legs={ name="Eschite Cuisses", augments={'"Mag.Atk.Bns."+25','"Conserve MP"+6','"Fast Cast"+5',}},
		feet="Rat. Sollerets +1",
		neck="Erra Pendant",
		--waist="Austerity Belt +1",
		left_ear="Mani Earring",
		--right_ear="Hirudinea Earring",
		left_ring="Archon Ring",
		right_ring="Evanescence Ring",
		back={ name="Niht Mantle", augments={'Attack+ 13','Dark magic skill +9','"Drain" and "Aspir" potency +22',}}
			}
	

	-- Absorb w/ ACC variants
	sets.Midcast.Absorb = set_combine(sets.Midcast['Dark Magic'],{back="Chuparrosa Mantle",hands="Pavor Gauntlets",})	

	sets.Midcast.Absorb.MidACC = set_combine(sets.Midcast.Absorb,{})

	sets.Midcast.Absorb.HighACC = set_combine(sets.Midcast.Absorb.MidACC,{})	

	-- Stun Sets --
	sets.Midcast.Stun = set_combine(sets.Midcast['Dark Magic'],{
		ammo="Sapience Orb",
		--head="Loess Barbuta +1",
		--body={ name="Carm. Sc. Mail +1", augments={'MP+80','INT+12','MND+12',}},
		--hands="Macabre Gaunt. +1",
		--legs={ name="Odyssean Cuisses", augments={'Accuracy+23','"Store TP"+6','Attack+12',}},
		feet="Rat. Sollerets +1",
		--neck={ name="Unmoving Collar +1", augments={'Path: A',}},
		--waist="Casso Sash",
		--left_ear="Trux Earring",
		right_ear="Cryptic Earring",
		left_ring="Stikini Ring +1",
		right_ring="Evanescence Ring",
		back={ name="Niht Mantle", augments={'Attack+ 13','Dark magic skill +9','"Drain" and "Aspir" potency +22',}},
			})
	
	sets.Midcast.Stun.MidACC = set_combine(sets.Midcast.Stun,{
		ammo="Pemphredo Tathlum",
		--head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
		--hands={ name="Fall. Fin. Gaunt. +3", augments={'Enhances "Diabolic Eye" effect',}},
		legs="Ratri Cuisses",
		--feet="Ig. Sollerets +3",
		neck="Erra Pendant",
		waist="Eschan Stone",
		left_ear="Malignance Earring",
		right_ear="Digni. Earring",
		--left_ring="Stikini Ring +1",
		right_ring="Stikini Ring +1",
		--back={ name="Ankou's Mantle", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10','Damage taken-5%',}},
			})
	
	sets.Midcast.Stun.HighACC = set_combine(sets.Midcast.Stun.MidACC,{})
	
	-- Impact Sets --
	sets.Midcast.Impact = set_combine(sets.Midcast['Elemental Magic'],{
		ammo="Aurgelmir Orb +1",
		body="Twilight Cloak",
		hands={ name="Acro Gauntlets", augments={'Accuracy+19 Attack+19','"Store TP"+5','Crit. hit damage +3%',}},
		legs={ name="Odyssean Cuisses", augments={'Accuracy+23','"Store TP"+6','Attack+12',}},
		feet="Heath. Sollerets +1",
		neck={ name="Abyssal Beads +2", augments={'Path: A',}},
		waist="Kentarch Belt +1",
		left_ear="Telos Earring",
		right_ear="Dedition Earring",
		left_ring="Chirich Ring +1",
		right_ring="Chirich Ring +1",
		back={ name="Ankou's Mantle", augments={'DEX+20','Accuracy+20 Attack+20','DEX+10','"Store TP"+10','Phys. dmg. taken-10%',}}
			})
	
	sets.Midcast.Impact.MidACC = set_combine(sets.Midcast.Impact,{})
	
	sets.Midcast.Impact.HighACC = set_combine(sets.Midcast.Impact.MidACC,{})	

	-- Endark Set --
	sets.Midcast.Endark = set_combine(sets.Midcast['Dark Magic'],{})

	-- Enfeebling Magic Set --
	sets.Midcast['Enfeebling Magic'] = {
		ammo="Pemphredo Tathlum",
		head={ name="Carmine Mask +1", augments={'Accuracy+20','Mag. Acc.+12','"Fast Cast"+4',}},
		body="Nyame Mail",
		hands="Rat. Gadlings +1",
		legs="Ratri Cuisses +1",
		feet="Ig. Sollerets +3",
		neck="Erra Pendant",
		waist="Eschan Stone",
		left_ear="Digni. Earring",
		right_ear="Malignance Earring",
		right_ring="Regal Ring",
		left_ring="Stikini Ring +1",
		back={ name="Ankou's Mantle", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10','Damage taken-5%',}}
			}
	
	-- Elemental Magic Set --
	sets.Midcast['Elemental Magic'] = {
		ammo="Seething Bomblet +1",
		head={ name="Nyame Helm", augments={'Path: B',}},
		body={ name="Fall. Cuirass +3", augments={'Enhances "Blood Weapon" effect',}},
		hands={ name="Fall. Fin. Gaunt. +3", augments={'Enhances "Diabolic Eye" effect',}},
		legs={ name="Eschite Cuisses", augments={'"Mag.Atk.Bns."+25','"Conserve MP"+6','"Fast Cast"+5',}},
		feet="Nyame Sollerets",
		neck="Sanctity Necklace",
		waist="Eschan Stone",
		right_ear="Malignance Earring",
		left_ear="Friomisi Earring",
		right_ring="Acumen Ring",
		left_ring="Stikini Ring +1",
		back={ name="Ankou's Mantle", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10','Damage taken-5%',}},
			}	
	
		-- MB Set --
	sets.MB = {
		ammo="Pemphredo Tathlum",
		head={ name="Jumalik Helm", augments={'MND+9','"Mag.Atk.Bns."+13','Magic burst dmg.+9%',}},
		body="Nyame Mail",
		hands="Nyame Gauntlets",
		legs={ name="Nyame Flanchard", augments={'Path: B',}},
		feet="Nyame Sollerets",
		neck="Sanctity Necklace",
		waist="Eschan Stone",
		left_ear="Friomisi Earring",
		right_ear="Malignance Earring",
		left_ring="Acumen Ring",
		right_ring="Locus Ring",
		back={ name="Ankou's Mantle", augments={'INT+20','Mag. Acc+20 /Mag. Dmg.+20','Magic Damage +10','"Mag.Atk.Bns."+10','Damage taken-5%',}},
			}

	-- Dread Spikes Set --
	sets.Midcast['Dread Spikes'] = {
		ammo="Staunch Tathlum +1",
		head="Ratri Sallet",
		body="Heath. Cuirass +1",
		hands="Rat. Gadlings",
		legs="Ratri Cuisses",
		feet="Rat. Sollerets +1",
		--neck={ name="Unmoving Collar +1", augments={'Path: A',}},
		waist="Eschan Stone",
		left_ear="Odnowa Earring +1", 
		right_ear="Tuisto Earring",
		left_ring="Moonlight Ring",
		right_ring="Gelatinous Ring +1", 
		back="Moonlight Cape",
			}
			
end

function pretarget(spell,action)
	if spell.action_type == 'Magic' and buffactive.silence then -- Auto Use Echo Drops If You Are Silenced --
		cancel_spell()
		send_command('input /item "Echo Drops" <me>')
	elseif spell.english == "Berserk" and buffactive.Berserk then -- Change Berserk To Aggressor If Berserk Is On --
		cancel_spell()
		send_command('Aggressor')
	elseif spell.english == "Seigan" and buffactive.Seigan then -- Change Seigan To Third Eye If Seigan Is On --
		cancel_spell()
		send_command('ThirdEye')
	elseif spell.english == "Meditate" and player.tp > 2900 then -- Cancel Meditate If TP Is Above 2900 --
		cancel_spell()
		add_to_chat(123, spell.name .. ' Canceled: ['..player.tp..' TP]')
	elseif spell.type == "WeaponSkill" and spell.target.distance > target_distance and player.status == 'Engaged' then -- Cancel WS If You Are Out Of Range --
		cancel_spell()
		add_to_chat(123, spell.name..' Canceled: [Out of Range]')
		return
-- Relic Auto-AM controls
	elseif WeaponArray[WeaponIndex] == "Apocalyse" and spell.type == "WeaponSkill" then
		if spell.english ~="Catastrophe" and not buffactive["Aftermath"] and Auto_AM == 'ON' and player.tp >999 then
			cancel_spell()
			add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Catastrophe]')
			send_command('input /ws "Catastrophe" <t>')
			return
		end
-- Mythic Auto-AM controls
	elseif WeaponArray[WeaponIndex] == "Liberator" and spell.type == "WeaponSkill" then
		if spell.english ~="Insurgency" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp >999 then
			if player.tp <3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')
				return
			elseif player.tp > 2999 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Insurgency]')
				send_command('input /ws "Insurgency" <t>')				
				return
			end
		elseif spell.english == "Insurgency" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp < 3000 then
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
			return
		end			
-- Empyrean Auto-AM controls
	elseif WeaponArray[WeaponIndex] == "Caladbolg" and spell.type == "WeaponSkill" then
		if spell.english ~="Torcleaver" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp >999 then
			if player.tp <3000 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [No aftermath active and not enough TP!]')
				return
			elseif player.tp > 2999 then
				cancel_spell()
				add_to_chat(123, spell.name..' Cancelled: [Auto-AM >>> Torcleaver]')
				send_command('input /ws "Torcleaver" <t>')				
				return
			end
		elseif spell.english == "Torcleaver" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'ON' and player.tp < 3000 then
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
			return
		end					
	elseif spell.english == "Insurgency" and not buffactive["Aftermath: Lv.3"] and Auto_AM == 'ON' then
		if player.tp <3000 then
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
			return
		elseif player.tp >2999 then
			send_command('input /ws "Insurgency" <t>')
		end			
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
	if spell.type == "WeaponSkill" then
		if player.status ~= 'Engaged' then -- Cancel WS If You Are Not Engaged. Can Delete It If You Don't Need It --
			return
		else
			equipSet = sets.WS
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end
			if Attack == 'ON' then
				equipSet = equipSet["ATT"]
			end
			if Defense == 'ON' then
				equipSet = equipSet["DEF"]
			end
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
			if elements[spell.name] and elements[spell.name]:contains(world.day_element) then
				equipSet = set_combine(equipSet,elements.equip)
			end
			if buffactive['Reive Mark'] then -- Equip Ygnas's Resolve +1 During Reive --
				equipSet = set_combine(equipSet,{neck="Ygnas's Resolve +1"})
			end
			if (spell.english == "Entropy" or spell.english == "Resolution" or spell.english == "Insurgency") and (player.tp > 2200 or buffactive.Sekkanoki) then
				if world.time <= (7*60) or world.time >= (17*60) then -- 3000 TP or Sekkanoki: Equip Lugra Earring +1 From Dusk To Dawn --
					equipSet = set_combine(equipSet,{left_ear={name="Lugra Earring +1", augments={'Path: A'}},})
				else
					equipSet = set_combine(equipSet,{left_ear={name="Lugra Earring +1", augments={'Path: A'}},}) -- 3000 TP or Sekkanoki: Equip Kokou's Earring --
				end
			end
		       if Elemental_WS_List:contains(spell.english) then
                if world.day_element == spell.element or world.weather_element == spell.element then
                    equipSet = set_combine(equipSet,sets.Obi[spell.element])
                end
            end    
			equip(equipSet)
		end
	elseif spell.type == "JobAbility" then
		if sets.JA[spell.english] then
			equip(sets.JA[spell.english])
		end
	elseif spell.action_type == 'Magic' then
		if buffactive.silence or spell.target.distance > 16+target_distance then -- Cancel Magic or Ninjutsu If You Are Silenced or Out of Range --
			cancel_spell()
			add_to_chat(123, spell.name..' Canceled: [Silenced or Out of Casting Range]')
			return
		else
			if spell.english == "Stun" then
				if buffactive.Hasso or buffactive.Seigan then -- Cancel Hasso or Seigan When You Use Stun --
					cast_delay(0.2)
					send_command('cancel Hasso,Seigan')
				end
				equip(sets.Precast.FastCast)
			elseif spell.english == 'Utsusemi: Ni' then
				if buffactive['Copy Image (3)'] then
					cancel_spell()
					add_to_chat(123, spell.name .. ' Canceled: [3 Images]')
					return
				else
					equip(sets.Precast.FastCast)
				end
			elseif spell.english == "Impact" then
				equip(set_combine(sets.Precast.FastCast,{body="Twilight Cloak"}))				
			elseif sets.Precast[spell.skill] then
				equip(sets.Precast[spell.skill])
			else
				equip(sets.Precast.FastCast)
			end
		end
	elseif spell.type == "Waltz" then
		refine_waltz(spell,action)
		equip(sets.Waltz)
	elseif spell.english == 'Spectral Jig' and buffactive.Sneak then
		cast_delay(0.2)
		send_command('cancel Sneak')
	end
	if Twilight == 'Twilight' then
		equip(sets.Twilight)
	end
end

function midcast(spell,action)
	equipSet = {}
	if spell.action_type == 'Magic' then
		equipSet = sets.Midcast
		if spell.english == "Stoneskin" then
			if buffactive.Stoneskin then
				send_command('@wait 1.7;cancel stoneskin')
			end
			equipSet = equipSet.Stoneskin
		elseif spell.english == "Sneak" then
			if spell.target.name == player.name and buffactive['Sneak'] then
				send_command('cancel sneak')
			end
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
		elseif spell.skill == 'Elemental Magic' and MB == 'ON' then
			equipSet = set_combine(equipSet,sets.MB)
		else
			if equipSet[spell.english] then
				equipSet = equipSet[spell.english]
			end
			if equipSet[AccArray[AccIndex]] then
				equipSet = equipSet[AccArray[AccIndex]]
			end
			if equipSet[spell.skill] then
				equipSet = equipSet[spell.skill]
			end
			if equipSet[spell.type] then
				equipSet = equipSet[spell.type]
			end
		end
		if spell.english:startswith('Aspir') then
			equipSet = sets.Midcast.Aspir
		end
		if spell.english:startswith('Drain') then
			equipSet = sets.Midcast.Drain
		end
		if spell.english:startswith('Absorb') then
			equipSet = sets.Midcast.Absorb
				if equipSet[AccArray[AccIndex]] then
					equipSet = equipSet[AccArray[AccIndex]]
				end						
		end		
		if spell.english == 'Impact' then
			equipSet = sets.Midcast.Impact
				if equipSet[AccArray[AccIndex]] then
					equipSet = equipSet[AccArray[AccIndex]]
				end						
		end		
		if spell.english:startswith('Drain') or spell.english:startswith('Aspir') or spell.english:startswith('Bio') then
			if world.day == "Darksday" or world.weather_element == "Dark" then -- Equip Hachirin-no-Obi On Darksday or Dark Weather --
				equipSet = set_combine(equipSet,{waist="Anrin Obi"})
			end	
		end
		if spell.english:startswith('Absorb') or spell.english:startswith('Drain') or spell.english:startswith('Aspir') then
            if buffactive["Dark Seal"] then -- Equip Aug'd Fall. Burgeonet +1 When You Have Dark Seal Up --
                equipSet = set_combine(equipSet,{head={ name="Fallen's Burgeonet +3", augments={'Enhances "Dark Seal" effect',}},
				 sub="Dark Grip",
				 main={ name="Father Time", augments={'Path: C',}},
				 body={ name="Yorium Cuirass", augments={'Mag. Acc.+10','"Drain" and "Aspir" potency +6','Phalanx +3',}},})
			end
		end
	elseif equipSet[spell.english] then
		equipSet = equipSet[spell.english]
	end
	equip(equipSet)
end

function aftercast(spell,action)
	if not spell.interrupted then
		if spell.type == "WeaponSkill" then
			send_command('wait 0.2;gs c TP')
		elseif spell.english == "Arcane Circle" then -- Arcane Circle Countdown --
			send_command('wait 260;input /echo '..spell.name..': [WEARING OFF IN 10 SEC.];wait 10;input /echo '..spell.name..': [OFF]')
		elseif spell.english == "Sleep II" then -- Sleep II Countdown --
			send_command('wait 60;input /echo Sleep Effect: [WEARING OFF IN 30 SEC.];wait 15;input /echo Sleep Effect: [WEARING OFF IN 15 SEC.];wait 10;input /echo Sleep Effect: [WEARING OFF IN 5 SEC.]')
		elseif spell.english == "Sleep" then -- Sleep Countdown --
			send_command('wait 30;input /echo Sleep Effect: [WEARING OFF IN 30 SEC.];wait 15;input /echo Sleep Effect: [WEARING OFF IN 15 SEC.];wait 10;input /echo Sleep Effect: [WEARING OFF IN 5 SEC.]')
		end
	end
	status_change(player.status)
end

function status_change(new,old)
	check_equip_lock()
	if HP == 'ON' then
		equip(sets.HP)	
	elseif Armor == 'PDT' then
		if buffactive["Hasso"] then
			equip(sets.PDT.Hasso)
		else
			equip(sets.PDT)
		end
	elseif Armor == 'MDT' then
		if buffactive["Shell"] then
			equip(sets.MDT.ShellraV)
		else
			equip(sets.MDT)
		end	
	elseif new == 'Engaged' then
		equipSet = sets.TP
		if Armor == 'Hybrid' and equipSet["Hybrid"] then
			equipSet = equipSet["Hybrid"]
		end
		if MEVA == 'ON' and equipSet["MEVA"] then
			equipSet = equipSet["MEVA"]
		end	
		if SubtleBlow == 'ON' and equipSet["SB"] then
			if buffactive.Auspice then
				equipSet = equipSet["SB"].Auspice
			else				
				equipSet = equipSet["SB"]
			end
		end	
		if equipSet[WeaponArray[WeaponIndex]] then
			equipSet = equipSet[WeaponArray[WeaponIndex]]
		end
		if equipSet[player.sub_job] then
			equipSet = equipSet[player.sub_job]
		end
		if equipSet[AccArray[AccIndex]] then
			equipSet = equipSet[AccArray[AccIndex]]
		end
		if buffactive["Aftermath: Lv.3"] and equipSet["AM3"] then
			if Rancor == 'ON' then -- Default Rancor Toggle Is Rancorous Mantle --
				equipSet = set_combine(equipSet["AM3"],sets.TP.Rancor)
			else -- Use Rancor Toggle For Atheling Mantle --
				equipSet = equipSet["AM3"]
			end
		end
		if buffactive.Aftermath and equipSet["AM"] then
			equipSet = equipSet["AM"]
		end
	       if buffactive["Last Resort"] and (((buffactive.Haste and buffactive.March) or (buffactive.Haste and buffactive.March and buffactive["Mighty Guard"])) or (buffactive.March == 2) or (buffactive[580] and buffactive.Haste) or (buffactive[580] and buffactive.Embrava) or (buffactive[580] and buffactive["Mighty Guard"]) or (buffactive[580] and buffactive.March)) and equipSet["HighHaste"] then
            equipSet = equipSet["HighHaste"]
        end              
		if buffactive["Samurai Roll"] and equipSet["STP"] and Samurai_Roll == 'ON' then
			equipSet = equipSet["STP"]
		end
		if buffactive["doom"] then
			equipSet = set_combine(equipSet,sets.Cursna)
		
		end		
		equip(equipSet)
	else
		equipSet = sets.Idle
		if equipSet[IdleArray[IdleIndex]] then
			equipSet = equipSet[IdleArray[IdleIndex]]
		end
		if equipSet[WeaponArray[WeaponIndex]] then
			equipSet = equipSet[WeaponArray[WeaponIndex]]
		end
		if equipSet[player.sub_job] then
			equipSet = equipSet[player.sub_job]
		end
		if buffactive['Reive Mark'] then -- Equip Ygnas's Resolve +1 During Reive --
			equipSet = set_combine(equipSet,{neck="Ygnas's Resolve +1"})
		end
		if world.area:endswith('Adoulin') then
			equipSet = set_combine(equipSet,{body="Councilor's Garb"})
		end
		if buffactive['Doom'] then
			equipSet = set_combine(equipSet,sets.Cursna)
		end		
		equip(equipSet)
	end
	if Twilight == 'Twilight' then
		equip(sets.Twilight)
	end
	if Terror_Mode == 'ON' then
		equip(sets.Terror)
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
	elseif buff == 'doom' then -- Doom notifications --
		if gain then
			send_command('input /p [X Doomed X]')
		else
			send_command('input /p [ Doom off! ]')
		end				
	end
	if buff == "sleep" and gain and player.hp > 200 and player.status == "Engaged" then -- Equip Berserker's Torque When You Are Asleep & Have 200+ HP --
		equip({neck="Berserker's Torque"})
	else
		if not midaction() then
			status_change(player.status)
		end
	end
end

-- In Game: //gs c (command), Macro: /console gs c (command), Bind: gs c (command) --
function self_command(command)
-- Default/global functions:
	if command == 'updategear' then
		status_change(player.status)
		add_to_chat(158,'Auto Update: [Gear]')
	elseif command == 'stylelock' then
		set_lockstyle()
		add_to_chat(158,'Auto Update: [Lockstyle]')
-- Mode/Array toggle funtions:
	elseif command == 'idle' then -- Idle Toggle --
		IdleIndex = (IdleIndex % #IdleArray) + 1
		add_to_chat(158,'Idle Set: '..IdleArray[IdleIndex])
		status_change(player.status)		
	elseif command == 'weap' then -- Weapon Toggle --
		WeaponIndex = (WeaponIndex % #WeaponArray) + 1
		add_to_chat(158,'Main Weapon: '..WeaponArray[WeaponIndex])
		status_change(player.status)
	elseif command == 'acc' then -- Accuracy Toggle --
		AccIndex = (AccIndex % #AccArray) + 1
		add_to_chat(158,'Accuracy Level: '..AccArray[AccIndex])
		status_change(player.status)
	elseif command == 'attmode' then -- Attack Toggle --
		if Attack == 'ON' then
			Attack = 'OFF'
			add_to_chat(123,'Attack: [OFF]')
		else
			Attack = 'ON'
			add_to_chat(158,'Attack: [ON]')
		end
	elseif command == 'defmode' then -- Defense Toggle --
		if Defense == 'ON' then
			Defense = 'OFF'
			add_to_chat(123,'Defense: [OFF]')
		else
			Defense = 'ON'
			add_to_chat(158,'Defense: [ON]')
		end
		status_change(player.status)		
	elseif command == 'hybrid' then -- Hybrid Toggle --
		if Armor == 'Hybrid' then
			Armor = 'None'
			add_to_chat(123,'Hybrid Mode: [Disabled]')
		else
			Armor = 'Hybrid'
			add_to_chat(158,'Hybrid Set: '..AccArray[AccIndex])
		end
		status_change(player.status)
	elseif command == 'pdt' then -- PDT Toggle --
		if Armor == 'PDT' then
			Armor = 'None'
			add_to_chat(123,'PDT Set: [Unlocked]')
		else
			Armor = 'PDT'
			add_to_chat(158,'PDT Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'mdt' then -- MDT Toggle --
		if Armor == 'MDT' then
			Armor = 'None'
			add_to_chat(123,'MDT Set: [Unlocked]')
		else
			Armor = 'MDT'
			add_to_chat(158,'MDT Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'seigan' then -- Seigan Toggle --
		if Seigan == 'ON' then
			Seigan = 'OFF'
			add_to_chat(123,'Seigan Set: [Unlocked]')
		else
			Seigan = 'ON'
			add_to_chat(158,'Seigan Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'third' then -- Third Eye Toggle --
		if Third_Eye == 'ON' then
			Third_Eye = 'OFF'
			add_to_chat(123,'Third Eye Set: [Unlocked]')
		else
			Third_Eye = 'ON'
			add_to_chat(158,'Third Eye Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'hp' then -- HP Toggle --
		if HP == 'ON' then
			HP = 'OFF'
			add_to_chat(123,'HP Set: [Unlocked]')
		else
			HP = 'ON'
			add_to_chat(158,'HP Set: [Locked]')
		end
		status_change(player.status)	
	elseif command == 'meva' then -- MEVA Toggle --
		if MEVA == 'ON' then
			MEVA = 'OFF'
			add_to_chat(123,'MEVA Mode: [Disabled]')
		else
			MEVA = 'ON'
			add_to_chat(158,'MEVA Mode: '..AccArray[AccIndex])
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
	elseif command == 'samroll' then -- SAM Roll Toggle --
		if Samurai_Roll == 'ON' then
			Samurai_Roll = 'OFF'
			add_to_chat(123,'SAM Roll: [OFF]')
		else
			Samurai_Roll = 'ON'
			add_to_chat(158,'SAM Roll: [ON]')
		end
		status_change(player.status)
	elseif command == 'subtle' then -- SAM Roll Toggle --
		if SubtleBlow == 'ON' then
			SubtleBlow = 'OFF'
			add_to_chat(123,'Subtle Blow: [OFF]')
		else
			SubtleBlow = 'ON'
			add_to_chat(158,'Subtle Blow: [ON]')
		end
		status_change(player.status)		
	elseif command == 'chains' then -- SkillchainMode Toggle --
		if SkillchainMode == 'ON' then
			SkillchainMode = 'OFF'
			add_to_chat(123,'Skillchain Mode: [OFF]')
		else
			SkillchainMode = 'ON'
			add_to_chat(158,'Skillchain Mode: [ON]')
		end
		status_change(player.status)		
	elseif command == 'terror' then -- Terror Toggle --
		if Terror_Mode == 'ON' then
			Terror_Mode = 'OFF'
			add_to_chat(123,'Terror Set: [Unlocked]')
		else
			Terror_Mode = 'ON'
			add_to_chat(158,'Terror Set: [Locked]')
		end
		status_change(player.status)
	elseif command == 'twilight' then -- Twilight Toggle --
		if Twilight == 'Twilight' then
			Twilight = 'None'
			add_to_chat(123,'Twilight Set: [Unlocked]')
		else
			Twilight = 'Twilight'
			add_to_chat(158,'Twilight Set: [locked]')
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
	elseif command == 'distance' then -- Distance Toggle --
		if player.target.distance then
			target_distance = math.floor(player.target.distance*10)/10
			add_to_chat(158,'Distance: '..target_distance)
		else
			add_to_chat(123,'No Target Selected')
		end
	elseif command == 'TP' then
		add_to_chat(158,'TP Return: ['..tostring(player.tp)..']')
	elseif command:match('^SC%d$') then
		send_command('//'..sc_map[command])
	end
end

function check_equip_lock() -- Lock Equipment Here --
	if player.equipment.left_ring == "Warp Ring" or player.equipment.left_ring == "Capacity Ring" or player.equipment.right_ring == "Warp Ring" or player.equipment.right_ring == "Capacity Ring" then
		disable('ring1','ring2')
	elseif player.equipment.back == "Mecisto. Mantle" or player.equipment.back == "Aptitude Mantle +1" or player.equipment.back == "Aptitude Mantle" then
		disable('back')
	else
		enable('ring1','ring2','back')
	end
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

function select_default_macro_book()
	-- Default macro set/book
	if player.sub_job == 'WAR' then
		set_macro_page(3, 4)
	elseif player.sub_job == 'SAM' then
		set_macro_page(3, 4)
	elseif player.sub_job == 'NIN' then
		set_macro_page(3, 4)
	elseif player.sub_job == 'DNC' then
		set_macro_page(3, 4)
	elseif player.sub_job == 'SCH' then
		set_macro_page(3, 4)
	else
		set_macro_page(3, 4)
	end
end