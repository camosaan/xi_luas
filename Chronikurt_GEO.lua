function get_sets()
				sets.Lock = {}
				sets.Lock.index = {'Unlocked','Locked'}
				Lock_ind = 1
                --TP Sets--
				sets.TP = {           
                                    head="Telchine Cap",
                                    body="Nyame Mail",
                                    hands="Nyame Gauntlets",
                                    legs="Telchine Braconi",
                                    feet="Nyame Sollerets",
                                    waist="Windbuffet Belt +1",
                                    neck="Clotharius Torque",
                                    ear1="Telos Earring",
                                    ear2="Cessance Earring",
                                    ring1="Jhakri Ring",
                                    ring2="Petrov Ring",
                                    back="Engulfer Cape +1",
                                    }
                sets.TP.index = {'TP','Acc', 'DT'}
                TP_ind = 1
                --offensive melee set
                sets.TP.TP = {}                                                                                                      
				sets.TP.Acc = {           
                                    head="Telchine Cap",
                                    body="Nyame Mail",
                                    hands="Nyame Gauntlets",
                                    legs="Telchine Braconi",
                                    feet="Nyame Sollerets",
                                    waist="Windbuffet Belt +1",
                                    neck="Clotharius Torque",
                                    ear1="Telos Earring",
                                    ear2="Cessance Earring",
                                    ring1="Jhakri Ring",
                                    ring2="Petrov Ring",
                                    back="Engulfer Cape +1",
                                    }  
									 
                --MDT melee set
				sets.TP.DT = {           
                                    head="Telchine Cap",
                                    body="Nyame Mail",
                                    hands="Nyame Gauntlets",
                                    legs="Telchine Braconi",
                                    feet="Nyame Sollerets",
                                    waist="Windbuffet Belt +1",
                                    neck="Clotharius Torque",
                                    ear1="Telos Earring",
                                    ear2="Cessance Earring",
                                    ring1="Jhakri Ring",
                                    ring2="Petrov Ring",
                                    back="Engulfer Cape +1",
                                    }
				
				sets.Wep = {}
				sets.Wep.index = {'Idris', 'Mpaca','Max',}
				Wep_ind = 1
				sets.Wep.Max = {main="Maxentius",sub={ name="Ammurapi Shield",priority=-1}}
				sets.Wep.Mpaca = {main="Mpaca's Staff",sub={ name="Kaja Grip",priority=-1}}
				sets.Wep.Idrus = {main="Idris",sub={ name="Genmei Shield",priority=-1}}

				sets.Nuke = {}
				sets.Nuke.index = {'Free', 'Burst'}
				Nuke_ind = 1
				
				sets.Nuke.Free = {
									main="Bunzi's Rod",
									sub="Ammurapi Shield",
									head="Agwu's Cap",
									body="Agwu's Robe",
									hands="Agwu's Gages",
									legs="Agwu's Slops",
									feet="Agwu's Pigaches",
									neck="Saevus Pendant +1",
									ear1="Regal Earring",
									ear2="Malignance Earring",
									ring1="Freke Ring",
									ring2="Metamorph Ring +1",
									waist="Acuity Belt +1",
									}
				sets.Nuke.Burst = set_combine(sets.Nuke.Free,{
									ring2="Mujin Band",
									})
				-- sets.Nuke.OA = {
									-- main="Bunzi's Rod",
									-- sub="Ammurapi Shield",
									-- ammo="Seraphic Ampulla",
									-- head="Mallquis Chapeau +2",
									-- body="Spaekona's Coat +3",
									-- hands={ name="Merlinic Dastanas", augments={'"Occult Acumen"+11',}},
									-- legs="Perdition Slops",
									-- feet={ name="Merlinic Crackows", augments={'"Occult Acumen"+11',}},
									-- neck="Sorcerer's Stole +1",
									-- ear1="Telos Earring",
									-- ear2="Dedition Earring",
									-- ring1="Rajas Ring",
									-- ring2="Crepuscular Ring",
									-- back={ name="Taranus's Cape", augments={'"Store TP"+10',}},
									-- waist="Oneiros Rope",
									-- }

                --Weaponskill Sets--
                sets.WS = {           
									head="Nyame Helm",
									body="Nyame Mail",
									hands="Nyame Gauntlets",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets",
                                    waist="Fotia Belt",
                                    neck="Fotia Gorget",
                                    ear1="Moonshade Earring",
                                    ear2="Regal Earring",
                                    ring1="Stikini Ring +1",
                                    ring2="Metamorph Ring +1",
                                    }
									  
                sets.WS.Halo = {           
									head="Nyame Helm",
									body="Nyame Mail",
									hands="Nyame Gauntlets",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets",
                                    waist="Fotia Belt",
                                    neck="Sorcerer's Stole +1",
                                    ear1="Moonshade Earring",
                                    ear2="Regal Earring",
                                    ring1="Stikini Ring +1",
                                    ring2="Metamorph Ring +1",
                                    } 
									
                sets.WS.Magic = {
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
                sets.Utility.DT = {
							        main="Idris",
							        sub="Genmei Shield",  --10
							        range="Dunna", --3
							        head="Befouled Crown", --R1
							        body="Jhakri Robe +2", --R4
							        hands="Nyame Gauntlets", --7
							        legs="Nyame Flanchard", --8
							        feet="Mallquis Clogs +2", --MP
							        neck="Elite Royal Collar", --5
							        ear1="Gifted Earring",
							        ear2="Etiolation Earring",
									ring1="Defending Ring", --10
									ring2="Gelatinous Ring", --7
									back="Engulfer's Cape +1",
									waist="Fucho-no-obi",
									}
				sets.Utility.Luopan = {
							        main="Idris",
							        sub="Genmei Shield",  --10
									range="Dunna",
							        head="Azimuth Hood +1", --R1
							        body="Jhakri Robe +2", --R4
							        hands="Nyame Gauntlets", --7
							        legs="Nyame Flanchard", --8
							        feet="Mallquis Clogs +2", --MP
							        neck="Bagua Charm +1", --5
							        ear1="Rimeice Earring",
							        ear2="Etiolation Earring",
									ring1="Defending Ring", --10
									ring2="Gelatinous Ring", --7
									back="Nantosuelta's Cape",
									waist="Isa Belt",
									}
                sets.Idle = set_combine(sets.Utility.DT,{ring2="Shneddick Ring"})
				sets.Idle.Load = set_combine(sets.Idle)
                --Job Ability Sets--
                --Precast Sets--
                --Fast Cast set
                sets.precast = set_combine(sets.Utility.DT,{ --65
									head="Vanya Hood", --10
									neck="Voltsurge Torque", --4
									ear1="Gifted Earring",
									ear2="Etiolation Earring", --1   
									body="Zendik Robe", --13
									hands="Gendewitha Gages +1", --7
									ring1="Supershear Ring",
									ring2="Kishar Ring", --4
									waist="Embla Sash", --5
									legs="Ayanmo Cosciales +2", --6
									feet="Navon Crackows", --5
								})
				sets.midcast = {}
				sets.midcast.Duration = set_combine(sets.Utility.DT,{
									main="Gada",
									sub="Ammurapi Shield",
									head="Telchine Cap",   
									body="Telchine Chasuble",
									hands="Telchine Gloves",
									waist="Embla Sash",
									legs="Telchine Braconi",
									feet="Telchine Pigaches",
								})
				sets.midcast.Geo = set_combine(sets.Utility.DT,{
									main="Idris",
									sub="Ammurapi Shield",
									range="Dunna",
									head="Azimuth Hood +1",
									neck="Bagua Charm +1",
									body="Bauga Tunic +1",
									hands="Geomancy Mitaines +1",
									ring1="Stikini Ring +1",
									waist="Embla Sash",
									legs="Azimuth Tights +1",
									feet="Medium's Sabots",
									back="Nantosuelta's Cape",
								})
				sets.midcast.Indi = set_combine(sets.midcast.Geo,{
									legs="Bagua Pants +1",
								})
				sets.midcast.Enhancing = set_combine(sets.midcast.Duration,{
									neck="Melic Torque",
									ear1="Mimir Earring",
									ear2="Andoaa Earring",   
									ring1="Stikini Ring +1",     
                            		back="Altruistic Cape",
									waist="Olympus Sash",
								})
									
				sets.midcast.Cure = set_combine(sets.Utility.DT,{
									main="Daybreak", --30
									sub="Genmei Shield",
									body="Annointed Kalasiris", --10
									hands="Mallquis Cuffs +1", --0/-8
									feet="Medium's Sabots", --7
									neck="Deviant Necklace", --0/-5
									ear1="Gifted Earring",
									ear2="Etiolation Earring",
									ring1="Lebeche Ring", --3/-5
									ring2="Stikini Ring +1",
									back="Altruistic Cape",
									waist="Shinjutsu-no-obi",
									})
				
				sets.midcast.CureWeather = set_combine(sets.midcast.Cure,{
									main="Chatoyant Staff",
									sub="Kaja Grip",
									waist="Hachirin-no-Obi",})
				sets.midcast.Enfeeble = set_combine(sets.Utility.DT,{
									main="Contemplator +1",
									sub="Kaja Grip",
									head="Befouled Crown";
									body="Spaekona's Coat +3",
									hands="Agwu's Gages",
									legs="Agwu's Slops",
									feet="Agwu's Pigaches",
									neck="Sorcerer's Stole +1",
									ear1="Regal Earring",
									ear2="Dignitary's Earring",
									ring1="Kishar Ring",
									ring2="Stikini Ring +1",
									back={ name="Taranus's Cape", augments={'"Mag.Atk.Bns."+10',}},
									waist="Acuity Belt +1",
									})
				sets.midcast.Enfeeble.Ele = set_combine(sets.midcast.Enfeeble)
				sets.midcast.Dark = set_combine(sets.Nuke.Free,{
									head="Pixie Hairpin +1",
									neck="Erra Pendant",
									ring1="Archon Ring",
									ring2="Evanesence Ring",
									})
				sets.midcast.Drain = set_combine(sets.midcast.Dark, {
									main="Rubicundity",
							        waist="Fucho-no-obi",
							        })
				--initial macro/lockstyle call
				set_macro_lock()
                ShadowType = 'None'
end

function set_macro_lock()
		enable('main','sub')
		windower.send_command('lua r xivcrossbar')
		windower.send_command('lua u dressup')
		windower.send_command('wait 3; org get')
		windower.send_command('wait 3; lua i xivcrossbar set_active_environment GEO')
		windower.send_command('wait 5; gs equip sets.Idle.Load')
		send_command('wait 6; input /lockstyleset 9')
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
        if spell.action_type == 'Magic' then 
                equip(sets.precast)
		end				
		if spell.type == 'WeaponSkill' then 
                equip(sets.WS)
					if spell.name == 'Black halo' or
					spell.name == "Cross Reaper" then
						equip(sets.WS.Halo)
							if player.tp == 3000 then
								equip({ear1="Telos Earring"})
							end
					end
        end
		if spell.name == "Bolster" then
			equip({body="Bagua Tunic +1"})
		end
		if spell.name == "Full Circle" then
			equip({head="Azimuth Hood +1"})
		end
		if spell.name == "Life Cycle" then
			equip({body="Geomancy Tunic +1",back="Nantosuelta's Cape"})
		end
		if spell.name == "Mending Halation" then
			equip({legs="Bagua Pants +1"})
		end
		if spell.name == "Radial Arcana" then
			equip({feet="Bagua Sandals +1"})
		end
        --prevents casting Utsusemi if you already have 3 or more shadows
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
		if spell.name == 'Dispelga' then 
			equip({main="Daybreak"})  		
		end
		
end            
  
function midcast(spell,act,arg) 
    if spell.action_type == 'Magic' then 
                equip(sets.midcast)         
     end 
    
	if spell.skill == 'Enhancing Magic' then
		equip(sets.midcast.Duration)
			if string.find(spell.name,'Bar') then
				equip(sets.midcast.Enhancing)
			elseif string.find(spell.name,'Regen') then
				equip(sets.midcast.Enhancing,{main="Bolelabunga"})
			end
	end
	if spell.skill == 'Geomancy' then
		if string.find(spell.name,'Indi') then
			equip(sets.midcast.Indi)
		else
			equip(sets.midcast.Geo)
		end
	end		
	if string.find(spell.name,'Cur') then
		equip(sets.midcast.Cure)
			if (spell.element == world.day_element or spell.element == world.weather_element) then
				equip(sets.midcast.CureWeather)
			end
		
	end
	if spell.name == "Dispelga" then
		equip(sets.midcast.Enfeeble,{main="Daybreak"})
	end
	if spell.skill == 'Elemental Magic' then
		    equip(sets.Nuke,sets.Nuke[sets.Nuke.index[Nuke_ind]])
				if (spell.element == world.day_element or spell.element == world.weather_element) then
					equip({waist="Hachirin-no-Obi"})
				end
			if spell.name == "Shock" or
			spell.name == "Rasp" or
			spell.name == "Choke" or
			spell.name == "Frost" or
			spell.name == "Burn" or
			spell.name == "Drown" then
				equip(sets.midcast.Enfeeble.Ele)
			end
	end
	if spell.skill == "Dark Magic" then
			if string.find(spell.name,'Aspir') or
			string.find(spell.name,'Drain') then
				equip(sets.midcast.Drain)
			elseif string.find(spell.name,'Bio') or
				spell.name == "Stun" then
				equip(sets.midcast.Enfeeble)
			elseif spell.name == "Klimaform" then
				equip(sets.midcast.Duration)
			end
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
    equip(sets.Idle)
        --auto-equip defensive gear when hit with terror/petrify/stun/sleep
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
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
        if command == 'toggle Nuke set' then -- /console gs c toggle TP set
                Nuke_ind = Nuke_ind +1
                if Nuke_ind > #sets.Nuke.index then Nuke_ind = 1 end
                send_command('@input /echo <----- Magic in '..sets.Nuke.index[Nuke_ind]..' Mode! ----->')
        end
		if command == 'Lock' then
			lockWeapon()
		end
        if command == 'Idris' then
			Wep_ind = 1
		elseif command == 'Mpaca' then
			Wep_ind = 2
		elseif command == 'Max' then
			Wep_ind = 3
		elseif command == 'Malig' then
			Wep_ind = 4
		end
		equip_current()
end