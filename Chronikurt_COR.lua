function get_sets()
                --TP Sets--
				sets.TP = {           
                                    head="Adhemar Bonnet +1",
									neck="Clotharius Torque",
									ear1={name="Telos Earring", priority=1},
									ear2={name="Cessance Earring",priority=1},   
                                    body="Adhemar Jacket +1",
									hands="Adhemar Wristbands +1",
									ring1="Epona's Ring",
									ring2="Regal Ring",     
                                    back={ name="Camulus's Mantle", augments={'DEX+20',}},
									waist="Reiki Yotai",
									legs="Samnuha Tights",
									feet={name="Herculean Boots", augments={'"Triple Atk."+4',}}}
                sets.TP.index = {'TP','Acc', 'DT'}
                TP_ind = 2
                --offensive melee set
                sets.TP.TP = {}                                                                                                      
				sets.TP.Acc = {       
                                    head="Malignance Chapeau",
									neck="Clotharius Torque",
									ear1={name="Mache Earring +1", priority=1},
									ear2={name="Odr Earring",priority=1},   
                                    body="Adhemar Jacket +1",
									hands="Malignance Gloves",
									ring1="Ilabrat Ring",
									ring2="Regal Ring",     
                                    back={ name="Camulus's Mantle", augments={'DEX+20',}},
									waist="Reiki Yotai",
									legs="Meghanada Chausses +2",
									feet={name="Herculean Boots", augments={'"Triple Atk."+4',}}}   
									 
                --MDT melee set
				sets.TP.DT = {		
                                    head="Malignance Chapeau", --6
									neck="Clotharius Torque",
									ear1={name="Telos Earring", priority=1},
									ear2="Suppanomimi",   
                                    body="Nyame Mail", --9
									hands="Malignance Gloves", --5
									ring1="Defending Ring", --10
									ring2="Gelatinous Ring +1", --7
                                    back={ name="Camulus's Mantle", augments={'DEX+20',}},  
									waist="Reiki Yotai",
									legs="Malignance Tights", --7
									feet="Nyame Sollerets", --7
									}
				sets.Weapon = {}
                sets.Weapon.index = {'Savage','Leaden','Last','Rolls'}
                Weapon_ind = 1
				sets.Weapon.Savage = {
									main="Naegling",
									sub="Crepuscular Knife",
									range={name="Anarchy +2",priority=1},
									ammo="Eminent Bullet",
									}
				sets.Weapon.Leaden = {
									main={name="Lanun Knife",augments={'Path: A',}},
									sub="Crepuscular Knife",
									range={name="Molybdosis",priority=1},
									ammo="Eminent Bullet",
									}
				sets.Weapon.Last = {
									main={name="Lanun Knife",augments={'Path: A',}},
									sub="Crepuscular Knife",
									range={name="Holliday",priority=1},
									ammo="Eminent Bullet",
									}
				sets.Weapon.Rolls = {
									main="Rostam",
									sub="Crepuscular Knife",
									range={name="Compensator",priority=1},
									ammo="Eminent Bullet",
									}

				sets.Luzaf = {}
                sets.Luzaf.index = {'Luzaf','Close'}
                Luzaf_ind = 1
				sets.Luzaf.Luzaf = {
				-- range="Compensator",
				head="Lanun Tricorne +3",
				neck="Regal Necklace",
				hands="Chasseur's Gants +1",
				body="Nyame Mail",
				ring1="Luzaf's Ring",
				back={ name="Camulus's Mantle", augments= {'DEX+20',}},
				}
				sets.Luzaf.Close = set_combine(sets.Luzaf.Luzaf,{ring1="Defending Ring",})
                --Weaponskill Sets--
                sets.WS = {         
									head="Nyame Helm",
									neck="Fotia Gorget",
									ear1="Moonshade Earring",
									ear2="Ishvara Earring",   
                                    body="Nyame Mail",
									hands="Meghanada Gloves +2",
									ring1="Ilabrat Ring",
									ring2="Regal Ring",     
                                    back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Weapon skill damage +10%',}},
									waist="Fotia Belt",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets"}
									  
                sets.WS.Savage = {
                                    head="Nyame Helm",
									neck="Republican Platinum Medal",
									ear1="Moonshade Earring",
									ear2="Ishvara Earring",   
                                    body="Nyame Mail",
									hands="Meghanada Gloves +2",
									ring1="Ilabrat Ring",
									ring2="Regal Ring",     
                                    back={ name="Camulus's Mantle", augments={'STR+20',}},
									waist="Sailfi Belt +1",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets"} 

                sets.WS.Wildfire = {
									ammo="Orichalcum Bullet",
									head="Nyame Helm",
									neck="Sanctity Necklace",
									ear1="Hecate's Earring",
									ear2="Friomisi Earring",
									body="Nyame Mail",
									hands="Nyame Gauntlets",
									ring1="Dingir Ring",
									ring2="Regal Ring",
									waist="Eschan Stone",
                                    back={ name="Camulus's Mantle", augments={'AGI+20','Mag. Acc+20 /Mag. Dmg.+20',}},
									legs="Nyame Flanchard",
									feet="Lanun Bottes +3"}
				sets.WS.Leaden = set_combine(sets.WS.Wildfire,{head="Pixie Hairpin +1", ear1="Moonshade Earring", ring2="Archon Ring"})
                sets.WS.Last = {
									ammo="Eminent Bullet",
                                    head="Lanun Tricorne +3",
									neck="Fotia Gorget",
									ear1="Moonshade Earring",
									ear2="Ishvara Earring",   
                                    body="Nisroch Jerkin",
									hands="Meghanada Gloves +2",
									ring1="Dingir Ring",
									ring2="Regal Ring",     
                                    back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','Weapon skill damage +10%',}},
									waist="Fotia Belt",
									legs="Meghanada Chausses +2",
									feet="Nyame Sollerets"} 
                --full PDT set for when stunned, etc.
				sets.Utility = {}
                sets.Utility.DT = set_combine(sets.TP.DT, {

                                    head="Malignance Chapeau", --6
									neck="Sanctity Necklace",
									ear1="Dominance Earring +1",
									ear2="Suppanomimi",   
                                    body="Nyame Mail", --9
									hands="Malignance Gloves", --5
									ring1="Defending Ring", --10
									ring2="Gelatinous Ring +1", --7
                                    back="Engulfer Cape +1",
									waist="Flume Belt", --4
									legs="Malignance Tights", --7
									feet="Nyame Sollerets", --7
									})
                sets.Idle = set_combine(sets.Utility.DT,{ring2="Shneddick Ring"})
				sets.Idle.Load = set_combine(sets.Idle,{main="Rostam",sub="Nusku Shield",range="Compensator"})
                --Job Ability Sets--
                --Precast Sets--
                --Fast Cast set
                sets.precast = set_combine(sets.TP.DT,{
								head="Carmine Mask +1", --10
								neck="Voltsurge Torque", --4
								ear2={name="Etiolation Earring",priority=1}, --1
								body="Dread Jupon", --7
								hands="Leyline Gloves", --7
								ring1="Kishar Ring", --4
								})
				sets.precast.RA = { --S42,R43 will be S58/R43
								ammo="Eminent Bullet",
								head="Chasseur's Tricorne +1", --R14
								neck="Commodore Charm +1", --S3
								body="Ikenga's Vest", --S9 Ohoshi Here for S14
								hands="Carmine Finger Gauntlets +1", --S8/R11
								ring2="Crepuscular Ring", --S3
								--back="" Ambu cape for S10
								waist="Yemaya Belt", --R5
								legs="Adhemar Kecks +1", --S10/R13
								feet="Meghanada Jamdeaux +2" --S10
				}
				sets.precast.RAFlurry = { --will be S44/R63
								ammo="Eminent Bullet",
								head="Chasseur's Tricorne +1", --R14
								neck="Commodore Charm +1", --S3
								body="Ikenga's Vest", --S9 AF Body for R20
								hands="Carmine Finger Gauntlets +1", --S8/R11
								ring2="Crepuscular Ring", --S3
								--back="" Ambu cape for S10
								waist="Yemaya Belt", --R5
								legs="Adhemar Kecks +1", --S10/R13
								feet="Meghanada Jamdeaux +2" --S10
				}
				sets.precast.RAFlurryII = { --will be S34/R73
								ammo="Eminent Bullet",
								head="Chasseur's Tricorne +1", --R14
								neck="Commodore Charm +1", --S3
								body="Ikenga's Vest", --S9 AF Body for R20
								hands="Carmine Finger Gauntlets +1", --S8/R11
								ring2="Crepuscular Ring", --S3
								--back="" Ambu cape for S10
								waist="Yemaya Belt", --R5
								legs="Adhemar Kecks +1", --S10/R13
								feet="Pursuer's Gaiters" --R10
				}
				sets.midcast = {
								body="Taeon Tabard",
								hands="Rawhide Gloves",
								neck="Moonbeam Necklace",
								ear2={name="Magnetic Earring",priority=1},
								legs="Carmine Cuisses +1", -- Spell Interruption
								feet="Taeon Boots",
								}
				sets.Shoot = {}
                sets.Shoot.index = {'TP','DMG'}
                Shoot_ind = 1
				sets.Shoot.TP = {
								head="Ikenga's Hat",
								neck="Iskur Gorget",
								ear1={name="Telos Earring", priority=1}, 
								ear2={name="Dedition Earring", priority=1},
                                body="Ikenga's Vest",
								hands="Malignance Gloves",
								ring1="Ilabrat Ring",
								ring2="Crepuscular Ring",     
                                back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','"Store TP"+10'}},
								waist="Tellen Belt",
								legs="Ikenga's Trousers",
								feet="Carmine Greaves +1",}
				sets.Shoot.DMG = {
								head="Ikenga's Hat",
								neck="Iskur Gorget",
								ear1={name="Telos Earring", priority=1}, 
								ear2={name="Enervating Earring", priority=1},
                                body="Nisroch Jerkin",
								hands="Malignance Gloves",
								ring1="Ilabrat Ring",
								ring2="Crepuscular Ring",     
                                back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','"Store TP"+10'}},
								waist="Tellen Belt",
								legs="Ikenga's Trousers",
								feet="Nyame Sollerets",}
				sets.Quick = {}
				sets.Quick.Acc = {
								ammo="Orichalcum Bullet",
								head="Nyame Helm",
								neck="Sanctity Necklace",
								ear1="Hecate's Earring",
								ear2="Friomisi Earring",
								body="Lanun Frac +3",
								hands="Nyame Gauntlets",
								ring1="Dingir Ring",
								ring2="Ilabrat Ring",
                                back={ name="Camulus's Mantle", augments={'AGI+20','Rng.Acc.+20 Rng.Atk.+20','"Store TP"+10'}},
								legs="Nyame Flanchard",
								feet="Chasseur's Bottes +1"}
				sets.Quick.TP = set_combine(sets.Shoot.TP, {ammo="Orichalcum Bullet", feet="Chasseur's Bottes +1"})

				--initial macro/lockstyle call
				set_macro_lock()
                ShadowType = 'None'
end

function set_macro_lock()
		windower.send_command('lua r xivcrossbar')
		windower.send_command('lua u dressup')
		windower.send_command('wait 3; org get')
		windower.send_command('wait 3; lua i xivcrossbar set_active_environment main')
		windower.send_command('wait 5; gs equip sets.Idle.Load')
		send_command('wait 6; input /lockstyleset 18')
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
        if spell.action_type == 'Magic' then 
                equip(sets.TP.DT,sets.precast)            
        end   
        if string.find(spell.name,'Utsusemi') then
                equip({neck="Magoraga Bead Necklace"})
        end 
		if spell.action_type == 'Ranged Attack' then
		    if buffactive[581] then
                equip(sets.precast.RAFlurryII)
            elseif buffactive[265] then
                equip(sets.precast.RAFlurry)
            else 
                equip(sets.precast.RA)
            end
		end
		if spell.type == 'CorsairRoll' or spell.name == 'Double-Up' then
				equip(equip(sets.Luzaf,sets.Luzaf[sets.Luzaf.index[Luzaf_ind]]))
				if spell.name == "Caster's Roll" then
				equip({})
				end
				if spell.name == "Courser's Roll" then
				equip({})
				end
				if spell.name == "Blitzer's Roll" then
				equip({})
				end
				if spell.name == "Tactician's Roll" then
				equip({})
				end
				if spell.name == "Allies' Roll" then
				equip({})
				end
		end
		if spell.name == 'Random Deal' then
				equip({body="Lanun Frac +2"})
		end
		if spell.name == 'Snake Eye' then
				equip({legs="Lanun Trews +1"})
		end
		if spell.name == 'Wild Card' then
				equip({feet='Lanun Bottes +3'})
		end
		if spell.type == 'WeaponSkill' then 
                equip(sets.WS)
					if spell.name == 'Wildfire' 
					or spell.name == 'Hot Shot' then
						equip(sets.WS.Wildfire)
							if (spell.element == world.day_element or spell.element == world.weather_element) then
								equip({waist="Hachirin-no-Obi"})
							end
					elseif spell.name == 'Leaden Salute' then
						equip(sets.WS.Leaden)
							if (spell.element == world.day_element or spell.element == world.weather_element) then
								equip({waist="Hachirin-no-Obi"})
							end
					end
					
					if spell.name == 'Savage Blade' then
						equip(sets.WS.Savage)
							-- if player.tp >= 1750 then
									-- equip({ear1="Telos Earring"})
							-- end
							if player.tp >= 2750 then
								equip({ear1="Telos Earring"})
							end
					end
					if spell.name == 'Last Stand' then
						equip(sets.WS.Last)
					end
					if spell.name == 'Detonator' then
						equip(sets.WS.Last,{neck="Clotharius Torque", waist="Reiki Yotai"})
					end
					if spell.name == "Rudra's Storm" then
						equip(sets.WS.Rudra)
					end
        end
        --prevents casting Utsusemi if you already have 3 or more shadows
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
        if buffactive.sleep and player.hp > 100 and player.status == "Engaged" then 
                equip({})
        end
		
end            
  
function midcast(spell,act,arg) 
        if spell.action_type == 'Magic' then 
                equip(sets.TP.DT,sets.midcast)         
        end 
		if spell.type == 'CorsairShot' then
			if Shoot_ind == 1 then
				equip(sets.Quick.TP)
			else
				equip(sets.Quick.Acc)
				if (spell.element == world.day_element or spell.element == world.weather_element) then
					equip({waist="Hachirin-no-Obi"})
				end
			end
		end
		if spell.action_type == 'Ranged Attack' then
			if Shoot_ind == 1 then
				equip(sets.Shoot.TP)
			else
				equip(sets.Shoot.DMG)
			end
		end
        --cancels Ni shadows (if there are only 1 or 2) when casting Ichi
        if spell.name == 'Utsusemi: Ichi' and ShadowType == 'Ni' and (buffactive['Copy Image'] or buffactive['Copy Image (2)']) then
                windower.ffxi.cancel_buff(66)
                windower.ffxi.cancel_buff(444)
        end
end
 
function aftercast(spell)
        equip_current()
		if (spell.type == 'CorsairRoll' or spell.english == "Double-Up") and not spell.interrupted then
			define_roll_values()
			display_roll_info(spell)
		end
        if string.find(spell.name,'Utsusemi') and not spell.interrupted then
            if spell.name == 'Utsusemi: Ichi' then
            ShadowType = 'Ichi'
            elseif spell.name == 'Utsusemi: Ni' then
            ShadowType = 'Ni'
            end
        end
end

function define_roll_values()
    rolls = {
        ["Corsair's Roll"] =    {lucky=5, unlucky=9, bonus="Experience Points"},
        ["Ninja Roll"] =        {lucky=4, unlucky=8, bonus="Evasion"},
        ["Hunter's Roll"] =     {lucky=4, unlucky=8, bonus="Accuracy"},
        ["Chaos Roll"] =        {lucky=4, unlucky=8, bonus="Attack"},
        ["Magus's Roll"] =      {lucky=2, unlucky=6, bonus="Magic Defense"},
        ["Healer's Roll"] =     {lucky=3, unlucky=7, bonus="Cure Potency Received"},
        ["Drachen Roll"] =      {lucky=4, unlucky=8, bonus="Pet Magic Accuracy/Attack"},
        ["Choral Roll"] =       {lucky=2, unlucky=6, bonus="Spell Interruption Rate"},
        ["Monk's Roll"] =       {lucky=3, unlucky=7, bonus="Subtle Blow"},
        ["Beast Roll"] =        {lucky=4, unlucky=8, bonus="Pet Attack"},
        ["Samurai Roll"] =      {lucky=2, unlucky=6, bonus="Store TP"},
        ["Evoker's Roll"] =     {lucky=5, unlucky=9, bonus="Refresh"},
        ["Rogue's Roll"] =      {lucky=5, unlucky=9, bonus="Critical Hit Rate"},
        ["Warlock's Roll"] =    {lucky=4, unlucky=8, bonus="Magic Accuracy"},
        ["Fighter's Roll"] =    {lucky=5, unlucky=9, bonus="Double Attack Rate"},
        ["Puppet Roll"] =       {lucky=3, unlucky=7, bonus="Pet Magic Attack/Accuracy"},
        ["Gallant's Roll"] =    {lucky=3, unlucky=7, bonus="Defense"},
        ["Wizard's Roll"] =     {lucky=5, unlucky=9, bonus="Magic Attack"},
        ["Dancer's Roll"] =     {lucky=3, unlucky=7, bonus="Regen"},
        ["Scholar's Roll"] =    {lucky=2, unlucky=6, bonus="Conserve MP"},
        ["Naturalist's Roll"] = {lucky=3, unlucky=7, bonus="Enh. Magic Duration"},
        ["Runeist's Roll"] =    {lucky=4, unlucky=8, bonus="Magic Evasion"},
        ["Bolter's Roll"] =     {lucky=3, unlucky=9, bonus="Movement Speed"},
        ["Caster's Roll"] =     {lucky=2, unlucky=7, bonus="Fast Cast"},
        ["Courser's Roll"] =    {lucky=3, unlucky=9, bonus="Snapshot"},
        ["Blitzer's Roll"] =    {lucky=4, unlucky=9, bonus="Attack Delay"},
        ["Tactician's Roll"] =  {lucky=5, unlucky=8, bonus="Regain"},
        ["Allies' Roll"] =      {lucky=3, unlucky=10, bonus="Skillchain Damage"},
        ["Miser's Roll"] =      {lucky=5, unlucky=7, bonus="Save TP"},
        ["Companion's Roll"] =  {lucky=2, unlucky=10, bonus="Pet Regain and Regen"},
        ["Avenger's Roll"] =    {lucky=4, unlucky=8, bonus="Counter Rate"},
    }
end

function display_roll_info(spell)
    rollinfo = rolls[spell.english]

    if rollinfo then
            add_to_chat(001, string.char(129,115).. '  ' ..string.char(31,210)..spell.english..string.char(31,001)..
            ' : '..rollinfo.bonus.. ' ' ..string.char(129,116).. ' ' ..string.char(129,195)..
            '  Lucky: ' ..string.char(31,204).. tostring(rollinfo.lucky)..string.char(31,001).. ' /' ..
            ' Unlucky: ' ..string.char(31,167).. tostring(rollinfo.unlucky)..string.char(31,002)..
            '  ')
    end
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
 
function equipWeapon()
	    equip(sets.Weapon,sets.Weapon[sets.Weapon.index[Weapon_ind]])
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
 
function equip_current()
        if player.status == 'Engaged' then
        equip_TP()
        else
        equip_idle()
        end
		equipWeapon()
end
             
function self_command(command)
        if command == 'toggle TP set' then
                TP_ind = TP_ind +1
                if TP_ind > #sets.TP.index then TP_ind = 1 end
                send_command('@input /echo <----- '..sets.TP.index[TP_ind]..' Set Active! ----->')
                equip_current()
		end
		if command == 'toggle Weapon' then
                Weapon_ind = Weapon_ind +1
                if Weapon_ind > #sets.Weapon.index then Weapon_ind = 1 end
                send_command('@input /echo <----- '..sets.Weapon.index[Weapon_ind]..' Set Active! ----->')
                equip_current()
		end
		if command == 'toggle Luzaf' then
                Luzaf_ind = Luzaf_ind +1
                if Luzaf_ind > #sets.Luzaf.index then Luzaf_ind = 1 end
                send_command('@input /echo <----- '..sets.Luzaf.index[Luzaf_ind]..' Roll Active! ----->')
                equip_current()
		end
		if command == 'toggle Shoot' then
                Shoot_ind = Shoot_ind +1
                if Shoot_ind > #sets.Shoot.index then Shoot_ind = 1 end
                send_command('@input /echo <----- Shoot Mode '..sets.Shoot.index[Shoot_ind]..'! ----->')
		end
end