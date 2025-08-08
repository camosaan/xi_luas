function get_sets()
				sets.Lock = {}
				sets.Lock.index = {'Unlocked','Locked'}
				Lock_ind = 1
                --TP Sets--
				sets.TP = {           
                                    ammo="Hydrocera",
                                    head="Telchine Cap",
                                    body="Ayanmo Corazza +2",
                                    hands="Bunzi's Gloves",
                                    legs="Telchine Braconi",
                                    feet="Nyame Sollerets",
                                    waist="Windbuffet Belt +1",
                                    neck="Clotharius Torque",
                                    ear1="Telos Earring",
                                    ear2="Cessance Earring",
                                    ring1="Ilabrat Ring",
                                    ring2="Petrov Ring",
                                    }
                sets.TP.index = {'TP','Acc', 'DT'}
                TP_ind = 1
                --offensive melee set
                sets.TP.TP = {}                                                                                                      
				sets.TP.Acc = {           
                                    ammo="Hydrocera",
                                    head="Telchine Cap",
                                    body="Nyame Mail",
                                    hands="Nyame Gauntlets",
                                    legs="Telchine Braconi",
                                    feet="Nyame Sollerets",
                                    waist="Windbuffet Belt +1",
                                    neck="Clotharius Torque",
                                    ear1="Telos Earring",
                                    ear2="Cessance Earring",
                                    ring1="Ilabrat Ring",
                                    ring2="Petrov Ring",
                                    }  
									 
                --MDT melee set
				sets.TP.DT = {           
                                    ammo="Hydrocera",
                                    head="Telchine Cap",
                                    body="Nyame Mail",
                                    hands="Nyame Gauntlets",
                                    legs="Telchine Braconi",
                                    feet="Nyame Sollerets",
                                    waist="Windbuffet Belt +1",
                                    neck="Clotharius Torque",
                                    ear1="Telos Earring",
                                    ear2="Cessance Earring",
                                    ring1="Ilabrat Ring",
                                    ring2="Petrov Ring",
                                    }
				
				sets.Wep = {}
				sets.Wep.index = {'Mpaca','Yagrush','Max','Malig'}
				Wep_ind = 1
				sets.Wep.Max = {main="Maxentius",sub={ name="Ammurapi Shield",priority=-1}}
				sets.Wep.Mpaca = {main="Mpaca's Staff",sub={ name="Enki Strap",priority=-1}}
				sets.Wep.Yagrush = {main="Yagrush",sub={ name="Genmei Shield",priority=-1}}
				sets.Wep.Malig = {main="Malignance Pole",sub={ name="Enki Strap",priority=-1}}

				sets.Nuke = {}
				sets.Nuke.index = {'Free', 'Burst'}
				Nuke_ind = 1
				
				sets.Nuke.Free = {
    							    main="Bunzi's Rod",
    							    sub="Ammurapi Shield",
    							    head="Nyame Helm";
    							    body="Nyame Mail",
   							        hands="Bunzi's Gloves",
     							    legs="Nyame Flanchard",
    							    neck="Nyame Sollerets",
    							    ear1="Regal Earring",
									ear2="Hecate's Earring",
									ring1="Freke Ring",
    							    ring2="Stikini Ring +1",
    							    waist="Hachirin-no-Obi",
									back="Disperser's Cape",
									}
				sets.Nuke.Burst = set_combine(sets.Nuke.Free,{
							        ring1="Mujin Band", --(5)
									})

                --Weaponskill Sets--
                sets.WS = {           
                                    ammo="Hydrocera",
									head="Nyame Helm",
									body="Nyame Mail",
									hands="Nyame Gauntlets",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets",
                                    waist="Fotia Belt",
                                    neck="Fotia Gorget",
                                    ear1="Moonshade Earring",
                                    ear2="Regal Earring",
                                    ring2="Stikini Ring +1",
                                    ring1="Metamorph Ring +1",
                                    }
									  
                sets.WS.Halo = {           
                                    ammo="Hydrocera",
									head="Nyame Helm",
									body="Nyame Mail",
									hands="Nyame Gauntlets",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets",
                                    waist="Fotia Belt",
                                    neck="Fotia Gorget",
                                    ear1="Moonshade Earring",
                                    ear2="Regal Earring",
                                    ring2="Stikini Ring +1",
                                    ring1="Metamorph Ring +1",
                                    } 

                sets.WS.Myrkr = {           
                                    ammo="Hydrocera", --
                                    head="Vanya Hood", --
                                    body="Piety Bliaut +3", --
                                    hands="Nyame Gauntlets", --
                                    legs="Nyame Flanchard", --
                                    feet="Ebers Duckbills +1", --
                                    neck="Sanctity Necklace", --
                                    ear1="Gifted Earring", --
                                    ear2="Etiolation Earring",
                                    ring1="Mephitas's Ring +1", --
                                    ring2="Mephitas's Ring", --
                                    back="Altruistic Cape", --
                                    waist="Shinjutsu-no-Obi", --
                                    }
									
                sets.WS.Magic = {
									ammo="Ghastly Tathlum +1",
									head="Nyame Helm",
									body="Nyame Mail",
									hands="Nyame Gauntlets",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets",
									neck="Saevus Pendant +1",
									ear1="Regal Earring",
									ear2="Malignance Earring",
									ring1="Freke Ring",
									ring2="Metamorph Ring +1",
									waist="Acuity Belt +1",
									}
				
				
                --full PDT set for when stunned, etc.
				sets.Utility = {}
				sets.Utility.index = {'DT','Refresh'}
                Utility_ind = 1
                sets.Utility.DT = {--44 DT, R4
									ammo={name="Homiliary",priority=-1}, --R1
									head="Nyame Helm", --7
									body={name="Piety Bliaut +3",priority=1}, --R3
									hands={name="Bunzi's Gloves",priority=1}, --7
									legs={name="Nyame Flanchard",priority=1}, --8
									feet={name="Nyame Sollerets",priority=1}, --7
									neck="Elite Royal Collar", --5
									ear1="Gifted Earring",
									ear2={name="Etiolation Earring",priority=1},
									ring1="Defending Ring", --10
									ring2="Shneddick Ring",
									waist="Fucho-no-obi",
        }
                sets.Utility.Refresh = {--12DT, R7
									ammo={name="Homiliary",priority=-1}, --R1
									head="Inyanga Tiara +2", --R2
									body={name="Piety Bliaut +3",priority=1}, --R3
									hands="Inyanga Dastanas +2", 
									legs="Inyanga Shalwar +2", 
									feet={name="Nyame Sollerets",priority=1}, --7
									neck="Elite Royal Collar", --5
									ear1="Gifted Earring",
									ear2={name="Etiolation Earring",priority=1},
									ring1="Stikini Ring +1", --R1
									ring2="Shneddick Ring",
									waist="Fucho-no-obi",
        }

                sets.Idle = set_combine(sets.Utility.DT,{ring2="Shneddick Ring"})
				sets.Idle.Load = set_combine(sets.Idle,{main="Mpaca's Staff",sub="Enki Strap"})
                --Job Ability Sets--
                --Precast Sets--
                --Fast Cast set
                sets.precast = set_combine(sets.Utility.DT,{ --75
									main="Cath Palug Hammer", --7
									sub="Ammurapi Shield", --
									ammo="Sapience Orb", --2
									head={name="Vanya Hood",priority=1}, --10
									body="Zendik Robe", --13
									hands="Gendewitha Gages +1", --7
									legs="Ayanmo Cosciales +2", --6
									feet="Navon Crackows", --5
									neck={name="Cleric's Torque +1",priority=1}, --5
									ear1="Malignance Earring", --4
									ear2="Etiolation Earring", --1
									ring1="", --MP
									ring2="", --
									back="Alaunus's Cape", --10
									waist="Embla Sash", --5
								})
				sets.midcast = {}
    			sets.midcast.ConserveMP = set_combine(sets.Utility.DT, {
    							    -- main="",
    							    -- sub="",
									ammo="Pemphredo Tathlum",
     							    head="Vanya Hood",
    							    --body="",
    							    --hands="",
    							    legs="Miasmic Pants",
    							    feet="Medium's Sabots",
									neck={name="Deviant Necklace",priority=-1},
									ear1="Gifted Earring",
    							    ear2="Magnetic Earring",
   							        -- back="",
    							    -- waist="",
        })
				sets.midcast.Duration = set_combine(sets.midcast.ConserveMP,{
									main="Gada",
									sub="Ammurapi Shield",
									head="Telchine Cap",   
									body="Telchine Chasuble",
									hands="Telchine Gloves",     
									waist="Embla Sash",
									legs="Telchine Braconi",
									feet="Telchine Pigaches",
								})
				sets.midcast.Enhancing = set_combine(sets.midcast.Duration,{ --504 without Light Arts
									head="Befouled Crown",
									legs="Piety Pantaloons +3",
								})
				sets.midcast.EnhancingBar = set_combine(sets.midcast.Enhancing,{ 
									main="Beneficus",
									sub="Ammurapi Shield",
									head="Ebers Cap +1",
									body="Ebers Bliaut +1",
									hands="Ebers Mitts +1",
									legs="Piety Pantaloons +3",
									feet="Ebers Duckbills +1",
									ring2="Stikini Ring +1",
								})
				sets.midcast.Regen = set_combine(sets.midcast.Duration,{
									main="Bolelabunga",
									sub="Ammurapi Shield",
									head="Inyanga Tiara +2",
									body="Piety Bliaut +3",
									hands="Ebers Mitts +1", -- Duration
									legs="Theophany Pantaloons +1",
									-- feet="",
									})	
				sets.midcast.Cure = set_combine(sets.midcast.ConserveMP,{
    							    main="Queller Rod", --15 --Chatoyant is 10
    							    sub="Genmei Shield", --
    							    -- ammo="",
									head="Kaykaus Mitra +1", --11, CII 2, E-6
    							    body={name="Ebers Bliaut +1",priority=1}, -- H24 Solace +14
    							    hands="Kaykaus Cuffs +1", -- 11/E-6
    							    legs="Ebers Pantaloons +1", --
    							    feet={name="Kaykaus Boots +1",priority=1}, -- 11, CII 2, E-12
    							    neck="Cleric's Torque +1", -- 7/-14
    							    -- ear1="",
    							    -- ear2="",
    							    --ring1="",
    							    ring2="Lebeche Ring", -- 3/-5
    							    back="Alaunus's Cape", -- H5
    							    -- waist="",
									})
				
				sets.midcast.CureWeather = set_combine(sets.midcast.Cure,{
									main={name="Chatoyant Staff",priority=-1},
									sub={name="Thrace Strap",priority=-2},
									waist="Hachirin-no-Obi",})
				sets.midcast.Status = set_combine(sets.precast,{main="Yagrush",sub={name="Ammurapi Shield", priority=-1}})
				sets.midcast.Cursna = set_combine(sets.midcast.Status,{
									-- main="",
									-- sub="",
									-- body="",
									hands="Piety Mitts +1", --15
									legs="Theophany Pantaloons +1", --15
									feet="Gendewitha Galoshes +1", --10
									neck="Debilis Medallion", --15
									-- ear1="",
									---ear2="",
									ring2="Stikini Ring +1",
									ring1="Haoma's Ring", --15
									back="Alaunus's Cape", --25
									-- waist="",
									})
				sets.midcast.Enfeeble = set_combine(sets.Utility.DT,{
									main="Contemplator +1",
									sub="Enki Strap",
									ammo="Pemphredo Tathlum",
									head="Befouled Crown";
									body="Theophany Bliaut +3",
									hands="Kaykaus Cuffs +1",
									-- legs="",
									feet="Piety Duckbills +1",
									-- neck="",
									ear1="Malignance Earring",
									ear2="Regal Earring",
									ring2="Stikini Ring +1",
									-- ring2=,
									back="Alaunus's Cape",
									waist="Acuity Belt +1",
									})
				sets.midcast.Enfeeble.Ele = set_combine(sets.midcast.Enfeeble)
				sets.midcast.Dark = {
									head="Pixie Hairpin +1",
									ring1="Archon Ring",
									ring2="Evanescence Ring",
									}
				sets.midcast.Drain = set_combine(sets.midcast.Dark, {
									main="Rubicundity",
									sub="Ammurapi Shield",
							        waist="Fucho-no-obi",
							        })
				--initial macro/lockstyle call
				set_macro_lock()
                ShadowType = 'None'
end

function set_macro_lock()
		enable('main','sub','range')
		windower.send_command('lua r xivcrossbar')
		windower.send_command('du blinking self all off')
		windower.send_command('wait 3; org get')
		windower.send_command('wait 3; lua i xivcrossbar set_active_environment utility')
		windower.send_command('wait 5; gs equip sets.Idle.Load')
		send_command('wait 6; input /lockstyleset 6')
end


--the following section looks at the weather/day to see if the Hachirin-no-Obi is worth using
--add the following line to a section to have it check the element and equip the obi:
-->>>  mid_obi(spell.element,spell.name)
-- function mid_obi(spell)
            -- if spell.element == world.weather_element and (get_weather_intensity() == 2 and spell.element ~= elements.weak_to[world.day_element]) then
                -- equip({waist="Hachirin-no-Obi"})
            -- Target distance under 1.7 yalms.
            -- elseif spell.target.distance < (1.7 + spell.target.model_size) then
                -- equip({waist="Orpheus's Sash"})
            -- Matching day and weather.
            -- elseif spell.element == world.day_element and spell.element == world.weather_element then
                -- equip({waist="Hachirin-no-Obi"})
            -- Target distance under 8 yalms.
            -- elseif spell.target.distance < (8 + spell.target.model_size) then
                -- equip({waist="Orpheus's Sash"})
            -- Match day or weather.
            -- elseif spell.element == world.day_element or spell.element == world.weather_element then
                -- equip({waist="Hachirin-no-Obi"})
            -- end
-- end
                
function precast(spell,abil)
        --equips favorite weapon if disarmed
		if spell.action_type == 'Magic' and buffactive['Silence'] then 
			cancel_spell()
			send_command('input /item "Echo Drops" <me>')     
			add_to_chat(8, '****** ['..spell.name..' CANCELED - Using Echo Drops] ******')
			return   		
		end			
		if spell.type == 'WeaponSkill' then 
			if spell.name == 'Black Halo' then
				equip(sets.WS.Halo)
					if player.tp == 3000 then
						equip({ear1="Telos Earring"})
					end
			elseif spell.name == "Myrkr" then
				equip(sets.WS.Myrkr)
			else
				equip(sets.WS)
			end
        end
		if spell.name == "Benediction" then
			equip({body="Piety Bliaut +3"})
		end
		if spell.name == "Martyr" then
			equip({hands="Piety Mitts +1"})
		end
		if spell.name == "Devotion" then
			equip({head="Piety Cap +1"})
		end
        --prevents casting Utsusemi if you already have 3 or more shadows
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
        if spell.action_type == 'Magic' then 
                equip(sets.precast)
		end
		if spell.name == 'Dispelga' then 
			equip({main="Daybreak",sub={name="Ammurapi Shield",priority=-1}})  		
		end
end            
  
function midcast(spell,act,arg) 
	if spell.skill == 'Enhancing Magic' then
		if string.find(spell.name,'Bar') then
			equip(sets.midcast.EnhancingBar)
		elseif string.find(spell.name,'Boost') then
			equip(sets.midcast.Enhancing)
		else
			equip(sets.midcast.Duration)
		end
		if string.find(spell.name,'Regen') then
			equip(sets.midcast.Regen)
		elseif spell.name == "Refresh" then
			equip({waist="Gishdubar Sash"})
		elseif spell.name == "Stoneskin" then
			equip({neck="Nodens Gorget",waist="Seigel Sash"})
		elseif spell.name == 'Erase' then
			equip(sets.midcast.Status, {neck="Cleric's Torque +1"})
		elseif spell.name == 'Auspice' then
			equip({feet="Ebers Duckbills +1"})
		else
		end
	end
	if spell.skill == 'Healing Magic' then
		if string.find(spell.name,'Curaga') then
			equip(sets.midcast.Cure, {body="Theophany Bliaut +3"})
		elseif string.find(spell.name,'Cur') and buffactive['Afflatus Solace'] then
			equip(sets.midcast.Cure, {body="Ebers Bliaut +1"})
		elseif string.find(spell.name,'Cur') then
			equip(sets.midcast.Cure)
		end
		if (spell.element == world.day_element or spell.element == world.weather_element) then
			equip(sets.midcast.CureWeather)
		end
		if string.find(spell.name,'na') then
			if spell.name == 'Cursna' then
				equip(sets.midcast.Cursna)
			elseif spell.name == 'Esuna' then
				if spell.name == 'Esuna' and buffactive['Afflatus Misery'] then
					equip(sets.midcast.Status, {main="Piety Wand", sub="Genmei Shield"})
				else
				end
			else
				equip(sets.midcast.Status)
			end
			if buffactive['Divine Caress'] then
				equip({hands="Ebers Mitts +1"})
			end
		end
	end
	if spell.skill == 'Elemental Magic' then
			equip(sets.Nuke,sets.Nuke[sets.Nuke.index[Nuke_ind]])
			if (spell.element == world.day_element or spell.element == world.weather_element) then
				equip({waist="Hachirin-no-Obi"})
			end
	end
	if spell.name == "Shock" or
	spell.name == "Rasp" or
	spell.name == "Choke" or
	spell.name == "Frost" or
	spell.name == "Burn" or
	spell.name == "Drown" then
		equip(sets.midcast.Enfeeble.Ele)
	end
	if spell.skill == "Divine Magic" then
		if string.find(spell.name,'Banish') or string.find(spell.name,'Holy') then
			equip(sets.Nuke,sets.Nuke[sets.Nuke.index[Nuke_ind]])
		end
		if (spell.element == world.day_element or spell.element == world.weather_element) then
			equip(sets.midcast.CureWeather)
		end
	end
	if spell.skill == "Dark Magic" then
			if string.find(spell.name,'Aspir') or
			string.find(spell.name,'Drain') then
				equip(sets.Nuke,sets.Nuke[sets.Nuke.index[Nuke_ind]],sets.midcast.Drain)
					if (spell.element == world.day_element or spell.element == world.weather_element) then
						equip({waist="Hachirin-no-Obi"})
					end
			elseif string.find(spell.name,'Bio') or
				spell.name == "Stun" then
				equip(sets.midcast.Enfeeble)
			elseif spell.name == "Klimaform" then
				equip(sets.midcast.Duration)
			end
	end
	if spell.name == "Dispelga" then
		equip(sets.midcast.Enfeeble,{main="Daybreak",sub={name="Ammurapi Shield",priority=-1}})
	end
end
function aftercast(spell)
        equip_current()
end
 
function status_change(new,old)
    equip_current()
end 
  
function equip_TP()
    equip(sets.TP,sets.TP[sets.TP.index[TP_ind]])
        --equips offensive gear despite being on defensive set if you have shadows
        --equip defensive gear when hit with terror/petrify/stun/sleep
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
		if buffactive['curse'] or buffactive['doom'] then
                equip({waist="Gishdubar Sash"})
				else
        end
        --equip Frenzy Sallet (will wake you up) if engaged, slept, and over 100 HP
        if buffactive.sleep and player.hp > 100 then 
            equip({})
        end
end
 
function equip_idle()
    equip(sets.Utility,sets.Utility[sets.Utility.index[Utility_ind]])
        --auto-equip defensive gear when hit with terror/petrify/stun/sleep
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
        if buffactive['Sublimation: Activated'] then
                equip({waist="Embla Sash"})
        end
end
 
function buff_change(buff,gain)
    local buff = string.lower(buff)
        if buff == "terror" or buff == "petrification" or buff == "stun" or buff == "sleep" then
            if gain then  
                equip(sets.Utility.DT)
                if buff == "sleep" and player.hp > 100 and player.status == "Engaged" then 
                equip({})
                end
            else 
            equip_current()
            end
        end
end

function equipWeapon()
	    equip(sets.Wep,sets.Wep[sets.Wep.index[Wep_ind]])
end

function lockWeapon()
		Lock_ind = Lock_ind +1
        if Lock_ind > #sets.Lock.index then Lock_ind = 1 end
		if Lock_ind == 2 then disable('main','sub')
		else enable('main','sub')
		end
		send_command('@input /echo <----- Weapon '..sets.Lock.index[Lock_ind]..'! ----->')
end
		 
function equip_current()
        if player.status == 'Engaged' then
        equip_TP()
        else
        equip_idle()
        end
		equipWeapon()		
end
             
function self_command(command)
        if command == 'toggle TP set' then -- /console gs c toggle TP set
                TP_ind = TP_ind +1
                if TP_ind > #sets.TP.index then TP_ind = 1 end
                send_command('@input /echo <----- '..sets.TP.index[TP_ind]..' Set Active! ----->')
        end
        if command == 'toggle Utility set' then -- /console gs c toggle TP set
                Utility_ind = Utility_ind +1
                if Utility_ind > #sets.Utility.index then Utility_ind = 1 end
                send_command('@input /echo <----- Idle in '..sets.Utility.index[Utility_ind]..' Mode! ----->')
        end
		if command == 'Lock' then
			lockWeapon()
			equip_current()
		end
        if command == 'Yagrush' then
			Wep_ind = 2
		elseif command == 'Mpaca' then
			Wep_ind = 1
		elseif command == 'Max' then
			Wep_ind = 3
		elseif command == 'Malig' then
			Wep_ind = 4
		end
		equip_current()
end