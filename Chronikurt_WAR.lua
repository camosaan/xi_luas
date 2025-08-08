-- Define sets and vars used by this job file.
function get_sets()

	            sets.TP = {        
					ammo="Coiste Bodhar",
					head="Flamma Zucchetto +2",
					neck="Warrior's Bead Necklace +1",
					ear1="Schere Earring",
					ear2="Brutal Earring",
					hands="Tatenashi Gote +1",
					body="Tatenashi Haramaki +1",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					waist="Sailfi Belt +1",
					legs="Tatenashi Haidate +1",
					feet="Tatenashi Sune-ate +1",
					}
                sets.TP.index = {'TP','Acc','Hybrid','DT'}
                TP_ind = 1
                sets.TP.TP = {}                                                     
               sets.TP.Acc = {        
					ammo="Coiste Bodhar",
					head="Flamma Zucchetto +2",
					neck="Warrior's Bead Necklace +1",
					ear1="Telos Earring",
					ear2="Dignitary's Earring",
					hands="Pummeler's Mufflers +2",
					body="Tatenashi Haramaki +1",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					waist="Kentarch Belt +1",
					legs="Tatenashi Haidate +1",
					feet="Pummeler's Calligae +3",
					}                                                     
				sets.TP.DT = {        --SB I cap with Deep-Fried Shrimp and Auspice
					ammo="Coiste Bodhar",
					head="Sakpata's Helm",
					neck="Warrior's Bead Necklace +1",
					ear1="Schere Earring",
					ear2="Telos Earring",
					hands="Sakpata's Gauntlets",
					body="Sakpata's Breastplate",
					ring1="Moonlight Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					waist="Sailfi Belt +1",
					legs="Sakpata's Cuisses",
					feet="Sakpata's Leggings",
					}
				sets.TP.Hybrid = {        --DA Capped
					ammo="Coiste Bodhar",
					head="Sakpata's Helm",
					neck="Warrior's Bead Necklace +1",
					ear1="Schere Earring",
					ear2="Brutal Earring",
					hands="Sakpata's Gauntlets",
					body="Sakpata's Breastplate",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					waist="Ioskeha Belt +1",
					legs="Agoge Cuisses +3",
					feet="Pummeler's Calligae +3",
					}
				sets.TP.Hybrid.AM3 = {        --DA Capped
					ammo="Coiste Bodhar",
					head="Sakpata's Helm",
					neck="Warrior's Bead Necklace +1",
					ear1="Schere Earring",
					ear2="Brutal Earring",
					hands="Sakpata's Gauntlets",
					body="Hjarrandi Breastplate",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					waist="Ioskeha Belt +1",
					legs="Agoge Cuisses +3",
					feet="Pummeler's Calligae +3",
					}
					
					
				sets.Wep = {}
				sets.Wep.index = {'Sword','Polearm','GreatAxe','Club','GreatSword','Axe','Staff','Scythe','Dagger','H2H','SwordDW','ClubDW','AxeDW','DaggerDW'}
				sets.Wep.Sword = {
					main="Naegling",
					sub={ name="Blurred Shield +1",priority=-1}}
				sets.Wep.Polearm = {
					main="Shining One",
					sub={ name="Utu Grip",priority=-1}}
				sets.Wep.GreatAxe = {
					main="Ukonvasara",
					sub={ name="Utu Grip",priority=-1}}
				sets.Wep.Club = {
					main="Loxotic Mace +1",
					sub={name="Blurred Shield +1",priority=-1}}
				sets.Wep.GreatSword = {
					main="Agwu's Claymore",
					sub={ name="Utu Grip",priority=-1}}
				sets.Wep.Axe = {
					main="Dolichenus",
					sub={ name="Blurred Shield +1",priority=-1}}
				sets.Wep.Staff = {
					main="",
					sub={ name="Utu Grip",priority=-1}}
				sets.Wep.Scythe = {
					main="Maliya Sickle",
					sub={ name="Utu Grip",priority=-1}}
				sets.Wep.Dagger = {
					main="Crepuscular Knife",
					sub={name="Blurred Shield +1",priority=-1}}
				sets.Wep.H2H = {main="Karambit"}
				
				sets.Wep.SwordDW = {
					main="Naegling",
					sub={ name="Ikenga's Axe",priority=-1}}
				sets.Wep.ClubDW = {
					main="Loxotic Mace +1",
					sub={name="Beryllium Mace +1",priority=-1}}
				sets.Wep.AxeDW = {
					main="Dolichenus",
					sub={ name="Sangarius +1",priority=-1}}
				sets.Wep.DaggerDW = {
					main="Crepuscular Knife",
					sub={name="Sangarius +1",priority=-1}}

                sets.WS = {}
				sets.WS.Multi = {
					ammo="Coiste Bodhar",
					head="Flamma Zucchetto +2",
					neck="Warrior's Bead Necklace +1",
					ear1="Moonshade Earring",
					ear2="Brutal Earring",
					hands="Flamma Manopolas +2",
					body="Tatenashi Haramaki +1",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					waist="Sailfi Belt +1",
					legs="Tatenashi Haidate +1",
					feet="Flamma Gambieras +2",
					}
				sets.WS.Decimation = { --starting at 33
					ammo="Coiste Bodhar", --3
					head="Sakpata's Helm", --5
					neck="Fotia Gorget",
					ear1="Schere Earring", --6
					ear2="Brutal Earring", --5
					hands="Sakpata's Gauntlets", --6
					body="Sakpata's Breastplate", --8
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'STR+20','"Dbl.Atk."+10',}}, --10
					waist="Fotia Belt",
					legs="Pummeler's Cuisses +3", --11
					feet="Pummeler's Calligae +3", --9
					}
				sets.WS.STR = {
					ammo="Knobkierrie",
					head="Agoge Mask +3",
					neck="Warrior's Bead Necklace +1",
					ear1="Thrud Earring",
					ear2="Moonshade Earring",
					hands="Nyame Gauntlets",
					body="Pummeler's Lorica +3",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'STR+20','Weapon skill damage +10%',}},
					waist="Sailfi Belt +1",
					legs="Sakpata's Cuisses",
					feet="Nyame Sollerets",}
				sets.WS.VIT = {
					ammo="Knobkierrie",
					head="Agoge Mask +3",
					neck="Warrior's Bead Necklace +1",
					ear1="Thrud Earring",
					ear2="Moonshade Earring",
					hands="Nyame Gauntlets",
					body="Pummeler's Lorica +3",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'VIT+20','Weapon skill damage +10%',}},
					waist="Sailfi Belt +1",
					legs="Sakpata's Cuisses",
					feet="Nyame Sollerets",
					}
				sets.WS.Crit = set_combine(sets.WS.STR,{
					body="Hjarrandi Breastplate",
				})
				sets.WS.Scourge = set_combine(sets.WS.STR,{
					ear2="Ishvara Earring",
				})
				sets.WS.Magic = {        
					ammo="Pemphredo Tathlum",
					head="Nyame Helm",
					neck="Warrior's Bead Necklace +1",
					ear1="Moonshade Earring",
					ear2="Friomisi Earring",
					hands="Nyame Gauntlets",
					body="Nyame Mail",
					ring1="Stikini Ring +1",
					ring2="Metamorph Ring +1",
					back={ name="Cichol's Mantle", augments={'STR+20','Weapon skill damage +10%',}},
					waist="Engraved Belt",
					legs="Nyame Flanchard",
					feet="Nyame Sollerets",
					} 

				sets.WS.MagicAcc = {        
					ammo="Pemphredo Tathlum",
					head="Nyame Helm",
					neck="Sanctity Necklace",
--					ear1="",
					ear2="Dignitary's Earring",
					hands="Nyame Gauntlets",
					body="Nyame Mail",
					ring1="Stikini Ring",
					ring2="Metamorph Ring +1",
					back={ name="Cichol's Mantle", augments={'STR+20','Weapon skill damage +10%',}},
					waist="Engraved Belt",
					legs="Nyame Flanchard",
					feet="Nyame Sollerets",
					}

				sets.Utility = {}
				sets.Utility.DT = {        
					ammo="Staunch Tathlum +1",
					head="Sakpata's Helm", --7
					neck="Warrior's Bead Necklace +1",
					ear1="Odnowa Earring +1", --3
					ear2="Tuisto Earring",
					hands="Sakpata's Gauntlets", --8
					body="Sakpata's Breastplate", --10
					ring1="Shneddick Ring", --5
					ring2="Gelatinous Ring +1", --7
                    back="Engulfer Cape +1",
					waist="Engraved Belt",
					legs="Sakpata's Cuisses", --9
					feet="Sakpata's Leggings", --6
					}	
					
				sets.idle = {        
					ammo="Staunch Tathlum +1",
					head="Sakpata's Helm", --7
					neck="Warrior's Bead Necklace +1",
					ear1="Odnowa Earring +1", --3
					ear2="Tuisto Earring",
					hands="Sakpata's Gauntlets", --8
					body="Sakpata's Breastplate", --10
					ring1="Shneddick Ring", --5
					ring2="Gelatinous Ring +1", --7
                    back="Engulfer Cape +1",
					waist="Engraved Belt",
					legs="Sakpata's Cuisses", --9
					feet="Sakpata's Leggings", --6
					}
				
				sets.JA = {}
				
				sets.JA.Jump = {
					ammo="Coiste Bodhar",
					head="Flamma Zucchetto +2",
					neck="Warrior's Bead Necklace +1",
					ear1="Brutal Earring",
					ear2="Cessance Earring",
					hands="Flamma Manopolas +2",
					body="Tatenashi Haramaki +1",
					ring1="Regal Ring",
					ring2="Niqmaddu Ring",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					waist="Sailfi Belt +1",
					legs="Sulevia's Cuisses +2",
					feet="Flamma Gambieras +2",
					}
				
				sets.JA.Enmity = {
				    ammo="Sapience Orb",
					head="Halitus Helm",
					body="Emet Harness +1",
					hands="Pumm. Mufflers +2",
					legs="Nyame Flanchard",
					feet="Nyame Sollerets",
					neck="Unmoving Collar +1",
					waist="Engraved Belt",
					left_ear="Cryptic Earring",
					right_ear="Tuisto Earring",
					left_ring="Supershear Ring",
					right_ring="Petrov Ring",
					back="Engulfer Cape +1",}
					
				sets.JA.Mighty = {hands="Agoge Mufflers +1"}
				sets.JA.Berserk = {
					-- main="Instigator",
					-- sub={ name="Utu Grip",priority=-1},
					body="Pummeler's Lorica +3",
                    back={ name="Cichol's Mantle", augments={'DEX+20','"Dbl.Atk."+10',}},
					feet="Agoge Calligae +2",
					}
				sets.JA.Defender = {}
				sets.JA.Warcry = {head="Agoge Mask +3"}
				sets.JA.Aggressor = {
					-- main="Instigator",
					-- sub={ name="Utu Grip",priority=-1},
					head="Pummeler's Mask +2",
					body="Agoge Lorica +1",
					}
				sets.JA.Retaliation = {
					hands="Pummeler's Mufflers +2",
					feet="Boii Calligae +1",
					}
				sets.JA.Restraint = {hands="Boii Mufflers +1"}
				sets.JA.Tomahawk = {
					ammo="Throwing Tomahawk",
					}
				sets.JA.Blood = {body="Boii Lorica +1"}
					
				set_macro_lock()
                ShadowType = 'None'
end					

    -- Precast Sets
function precast(spell,abil)
        --equips favorite weapon if disarmed
        if player.equipment.main == "empty" then
                equip({main="Kaja Chopper",sub="Utu Grip"})
        end
        if player.equipment.main == "Naegling" then 
		elseif player.equipment.sub == "empty" then
                equip({sub="Utu Grip"})
        end
		if spell.type == 'WeaponSkill' then 
                equip(sets.WS)
			if spell.name == "Red Lotus Blade"
			or spell.name == "Seraph Blade"
			or spell.name == "Flat Blade"
			or spell.name == "Leg Sweep"
			or spell.name == "Brainshaker" 
			or spell.name == "Skullbreaker" 
			or spell.name == "Smash Axe" 
			or spell.name == "Bora Axe" 
			or spell.name == "Gale Axe" 
			or spell.name == "Herculean Slash" 
			or spell.name == "Shockwave" 
			or spell.name == "Shattersoul" 
			or spell.name == "Shell Crusher" 
			or spell.name == "Infernal Scythe" 
			or spell.name == "Nightmare Scythe" 
			or spell.name == "Shoulder Tackle" then
				equip(sets.WS.MagicAcc)
			elseif string.find(spell.name,'Break') then
				equip(sets.WS.MagicAcc)
				break_timer(spell,abil)
			elseif spell.name == "Sanguine Blade" then
				equip(sets.WS.MagicAcc,{head="Pixie Hairpin +1"})
			elseif spell.name == "Raiden Thrust" 
			or spell.name == "Cloudsplitter" 
			or spell.name == "Earth Shaker" 
			or spell.name == "Cataclysm" 
			or spell.name == "Rock Crusher" then
				equip(sets.WS.Magic) 
			end
			if spell.name == "Upheaval"
			or spell.name == "Steel Cyclone"
			or spell.name == "Spirits Within" then
				equip(sets.WS.VIT)
			elseif spell.name == "Asuran Fists" then
				equip(sets.WS.VIT,{neck="Fotia Gorget",waist="Fotia Belt",ear1="Odnowa Earring +1"})
			elseif spell.name == "Savage Blade"
			or spell.name == "Judgment" 
			or spell.name == "Black Halo" 
			or spell.name == "True Strike" 			
			or spell.name == "Impulse Drive" 
			or spell.name == "Ukko's Fury"
			or spell.name == "Keen Edge" 
			or spell.name == "Fell Cleave"
			or spell.name == "Cross Reaper"
			or spell.name == "Spiral Hell"
			or spell.name == "Vorpal Scythe"
			or spell.name == "Spinning Scythe"
			or spell.name == "Sonic Thrust" 
			or spell.name == "Penta Thrust" 
			or spell.name == "Double Thrust" 
			or spell.name == "Vorpal Thrust" 
			or spell.name == "Mistral Axe" 
			or spell.name == "Raging Axe" 
			or spell.name == "Ground Strike" 
			or spell.name == "Crescent Moon" 
			or spell.name == "Retribution" 
			or spell.name == "Full Swing" 
			or spell.name == "Spinning Attack "then
				equip(sets.WS.STR)
			elseif spell.name == "Impulse Drive" 
			or spell.name == "Ukko's Fury" then
				equip(sets.WS.Crit)
			elseif spell.name == "Scourge" then
				equip(sets.WS.Scourge)
			elseif spell.name == "Stardiver"
			or spell.name == "Vorpal Blade" 
			or spell.name == "Combo"
			or spell.name == "Decimation" 
			or spell.name == "Evisceration"
			or spell.name == "Hexa Strike" then
				equip(sets.WS.Decimation)
			end
		end
		if string.find(spell.name,'Jump') then
				equip(sets.JA.Jump)
        end
		if spell.name == 'Mighty Strikes' then
				equip(sets.JA.Mighty)
		end
		if spell.name == 'Berserk' then
				equip(sets.JA.Berserk)
		end
		if spell.name == 'Provoke' then
				equip(sets.JA.Enmity)
		end
		if spell.name == 'Defender' then
				equip(sets.JA.Defender)
		end
		if spell.name == 'Warcry' then
				equip(sets.JA.Warcry)
		end
		if spell.name == 'Aggressor' then
				equip(sets.JA.Aggressor)
		end
		if spell.name == 'Retaliation' then
				equip(sets.JA.Retaliation)
		end
		if spell.name == 'Restraint' then
				equip(sets.JA.Restraint)
		end
		if spell.name == 'Restraint' then
				equip(sets.JA.Tomahawk)
		end
		if spell.name == 'Blood Rage' then
				equip(sets.JA.Blood)
		end
        if buffactive.sleep and player.hp > 100 and player.status == "Engaged" then 
                equip({neck="Vim Torque +1"})
        end          
end


-------------------------------------------------------------------------------------------------------------------
-- Job-specific hooks that are called to process player actions at specific points in time.
-------------------------------------------------------------------------------------------------------------------

function status_change(new,old)
    equip_current()
end 

function aftercast(spell)
        equip_current()
end

function equip_TP()
    equip(sets.TP,sets.TP[sets.TP.index[TP_ind]])
		if player.equipment.sub == ('Utu Grip') or player.equipment.sub == ('Blurred Shield +1') then
		else equip({back={ name="Cichol's Mantle", augments={'"Dual Wield"+10',}}})
		end
		if TP_ind == 3 and buffactive['Aftermath: Lv.3'] and player.equipment.main == 'Ukonvasara' then
			equip(sets.TP.Hybrid.AM3)
		elseif TP_ind == 3 and player.equipment.main == 'Ragnarok' then
			equip(sets.TP.Hybrid.AM3)
		end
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
            equip({neck="Vim Torque +1"})
        end
end

function equip_idle()
    equip(sets.idle)
        --auto-equip defensive gear when hit with terror/petrify/stun/sleep
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
end

function break_timer(spell,abil)

--Set Local Values
    local TP = player.tp
    local HP = player.hp
    local x = 180 --1k TP for all
    local y = 240 --1k for Weapon/Shield
    local z = 300 --1k for Weapon/Shield
    local i = 0 --Interval Placeholder
    local duration = 0 --Final Value

--Change durations for other Breaks
    
    if string.find(spell.name,'Full') then
        y = 360
        z = 720
    elseif string.find(spell.name,'Armor') then
        y = 360
        z = 540
    else
    end

--Factor in TP Bonus

    if    player.equipment.ear1 == 'Moonshade Earring' or 
        player.equipment.ear2 == 'Moonshade Earring' then        
        TP = TP + 250    
    end    
    if player.equipment.main == "Chango" then        
        TP = TP + 500        
    elseif player.equipment.main == "Lycurgos" then    
        TP = TP + (math.min(math.floor(HP/5),1000))
    end
    
--Actual Duration Math

    if TP < 2000 then
        i = (TP/1000) - 1
        duration = math.floor(i*(y-x)) + x        
    elseif TP > 2000 then
        i = ((TP/1000)) - 2
        duration = math.floor(i*(z-y)) + y    
    elseif TP == 2000 then
        duration = y
    else
        duration = z
    end

    send_command('timers create "' .. spell.english .. '" ' .. duration .. ' down spells/01009.png')
    
end

function equip_Wep()
    equip(sets.Wep,sets.Wep[sets.Wep.index[Wep_ind]])
end

function buff_change(buff,gain)
    local buff = string.lower(buff)
        if buff == "terror" or buff == "petrification" or buff == "stun" or buff == "sleep" then
            if gain then			
                equip(sets.Utility.DT)
                if buff == "sleep" and player.hp > 100 and player.status == "Engaged" then 
                equip({neck="Vim Torque +1"})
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
		equip_Wep()
end

function self_command(command)
        if command == 'toggle TP set' then -- /console gs c toggle TP set
                TP_ind = TP_ind +1
                if TP_ind > #sets.TP.index then TP_ind = 1 end
                send_command('@input /echo <----- '..sets.TP.index[TP_ind]..' Set Active! ----->')
                equip_current()
        end
        if command == 'Sword' then
			Wep_ind = 1
				windower.send_command('lua i xivcrossbar set_active_environment sword')
		elseif command == 'Polearm' then
			Wep_ind = 2
				windower.send_command('lua i xivcrossbar set_active_environment polearm')
		elseif command == 'GreatAxe' then
			Wep_ind = 3
				windower.send_command('lua i xivcrossbar set_active_environment greataxe')
		elseif command == 'Club' then
			Wep_ind = 4
				windower.send_command('lua i xivcrossbar set_active_environment club')
		elseif command == 'GreatSword' then
			Wep_ind = 5
				windower.send_command('lua i xivcrossbar set_active_environment greatsword')
		elseif command == 'Axe' then
			Wep_ind = 6
				windower.send_command('lua i xivcrossbar set_active_environment axe')
		elseif command == 'Staff' then
			Wep_ind = 7
				windower.send_command('lua i xivcrossbar set_active_environment staff')
		elseif command == 'Scythe' then
			Wep_ind = 8
				windower.send_command('lua i xivcrossbar set_active_environment scythe')
		elseif command == 'Dagger' then
			Wep_ind = 9
				windower.send_command('lua i xivcrossbar set_active_environment dagger')
		elseif command == 'H2H' then
			Wep_ind = 10
				windower.send_command('lua i xivcrossbar set_active_environment h2h')
		elseif command == 'SwordDW' then
			Wep_ind = 11
				windower.send_command('lua i xivcrossbar set_active_environment sword')
		elseif command == 'ClubDW' then
			Wep_ind = 12
				windower.send_command('lua i xivcrossbar set_active_environment club')
		elseif command == 'AxeDW' then
			Wep_ind = 13
				windower.send_command('lua i xivcrossbar set_active_environment axe')
		elseif command == 'DaggerDW' then
			Wep_ind = 14
				windower.send_command('lua i xivcrossbar set_active_environment dagger')
		end
		equip_current()
end

function set_macro_lock()
		windower.send_command('lua r xivcrossbar')
		windower.send_command('lua u dressup')
		windower.send_command('wait 3; org get')
		windower.send_command('wait 3; lua i xivcrossbar set_active_environment sword')
		windower.send_command('wait 5; gs equip sets.idle')
send_command('wait 6; input /lockstyleset 14')
end