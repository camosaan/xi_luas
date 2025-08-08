function get_sets()
				-- Augments
                sets.Idle = {	body="Runeist's Coat +3"}   
                                   
                --TP Sets--
				sets.TP = {              ammo="Coiste Bodhar",
                                      head="Adhemar Bonnet +1",neck="Anu Torque",ear1={name="Telos Earring", priority=1},ear2={name="Sherida Earring",priority=1},   
                                      body="Adhemar Jacket +1",hands="Adhemar Wristbands +1",ring1="Niqmaddu Ring",ring2="Epona's Ring",     
                                      back={ name="Ogma's Cape", augments={'DEX+20','"Dbl.Atk."+10',}},
									  waist="Sailfi Belt +1",legs="Samnuha Tights",feet={name="Herculean Boots", augments={'"Triple Atk."+4',}}}
                sets.TP.index = {'DT', 'Hybrid','Acc', 'TP',}
                TP_ind = 4
                --offensive melee set
                sets.TP.TP = {}                                                                                                      
				sets.TP.Acc = {       ammo="Yamarang",
                                      head="Runeist's Bandeau +3",neck="Subtlety Spectacles",ear1={name="Mache Earring +1", priority=1},ear2={name="Odr Earring",priority=1},   
                                      body="Adhemar Jacket +1",hands="Adhemar Wristbands +1",ring1="Niqmaddu Ring",ring2="Regal Ring",     
                                      back={ name="Ogma's Cape", augments={'DEX+20','"Dbl.Atk."+10',}},
									  waist="Kentarch Belt +1",legs="Meghanada Chausses +2",feet={name="Herculean Boots", augments={'"Triple Atk."+4',}}}   
				sets.TP.Hybrid = {ammo="Yamarang",
                                      head="Nyame Helm",neck="Futhark Torque +1",ear1="Telos Earring",ear2="Sherida Earring",   
                                      body="Runeist's Coat +3",hands="Turms Mittens +1",ring1="Moonlight Ring",ring2="Regal Ring",     
                                      back={ name="Ogma's Cape", augments={'HP+60','Parrying rate+5%',}},
									  waist="Sailfi Belt +1",legs="Nyame Flanchard",feet="Turms Leggings +1"} 
								
				-- sets.TP.Hybrid.Epeo = { ammo="Coiste Bodhar",
                                      -- head="Adhemar Bonnet +1",neck="Anu Torque",ear1={name="Telos Earring", priority=1},ear2={name="Sherida Earring",priority=1},   
                                      -- body="Adhemar Jacket +1",hands="Turms Mittens +1",ring1="Niqmaddu Ring",ring2="Ilabrat Ring",     
                                      -- back={ name="Ogma's Cape", augments={'HP+60','Parrying rate+5%',}},
									  -- waist="Sailfi Belt +1",legs="Samnuha Tights",feet="Turms Leggings +1"}
									  
                --MDT melee set
				sets.TP.DT = {ammo="Staunch Tathlum +1",
                                      head="Nyame Helm",neck="Futhark Torque +1",ear1={name="Odnowa Earring +1",priority=-1},ear2={name="Tuisto Earring",priority=-1},   
                                      body="Nyame Mail",hands="Turms Mittens +1",ring1="Moonlight Ring",ring2="Gelatinous Ring +1",     
                                      back={ name="Ogma's Cape", augments={'HP+60','Parrying rate+5%',}},
									  waist="Engraved Belt",legs="Nyame Flanchard",feet="Turms Leggings +1"} 							  
                                     
                --Weaponskill Sets--
                sets.WS = {              ammo="Knobkierrie",
                                      head="Nyame Helm",neck="Fotia Gorget",ear1="Moonshade Earring",ear2="Ishvara Earring",   
                                      body="Nyame Mail",hands="Meghanada Gloves +2",ring1="Niqmaddu Ring",ring2="Regal Ring",     
                                      back={ name="Ogma's Cape", augments={'Weapon skill damage +10%',}},
									  waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
                sets.WS.Magic = {     ammo="Ghastly Tathlum +1",
                                      head="Nyame Helm",neck="Fotia Gorget",ear1="Moonshade Earring",ear2="Ishvara Earring",   
                                      body="Nyame Mail",hands="Nyame Gauntlets",ring1="Metamorph Ring +1",ring2="Regal Ring",     
                                      back={ name="Ogma's Cape", augments={'Weapon skill damage +10%',}},
									  waist="Fotia Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"} 									  
                --multi, carries FTP
                sets.Resolution = {              ammo="Coiste Bodhar",
                                      head="Adhemar Bonnet +1",neck="Fotia Gorget",ear1="Moonshade Earring",ear2="Sherida Earring",   
                                      body="Adhemar Jacket +1",hands="Adhemar Wristbands +1",ring1="Niqmaddu Ring",ring2="Epona's Ring",     
                                      back={ name="Ogma's Cape", augments={'STR+20',}},
									  waist="Fotia Belt",legs="Meghanada Chausses +2",feet={name="Herculean Boots", augments={'"Triple Atk."+4',}},
									  }
                --single, doesn't carry FTP
				sets.Dimidiation = {      	ring1="Ilabrat Ring",
									waist="Grunfeld Rope",legs="Lustratio Subligar +1"}
                sets.Upheaval = {              ammo="Knobkierrie",
                                      head="Nyame Helm",neck="Anu Torque",ear1="Moonshade Earring",ear2={name="Tuisto Earring",priority=-1},   
                                      body="Nyame Mail",hands="Meghanada Gloves +2",ring1={name="Niqmaddu Ring",priority=-1},ring2={name="Regal Ring",priority=1},     
                                      back={ name="Ogma's Cape", augments={'Weapon skill damage +10%',}},
									  waist="Grunfeld Rope",legs="Nyame Flanchard",feet="Nyame Sollerets"} 
				sets.SteelCyclone = set_combine(sets.Upheaval, {
									neck="Fotia Gorget",
									waist="Fotia Belt",
									})
                --single, doesn't carry FTP
                sets.Single = {             }  
                --single hit, benefits from DA
                sets.Cleave = {             }
                --added effect
                sets.Shockwave = {	ammo="Pemphredo Tathlum",
									head="Agwu's Cap",
									neck="Sanctity Necklace",
									ear1="Friomisi Earring",
									ear2="Hecate's Earring",
									body="Agwu's Robe",
									hands="Agwu's Gages",
									ring1="Metamorph Ring +1",
									ring2="Shiva Ring +1",
									back="Aput Mantle",
									legs="Nyame Flanchard",
									feet="Nyame Sollerets"}                                
                --Requiescat
                sets.Req = {                }                                         
                --crit based
                sets.Vorp = {               }
                --magic WS                 
                sets.Utility = {			}   
                --full PDT set for when stunned, etc.
                sets.Utility.DT = {               ammo="Yamarang",
                                      head="Nyame Helm",neck="Unmoving Collar +1",ear1={name="Odnowa Earring +1",priority=-1},ear2={name="Tuisto Earring",priority=-1},   
                                      body="Nyame Mail",hands="Nyame Gauntlets",ring1="Shneddick Ring",ring2="Gelatinous Ring +1",     
                                      back={ name="Ogma's Cape", augments={'DEF+50'}},
									  waist="Engraved Belt",legs="Nyame Flanchard",feet="Nyame Sollerets"}
				sets.Utility.TP = set_combine(sets.Utility.DT,{})
				sets.DTMAX = {               ammo="Staunch Tathlum +1",
                                      head="Nyame Helm",
									  neck="Futhark Torque +1",
									  ear1={name="Odnowa Earring +1",priority=-1},
									  ear2={name="Tuisto Earring",priority=-1},   
                                      body="Nyame Mail",
									  hands="Nyame Gauntlets",
									  ring1="Defending Ring",
									  ring2="Gelatinous Ring +1",     
                                      back={ name="Ogma's Cape", augments={'HP+60','Parrying rate+5%',}},
									  waist="Engraved Belt",
									  legs="Nyame Flanchard",
									  feet="Nyame Sollerets"}
                --Job Ability Sets--
                sets.JA = {}
                sets.JA.Lunge = set_combine(sets.Shockwave,{ring2="Mujin Band"})  
                sets.JA.Vallation = {body="Runeist's Coat +3",back={ name="Ogma's Cape", augments={'HP+60','Parrying rate+5%',}}}       
                sets.JA.Gambit = {hands="Runeist's Mitons +3"}
                sets.JA.Rayke = {feet="Futhark Boots +1"}  
                sets.JA.Battuta = {head="Futhark Bandeau +1"}      
                sets.JA.Pflug = {}--{feet="Runeist Bottes +1"}              
                sets.JA.Pulse = {head="Erilaz Galea +1",back="Altruistic Cape",legs="Runeist Trousers +1"}
                                
                --Precast Sets--
                --Fast Cast set
                sets.precast = {ammo="Sapience Orb",
								head={name="Runeist's Bandeau +3",priority=1},
								neck="Voltsurge Torque",
								ear2={name="Etiolation Earring",priority=1},
								body="Agwu's Robe",
								hands="Agwu's Gages",
								back={ name="Ogma's Cape", augments={'Fast Cast + 10%'}},
								legs="Agwu's Slops",
								feet="Carmine Greaves +1"}
				sets.midcast = {ammo="Staunch Tathlum +1",--11
								head="Agwu's Cap",--10
								hands="Rawhide Gloves",--15
								neck="Moonbeam Necklace",--10
								ear2={name="Magnetic Earring",priority=1},--7
								back={ name="Ogma's Cape", augments={'Spell interruption rate down-10%',}},--10
								legs="Carmine Cuisses +1",--20
								waist="Audumbla Sash"} --10 Spell Interruption
				sets.midcast.TH = set_combine(sets.midcast, {
								ammo="Perfect Lucky Egg",
								hands={name="Herculean Gloves", augments={'"Treasure Hunter"+1'}},
								legs={name="Herculean Trousers", augments={'"Treasure Hunter"+1'}},
				
				})
				sets.midcast.Duration = {head="Erilaz Galea +1",hands="Regal Gauntlets",legs="Futhark Trousers +3"}
				sets.midcast.Enhancing = {head="Carmine Mask +1",neck="Melic Torque",
											hands = "Runeist's Mitons +3",ear1="Mimir Earring",ear2="Andoaa Earring",
											back ="Merciful Cape",waist="Olympus Sash",legs="Carmine Cuisses +1"}
                sets.Phalanx = {head="Futhark Bandeau +1",body="Taeon Tabard",hands="Taeon Gloves",legs="Taeon Tights",feet="Taeon Boots",}				
                --Enmity set for high hate generating spells and JAs                
                sets.EnmityJA =  {ammo="Sapience Orb",
								head="Halitus Helm",
								neck="Unmoving Collar +1",
								ear2="Cryptic Earring",
								body="Emet Harness +1",
								hands="Kurys Gloves",
								ring1="Petrov Ring",
								ring2={name="Supershear Ring",priority=1},
								back={ name="Ogma's Cape", augments={'HP+60','Parrying rate+5%',}},
								waist="Kasiri Belt",
								legs={name="Erilaz Leg Guards +1",priority=1}, 
								feet="Ahosi Leggings"}
                sets.EnmityMidcast =  {
								head="Halitus Helm",neck="Futhark Torque +1",ear2="Cryptic Earring",
								body="Emet Harness +1",hands="Kurys Gloves",ring1="Petrov Ring",ring2="Supershear Ring",
								back={ name="Ogma's Cape", augments={'Spell interruption rate down-10%',}},
								legs="Erilaz Leg Guards +1", feet="Ahosi Leggings"} 								
                --Magic acc for enfeebles, handy for VW
                sets.MagicAcc = {ammo="Pemphredo Tathlum",
								head="Nyame Helm",
								neck="Moonbeam Necklace",
								ear2="Dignitary's Earring",
								body="Nyame Mail",
								hands="Ayanmo Manopolas +2",
								ring1="Stikini Ring +1",
								ring2="Metamorph Ring +1",
								back={ name="Ogma's Cape", augments={'Spell interruption rate down-10%',}},
								waist="Audumbla Sash",
								legs="Ayanmo Cosciales +2", 
								feet="Agwu's Pigaches"}             
                
				--initial macro/lockstyle call
				lockstyleset = 19
				set_macro_lock()				
                --Toggle TP sets button, change if you want; currently ALT+F9 toggles forward, CTRL+F9 toggles backwards
                --other stuff, don't touch
                ShadowType = 'None'
end
function sub_job_change(new,old)
				if new == nil  then
					else
					set_macro_lock()
				end 
end 

function set_macro_lock()
		windower.send_command('lua r xivcrossbar')
		windower.send_command('lua u dressup')
		windower.send_command('wait 3; org get')
		send_command('wait 5; input //gs equip sets.Utility.DT')
		send_command('wait 7; input /lockstyleset ' .. lockstyleset)
end


--the following section looks at the weather/day to see if the Hachirin-no-Obi is worth using
--add the following line to a section to have it check the element and equip the obi:
-->>>  mid_obi(spell.element,spell.name)
function mid_obi(spelement,spellname)
    if spelement == nil then
    spelement = "Light"
    end
    if spellname == nil then
    spellname = "Cure"
    end   
    elements = {}
        elements.list = S{'Fire','Ice','Wind','Earth','Lightning','Water','Light','Dark'}
        elements.number = {[0]="Fire",[1]="Ice",[2]="Wind",[3]="Earth",[4]="Lightning",[5]="Water",[6]="Light",[7]="Dark"}
        elements.weak = {['Light']='Dark', ['Dark']='Light', ['Fire']='Water', ['Ice']='Fire', ['Wind']='Ice', ['Earth']='Wind',
    ['Lightning']='Earth', ['Water']='Lightning'}
        weather = world.weather_element
        intensity = 1 + (world.weather_id % 2)
        day = world.day
        boost = 0
        obi = nil
        
       for _,buff in pairs (windower.ffxi.get_player().buffs) do
            if buff > 177 and buff < 186 then
                weather = elements.number[(buff - 178)]
                intensity = 1
            elseif buff > 588 and buff < 597 then
                weather = elements.number[(buff - 589)]
                intensity = 2
            end
            if spellname == "Swipe" or spellname == "Lunge" or spellname == "Vivacious Pulse" then
                if buff > 522 and buff < 531 then
                spelement = elements.number[(buff - 523)]
                end
            end
        end
        if weather == spelement then
        boost = boost + intensity
        elseif weather == elements.weak[spelement] then
        boost = boost - intensity
        end
        if day == spelement then
        boost = boost + 1
        elseif day == elements.weak[spelement] then
        boost = boost - 1
        end
        if boost > 0 then
            if player.inventory["Hachirin-no-Obi"] or player.wardrobe["Hachirin-no-Obi"] then
                equip({waist="Hachirin-no-Obi"})
            end
        end
end
                
function precast(spell,abil)
        --equips favorite weapon if disarmed
        if player.equipment.main == "empty" then
                equip({main="Epeolatry",sub="Utu Grip"})
        end
        if spell.action_type == 'Magic' then 
                equip(sets.DTMAX,sets.precast)            
        end
        if spell.skill == 'Enhancing Magic' then
                equip({waist="Siegel Sash",legs="Futhark Trousers +3"})
        end
        if string.find(spell.name,'Utsusemi') then
                equip({})
        end  
        if spell.name == 'Lunge' or spell.name == 'Swipe' then
                equip(sets.JA.Lunge)
                mid_obi(spell.element,spell.name)
					if buffactive['Tenebrae'] then
					equip({head="Pixie Hairpin +1"})
					end
					if buffactive['Tellus'] then
					equip({neck="Quanpur Necklace"})
					end
        end      
        --prevents Valiance/Vallation/Liement from being prevented by each other (cancels whichever is active)
        if spell.name == 'Valiance' or spell.name == 'Vallation' or spell.name == 'Liement' then
                if buffactive['Valiance'] then
                    cast_delay(0.2)
                    windower.ffxi.cancel_buff(535)
                elseif buffactive['Vallation'] then
                    cast_delay(0.2)
                    windower.ffxi.cancel_buff(531)
                elseif buffactive['Liement'] then
                    cast_delay(0.2)
                    windower.ffxi.cancel_buff(537)
                end
        end
        if spell.name == 'Vallation' or spell.name == 'Valiance' then
                equip(sets.EnmityJA,sets.JA.Vallation)
        end  
        if spell.name == 'Pflug' then
                equip(sets.EnmityJA,sets.JA.Pflug)
        end      
        if spell.name == 'Elemental Sforzo' or spell.name == 'Liement' then
                equip(sets.EnmityJA,{body="Futhark Coat +3"})
        end      
        if spell.name == 'Gambit' then
                equip(sets.EnmityJA,sets.JA.Gambit)
        end
        if spell.name == 'Rayke' then
                equip(sets.EnmityJA,sets.JA.Rayke)
        end
        if spell.name == 'Battuta' then
                equip(sets.EnmityJA,sets.JA.Battuta)
        end
		if spell.name == 'Swordplay' then
                equip(sets.EnmityJA,{hands="Futhark Mitons +3"})
        end
        if spell.name == 'Embolden' then
                equip({back="Evasionist's Cape"})
        end
        if spell.name == 'Vivacious Pulse' then
                equip(sets.JA.Pulse)
                mid_obi(spell.element,spell.name)
        end
        if spell.name == 'One for All' or spell.name == 'Odyllic Subterfuge' or spell.name == 'Warcry' 
        or spell.name == 'Provoke' or spell.name == 'Weapon Bash' then   
                equip(sets.EnmityJA)
        end
        if spell.name == 'Resolution' or spell.name == 'Ruinator' or spell.name == 'Swift Blade'  then
                equip(sets.WS,sets.Resolution)
					if player.tp >= 2500 then
					equip({ear1="Odr Earring"})
					end
        end
		if spell.name == 'Dimidiation'  then
                equip(sets.WS,sets.Dimidiation)
					if TP_ind < 2 then
						equip({head="Nyame Helm",body="Nyame Mail",hands="Nyame Gauntlets",legs="Nyame Mail", feet="Nyame Sollerets",})
					end
					if player.tp >= 2500 then
					equip({ear1="Mache Earring +1"})
					end
        end
        if spell.name == 'Spinning Slash' 
        or spell.name == 'Ground Strike'
        or spell.name == 'Steel Cyclone'    
        or spell.name == 'Savage Blade' then
                equip(sets.WS,sets.Single)
        end
		if string.find(spell.name,'Jump') then
		equip(sets.WS,sets.Resolution,{
		ear1="Brutal Earring", neck="Anu Torque",waist="Sailfi Belt +1"})
		end
		if spell.name == 'Upheaval'  then
                equip(sets.WS,sets.Upheaval)
					if player.tp == 3000 then
					equip({ear1="Ishvara Earring"})
					end
		end
		
		if spell.name == 'Steel Cyclone'  then
                equip(sets.WS,sets.SteelCyclone)
					if player.tp == 3000 then
					equip({ear1="Ishvara Earring"})
					end
		end
		
        if spell.name == 'Shockwave'
		or spell.name == 'Armor Break' then
            equip(sets.WS,sets.Shockwave)
        end
        if spell.name == 'Fell Cleave' or spell.name == 'Circle Blade' then
                equip(sets.WS,sets.Cleave)
        end
        if spell.name == 'Requiescat' then
                equip(sets.WS,sets.Req)
        end
        if spell.name == 'Vorpal Blade' or spell.name == 'Rampage' then
                equip(sets.WS,sets.Vorp)
        end
        if spell.name == 'Herculean Slash' 
        or spell.name == 'Freezebite'  
        or spell.name == 'Sanguine Blade' 
        or spell.name == 'Red Lotus Blade'
        or spell.name == 'Seraph Blade' then
                equip(sets.WS.Magic)
                mid_obi(spell.element,spell.name)
        end
        --prevents casting Utsusemi if you already have 3 or more shadows
        if spell.name == 'Utsusemi: Ichi' and ShadowType == 'Ni' and (buffactive['Copy Image (3)'] or buffactive['Copy Image (4+)']) then
            cancel_spell()
        end
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
        if buffactive.sleep and player.hp > 100 and player.status == "Engaged" then 
                equip({})
        end
		
end            
  
function midcast(spell,act,arg) 
        if spell.action_type == 'Magic' then 
                equip(sets.DTMAX,sets.midcast)         
        end  
        if spell.skill == 'Enhancing Magic' then
                equip(sets.midcast.Duration)
                if spell.name == "Stoneskin" then
                    equip(sets.midcast,{waist="Siegel Sash"})
				elseif spell.name == "Aquaveil" then
					equip(sets.midcast)
                elseif string.find(spell.name,'Bar') then
                    equip(sets.midcast.Enhancing,{legs="Futhark Trousers +3"})
				elseif spell.name== 'Temper' then
                    equip(sets.midcast.Enhancing,{legs="Futhark Trousers +3"})
                end
        end
		if spell.name == "Repose"
		or spell.skill == 'Enfeebling Magic' then
                equip(sets.MagicAcc)
		end
		if spell.skill == 'Dark Magic' then
                equip(sets.MagicAcc,{head="Pixie Hairpin +1",neck="Erra Pendant",ring1="Stikini Ring +1",ring2="Evanescence Ring",})
        end
		if spell.name == "Poisonga" then
				equip(sets.DTMAX,sets.midcast)
		end
        if spell.name == 'Foil'
		or spell.name == 'Flash'
		or spell.name == 'Stun'
		or spell.name == "Jettatura"
		or spell.name == "Blank Gaze"
		or  string.find(spell.name,'Absorb')
		or spell.name == "Geist Wall" then 
                equip(sets.EnmityMidcast)
        end 
 		if  spell.name == 'Frightful Roar' then
                equip(sets.midcast.TH)
        end 
        if spell.name == 'Phalanx' then
                equip(sets.Phalanx,{legs="Futhark Trousers +3"})
        end
        if spell.name == 'Refresh' then
                equip({head="Erilaz Galea +1",waist="Gishdubar Sash"})
        end 		
        if string.find(spell.name,'Regen') then
                equip({head="Runeist's Bandeau +3"})
        end
        if spell.skill == 'Elemental Magic' then
                equip(sets.JA.Lunge)
                mid_obi(spell.element,spell.name)
        end
        --cancels Ni shadows (if there are only 1 or 2) when casting Ichi
        if spell.name == 'Utsusemi: Ichi' and ShadowType == 'Ni' and (buffactive['Copy Image'] or buffactive['Copy Image (2)']) then
                windower.ffxi.cancel_buff(66)
                windower.ffxi.cancel_buff(444)
        end
end
 
function aftercast(spell)
        equip_current()
        if string.find(spell.name,'Utsusemi') and not spell.interrupted then
            if spell.name == 'Utsusemi: Ichi' then
            ShadowType = 'Ichi'
            elseif spell.name == 'Utsusemi: Ni' then
            ShadowType = 'Ni'
            end
        end
end
 
function status_change(new,old)
    equip_current()
end 
  
function equip_TP()
    equip(sets.TP,sets.TP[sets.TP.index[TP_ind]])
        --equips offensive gear despite being on defensive set if you have shadows
        if TP_ind == 4 and ((buffactive['Copy Image (2)'] or buffactive['Copy Image (3)'] or buffactive['Copy Image (4+)']) or buffactive['Third Eye'] or buffactive['Blink']) then
            equip()
        end
        --equips DW gear if using two weapons
        if player.equipment.sub == "Tramontane Axe" or player.equipment.sub == "Pukulatmuj" or player.equipment.sub == "Anahera Sword" then
            equip({})
        end
        --equips offensive gear and relic boots during Battuta
        if buffactive.battuta then
            --remains on defensive set if Avoidance Down is active
            if buffactive['Avoidance Down'] then
            else
                if TP_ind == 4 then
                    equip()
                end
            equip({})
            end
        end
		
		if TP_ind == 3 and player.equipment.main == "Epeolatry" then
			equip(sets.TP.Hybrid.Epeo)
				if player.hpp < 75 then
				equip(sets.TP.Hybrid)
				else
			end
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
            equip({})
        end
end
 
function equip_idle()
    equip(sets.Utility.DT)
        --auto-equip defensive gear when hit with terror/petrify/stun/sleep
        if buffactive['terror'] or buffactive['petrification'] or buffactive['stun'] or buffactive['sleep'] then
                equip(sets.Utility.DT)
        end
	    if player.equipment.main == "empty" then
                equip({main="Epeolatry",sub="Utu Grip"})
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
end
             
function self_command(command)
        if command == 'toggle TP set' then
                TP_ind = TP_ind +1
                if TP_ind > #sets.TP.index then TP_ind = 1 end
                send_command('@input /echo <----- '..sets.TP.index[TP_ind]..' Set Active! ----->')
                equip_current()
        elseif command == 'reverse TP set' then
                TP_ind = TP_ind -1
                if TP_ind == 0 then TP_ind = #sets.TP.index end
                send_command('@input /echo <----- '..sets.TP.index[TP_ind]..' Set Active! ----->')
                equip_current()
        end
end