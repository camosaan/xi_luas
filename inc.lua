--------------------------------------------------------------------------------------------------
-- FILE: inc.lua
-- DESC: General utility functions that can be used by any job files.
--------------------------------------------------------------------------------------------------
-- Offense/Defense --
local off = 'atk'
local def = 'none'
local swap = true
local mb = 'on'

-- Special Spell Groups --
local spell_groups =
{
    -- Cure --
    ['Cure']       = 'Cure',
    ['Cure II']    = 'Cure',
    ['Cure III']   = 'Cure',
    ['Cure IV']    = 'Cure',
    ['Cure V']     = 'Cure',
    ['Cure VI']    = 'Cure',
    ['Cura']       = 'Cure',
    ['Cura II']    = 'Cure',
    ['Cura III']   = 'Cure',
    ['Curaga']     = 'Cure',
    ['Curaga II']  = 'Cure',
    ['Curaga III'] = 'Cure',
    ['Curaga IV']  = 'Cure',
    ['Curaga V']   = 'Cure',
    
    ['Blizzard'] = 'Low',
    ['Fire'] = 'Low',
    ['Stone'] = 'Low',
    ['Aero'] = 'Low',
    ['Thunder'] = 'Low',
    ['Water'] = 'Low',
    ['Blizzard II'] = 'Low',
    ['Fire II'] = 'Low',
    ['Stone II'] = 'Low',
    ['Aero II'] = 'Low',
    ['Thunder II'] = 'Low',
    ['Water II'] = 'Low',
    ['Blizzara'] = 'Low',
    ['Fira'] = 'Low',
    ['Stonra'] = 'Low',
    ['Aera'] = 'Low',
    ['Thundra'] = 'Low',
    ['Watera'] = 'Low',
    ['Blizzaaga'] = 'Low',
    ['Firaga'] = 'Low',
    ['Stonaga'] = 'Low',
    ['Aeroga'] = 'Low',
    ['Thundaga'] = 'Low',
    ['Waterga'] = 'Low',
    
    

    -- Status Removal --
    ['Poisona']  = 'StatusRemoval',
    ['Paralyna'] = 'StatusRemoval',
    ['Silena']   = 'StatusRemoval',
    ['Blindna']  = 'StatusRemoval',
    ['Cursna']   = 'StatusRemoval',
    ['Stona']    = 'StatusRemoval',
    ['Viruna']   = 'StatusRemoval',
    ['Erase']    = 'StatusRemoval',

    -- Barspell --
    ['Barfire']     = 'BarElement',
    ['Barstone']    = 'BarElement',
    ['Barwater']    = 'BarElement',
    ['Baraero']     = 'BarElement',
    ['Barblizzard'] = 'BarElement',
    ['Barthunder']  = 'BarElement',
    ['Barfira']     = 'BarElement',
    ['Barstonra']   = 'BarElement',
    ['Barwatera']   = 'BarElement',
    ['Baraera']     = 'BarElement',
    ['Barblizzara'] = 'BarElement',
    ['Barthundra']  = 'BarElement',

    -- Raise --
    ['Raise']       = 'Raise',
    ['Raise II']    = 'Raise',
    ['Raise III']   = 'Raise',
    ['Arise']       = 'Raise',
    ['Reraise']     = 'Raise',
    ['Reraise II']  = 'Raise',
    ['Reraise III'] = 'Raise',

    -- Protect --
    ['Protect']       = 'Protect',
    ['Protect II']    = 'Protect',
    ['Protect III']   = 'Protect',
    ['Protect IV']    = 'Protect',
    ['Protect V']     = 'Protect',
    ['Protectra']     = 'Protect',
    ['Protectra II']  = 'Protect',
    ['Protectra III'] = 'Protect',
    ['Protectra IV']  = 'Protect',
    ['Protectra V']   = 'Protect',

    -- Shell --
    ['Shell']       = 'Shell',
    ['Shell II']    = 'Shell',
    ['Shell III']   = 'Shell',
    ['Shell IV']    = 'Shell',
    ['Shell V']     = 'Shell',
    ['Shellra']     = 'Shell',
    ['Shellra II']  = 'Shell',
    ['Shellra III'] = 'Shell',
    ['Shellra IV']  = 'Shell',
    ['Shellra V']   = 'Shell',

    -- Regen --
    ['Regen']     = 'Regen',
    ['Regen II']  = 'Regen',
    ['Regen III'] = 'Regen',
    ['Regen IV']  = 'Regen',
    ['Regen V']   = 'Regen',

    -- Refresh --
    ['Refresh']    = 'Refresh',
    ['Refresh II'] = 'Refresh',
    ['Refresh III'] = 'Refresh',

    -- Teleports --
    ['Teleport-Holla'] = 'Teleport',
    ['Teleport-Dem']   = 'Teleport',
    ['Teleport-Mea']   = 'Teleport',
    ['Teleport-Altep'] = 'Teleport',
    ['Teleport-Yhoat'] = 'Teleport',
    ['Teleport-Vahzl'] = 'Teleport',
    ['Recall-Pashh']   = 'Teleport',
    ['Recall-Meriph']  = 'Teleport',
    ['Recall-Jugner']  = 'Teleport',



    -- Bard Songs --
    ['Valor Minuet']       = 'Minuet',
    ['Valor Minuet II']    = 'Minuet',
    ['Valor Minuet III']   = 'Minuet',
    ['Valor Minuet IV']    = 'Minuet',
    ['Valor Minuet V']     = 'Minuet',
    ["Knight's Minne"]     = 'Minne',
    ["Knight's Minne II"]  = 'Minne',
    ["Knight's Minne III"] = 'Minne',
    ["Knight's Minne IV"]  = 'Minne',
    ["Knight's Minne V"]   = 'Minne',
    ['Advancing March']    = 'March',
    ['Victory March']      = 'March',
    ['Sword Madrigal']     = 'Madrigal',
    ['Blade Madrigal']     = 'Madrigal',
    ["Hunter's Prelude"]   = 'Prelude',
    ["Archer's Prelude"]   = 'Prelude',
    ['Sheepfoe Mambo']     = 'Mambo',
    ['Dragonfoe Mambo']    = 'Mambo',
    ['Raptor Mazurka']     = 'Mazurka',
    ['Chocobo Mazurka']    = 'Mazurka',
    ["Mage's Ballad"]      = 'Ballad',
    ["Mage's Ballad II"]   = 'Ballad',
    ["Mage's Ballad III"]  = 'Ballad',
    ["Army's Paeon"]       = 'Paeon',
    ["Army's Paeon II"]    = 'Paeon',
    ["Army's Paeon III"]   = 'Paeon',
    ["Army's Paeon IV"]    = 'Paeon',
    ["Army's Paeon V"]     = 'Paeon',
    ["Army's Paeon VI"]    = 'Paeon',
    ['Fire Carol']         = 'Carol',
    ['Ice Carol']          = 'Carol',
    ['Wind Carol']         = 'Carol',
    ['Earth Carol']        = 'Carol',
    ['Lightning Carol']    = 'Carol',
    ['Water Carol']        = 'Carol',
    ['Light Carol']        = 'Carol',
    ['Dark Carol']         = 'Carol',
    ['Fire Carol II']      = 'Carol',
    ['Ice Carol II']       = 'Carol',
    ['Wind Carol II']      = 'Carol',
    ['Earth Carol II']     = 'Carol',
    ['Lightning Carol II'] = 'Carol',
    ['Water Carol II']     = 'Carol',
    ['Light Carol II']     = 'Carol',
    ['Dark Carol II']      = 'Carol',
    ['Foe Lullaby']        = 'Lullaby',
    ['Foe Lullaby II']     = 'Lullaby',
    ['Horde Lullaby']      = 'Horde',
    ['Horde Lullaby II']   = 'Horde',
    ['Fire Threnody']      = 'Threnody',
    ['Ice Threnody']       = 'Threnody',
    ['Wind Threnody']      = 'Threnody',
    ['Earth Threnody']     = 'Threnody',
    ['Lightning Threnody'] = 'Threnody',
    ['Water Threnody']     = 'Threnody',
    ['Light Threnody']     = 'Threnody',
    ['Dark Threnody']      = 'Threnody',
    ['Battlefield Elegy']  = 'Elegy',
    ['Carnage Elegy']      = 'Elegy',
    ['Foe Requiem']        = 'Requiem',
    ['Foe Requiem II']     = 'Requiem',
    ['Foe Requiem III']    = 'Requiem',
    ['Foe Requiem IV']     = 'Requiem',
    ['Foe Requiem V']      = 'Requiem',
    ['Foe Requiem VI']     = 'Requiem',
    ['Foe Requiem VII']    = 'Requiem',
    
        ["Army's Paeon"]    = 'Paeon',
    ["Army's Paeon II"]     = 'Paeon',
    ["Army's Paeon III"]   = 'Paeon',
    ["Army's Paeon IV"]     = 'Paeon',
    ['Foe Requiem V']      = 'Paeon',
    ['Foe Requiem VI']     = 'Paeon',
    ['Foe Requiem VII']    = 'Paeon',
    
    ['Sinewy Etude']     = 'Etude',
    ['Dextrous Etude']   = 'Etude',
    ['Vivacious Etude']  = 'Etude',
    ['Quick Etude']      = 'Etude',
    ['Learned Etude']    = 'Etude',
    ['Spirited Etude']   = 'Etude',
    ['Enchanting Etude'] = 'Etude',
    ['Herculean Etude']  = 'Etude',
    ['Uncanny Etude']    = 'Etude',
    ['Vital Etude']      = 'Etude',
    ['Swift Etude']      = 'Etude',
    ['Sage Etude']       = 'Etude',
    ['Logical Etude']    = 'Etude',
    ['Bewitching Etude'] = 'Etude',

    ['Utsusemi: Ichi'] = 'Utsusemi',
    ['Utsusemi: Ni']   = 'Utsusemi',
    ['Utsusemi: San']   = 'Utsusemi',

    ['Banish']      = 'Banish',
    ['Banish II']   = 'Banish',
    ['Banish III']  = 'Banish',
    ['Banishga']    = 'Banish',
    ['Banishga II'] = 'Banish',

    ['Slow']        = 'Enfeeble-MND',
    ['Slow II']     = 'Enfeeble-MND',
    ['Paralyze']    = 'Enfeeble-MND',
    ['Paralyze II'] = 'Enfeeble-MND',
    ['Distract']    = 'Enfeeble-MND',
	['Gravity']    = 'Enfeeble-MND',
	['Gravity II']    = 'Enfeeble-MND',

    ['Distract III'] = 'Enfeeble-MND',
    ['Frazzle']    = 'Enfeeble-MND',

    ['Frazzle III'] = 'Enfeeble-MND',
    ['Addle']    = 'Enfeeble-MND',
    ['Addle II'] = 'Enfeeble-MND',



    ['Holy']    = 'Holy',
    ['Holy II'] = 'Holy',

    ['Drain']    = 'Drain',
    ['Drain II'] = 'Drain',
    ['Aspir']    = 'Aspir',
    ['Aspir II'] = 'Aspir',
    
    ['Absorb-Str']   = 'Absorb',
    ['Absorb-Dex']   = 'Absorb',
    ['Absorb-Vit']   = 'Absorb',
    ['Absorb-Agi']   = 'Absorb',
    ['Absorb-Int']   = 'Absorb',
    ['Absorb-Mnd']   = 'Absorb',
    ['Absorb-Chr']   = 'Absorb',
    ['Absorb-Acc']   = 'Absorb',
    ['Absorb-TP']    = 'Absorb',
    ['Absorb-Attri'] = 'Absorb',

    ['Burn']  = 'Enfeeble-Ele',
    ['Frost'] = 'Enfeeble-Ele',
    ['Choke'] = 'Enfeeble-Ele',
    ['Rasp']  = 'Enfeeble-Ele',
    ['Shock'] = 'Enfeeble-Ele',
    ['Drown'] = 'Enfeeble-Ele',

    ['Pyrohelix']   = 'Helix',
    ['Cryohelix']   = 'Helix',
    ['Anemohelix']  = 'Helix',
    ['Geohelix']    = 'Helix',
    ['Ionohelix']   = 'Helix',
    ['Hydrohelix']  = 'Helix',
    ['Luminohelix'] = 'Helix',
    ['Noctohelix']  = 'Helix',
    ['Pyrohelix II']   = 'Helix',
    ['Cryohelix II']   = 'Helix',
    ['Anemohelix II']  = 'Helix',
    ['Geohelix II']    = 'Helix',
    ['Ionohelix II']   = 'Helix',
    ['Hydrohelix II']  = 'Helix',
    ['Luminohelix II'] = 'Helix',
    ['Noctohelix II']  = 'Helix',

    ['Firestorm']    = 'Storm',
    ['Hailstorm']    = 'Storm',
    ['Windstorm']    = 'Storm',
    ['Sandstorm']    = 'Storm',
    ['Thunderstorm'] = 'Storm',
    ['Rainstorm']    = 'Storm',
    ['Aurorastorm']  = 'Storm',
    ['Voidstorm']    = 'Storm',

    ['Fire Maneuver']    = 'Maneuver',
    ['Ice Maneuver']     = 'Maneuver',
    ['Wind Maneuver']    = 'Maneuver',
    ['Earth Maneuver']   = 'Maneuver',
    ['Thunder Maneuver'] = 'Maneuver',
    ['Water Maneuver']   = 'Maneuver',
    ['Light Maneuver']   = 'Maneuver',
    ['Dark Maneuver']    = 'Maneuver',
    
    ['Haste']            = 'EnhancingD',
    ['Haste II']         = 'EnhancingD',
    ['Flurry']		 = 'EnhancingD',
    ['Flurry II']        = 'EnhancingD',

    ['Firestorm']    = 'EnhancingD',
    ['Hailstorm']    = 'EnhancingD',
    ['Windstorm']    = 'EnhancingD',
    ['Sandstorm']    = 'EnhancingD',
    ['Thunderstorm'] = 'EnhancingD',
    ['Rainstorm']    = 'EnhancingD',
    ['Aurorastorm']  = 'EnhancingD',
    ['Voidstorm']    = 'EnhancingD',
    
        --Blu Groups--
    
        --STR--
    ['Vertical cleave'] = 'BluP',
    ['Death Scissors'] = 'BluP',
    ['Empty thrash'] = 'BluP',
    ['Dimensional Death'] = 'BluP',
    ['Quadrastrike'] = 'BluP',
    ['Bloodrake'] = 'BluP',
    ['Heavy strike'] = 'BluP',
    
    	--STRDEX--
    ['Disseverment']= 'BluP',
    ['Hysteric Barrage']= 'BluP',
    ['Frenetic Rip']= 'BluP',
    ['Seedspray']= 'BluP',
    ['Vanity Dive']= 'BluP',
    ['Goblin rush']= 'BluP',
    ['Paralyzing Triad']= 'BluP',
    ['Thrashing Assault']= 'BluP',
    
    
    	--STRVIT--
    ['Quad. Continuum']= 'BluP',
    ['Delta Thrust']= 'BluP',
    ['Cannonball']= 'BluP',
    ['Glutinous Dart']= 'BluP',
    ['Sinker Drill']= 'BluP',
    
    	--STRMND--
    ['Whirl of Rage']= 'BluP',
    
    	--AGI--
    ['Benthic Typhoon']= 'BluP',
    ['Final Sting']= 'BluP',
    ['Spiral Spin']= 'BluP',
    
        	--ENM--
    ['Jettatura']= 'BluENM',
   -- ['Blank Gaze']= 'BluENM',
   -- ['Geist Wall']= 'BluENM',
   -- ['Sheep Song']= 'BluENM',
     ['Exuviation']= 'BluENM',
   --['Healing Breeze']= 'BluENM',
    ['Barsleep']= 'BluENM',
    ['Blaze Spikes']= 'BluENM',
    ['Fantod']= 'BluENM',
    ['Temporal Shift']= 'BluENM',
    ['Actinic Burst']= 'BluENM',
    ['Provoke']= 'BluENM',
    ['Flash']= 'BluENM',
    ['Foil']= 'BluENM',
    ['Warcry']= 'BluENM',
    
        --BluSkill--
    ['Diamonhide']= 'BluSkill',        
    ['Occultation']= 'BluSkill',
	['Magic Barrier']= 'BluSkill',
    
        --MAGI--
    ['Molting Plumage'] = 'BluM',
    
        --MSTR--
    ['Subduction'] = 'BluM',
    
    --MSTR--
    ['Entomb'] = 'BluM',
    
        --MDEX--
    ['Charged Whisker'] = 'BluM',
    
    	--INT--
    ['Gates of Hades']= 'BluM',
    ['Leafstorm']= 'BluM',
    ['Firespit']= 'BluM',
    ['Acrid stream']= 'BluM',
    ['Regurgitation']= 'BluM',
    ['Corrosive Ooze']= 'BluM',
    ['Thermal Pulse']= 'BluM',
    ['Magic Hammer']= 'BluM',
    ['Everyone. Grudge']= 'BluM',
    ['Water Bomb']= 'BluM',
    ['Dark Orb']= 'BluM',
    ['Thunderbolt']= 'BluM',
    ['Tem. Upheaval']= 'BluM',
    ['Embalming Earth']= 'BluM',
    ['Foul Waters']= 'BluM',
    ['Rending Deluge']= 'BluM',
    ['Droning Whirlwind']= 'BluM',
    ['Subduction']= 'BluM',
    ['Spectral Floe']= 'BluM',
    ['Tenebral Crush']= 'BluM',
	['Anvil Lightning']= 'BluM',
    ['Searing Tempest']= 'BluM',
    ['Molting Plumage']= 'BluM',
        ['Diffusion Ray']= 'BluM',
        ['Cursed Sphere']= 'BluM',
    	
        --MDMG--
    ['Sandspin'] = 'BluMDMG',
    
    	--Bluecures
    ['Magic Fruit']= 'BluCure',
    ['Plenilune Embrace']= 'BluCure',
    ['Wild Carrot']= 'BluCure',
    ['Pollen']= 'BluCure',
	['Restoral']= 'BluCure',
    
      --Blue Add effect--
    ['Saurian Slide'] ='BluAE',
    ['Sudden Lunge'] ='BluAE',
    ['Tourbilion'] ='BluAE',
    ['Sweeping Gouge'] ='BluAE',
    
    --Blu Debuff--
    ['Blank Gaze'] = 'BluMacc',
	['Geist Wall'] = 'BluMacc',
	['Voracious Trunk'] = 'BluMacc',
    ['Sheep Song'] = 'BluMacc',
    ['Dream Flower'] = 'BluMacc',
    ['Soporific'] = 'BluMacc',
    ['Yawn'] = 'BluMacc',
    ['Absolute Terror'] = 'BluMacc',
    ['Blistering Roar'] = 'BluMacc',
    ['Filamented Hold'] = 'BluMacc',
    ['Feather Tickle'] = 'BluMacc',
    ['Regurgitation'] = 'BluMacc',
    ['Magic Hammer'] = 'BluMacc',
    ['MP Drainkiss'] = 'BluMacc',
    ['Retinal Glare'] = 'BluMacc',
	['Cruel Joke'] = 'BluMacc',
	['Reaving Wind'] = 'BluMacc',
	['Silent Storm'] = 'BluMacc',
	['Light of Penance'] = 'BluMacc',
	['Ice Break'] = 'BluMacc',
}

local spell_ignore_skill = 
S{
    'Teleport'
}

-- ToAU Zone List --
toau_zones = 
S{
    "Leujaoam Sanctum",
    "Mamool Ja Training Grounds",
    "Lebros Cavern","Periqia",
    "Ilrusi Atoll",
    "Nyzul Isle",
    "Bhaflau Remnants",
    "Arrapago Remnants",
    "Silver Sea Remnants",
    "Zhayolm Remnants"
}

--------------------------------------------------------------------------------------------------
-- NAME: Init.
--------------------------------------------------------------------------------------------------
function inc_init()
    -- Base Sets --
    sets.offense = {}
    sets.defense = {}
    sets.fc = {}
    sets.ja = {}
    sets.ws = {}
    sets.midcast = {}
    sets.mb = {}
	sets.mp = {}
	sets.ac = {}

    send_command('clearbinds')

    -- Configure Keybinds --
    send_command('wait 0.2; bind %numpad0 gs c numpad0')
    send_command('wait 0.2; bind %numpad1 gs c numpad1')
    send_command('wait 0.2; bind %numpad2 gs c numpad2')
    send_command('wait 0.2; bind %numpad3 gs c numpad3')
    send_command('wait 0.2; bind %numpad4 gs c numpad4')
    send_command('wait 0.2; bind %numpad5 gs c numpad5')
    send_command('wait 0.2; bind %numpad6 gs c numpad6')
    send_command('wait 0.2; bind %numpad7 gs c numpad7')
    send_command('wait 0.2; bind %numpad8 gs c numpad8')
    send_command('wait 0.2; bind %numpad9 gs c numpad9')

    send_command('wait 0.2; bind %1 gs c std1')
    send_command('wait 0.2; bind %2 gs c std2')
    send_command('wait 0.2; bind %3 gs c std3')
    send_command('wait 0.2; bind %4 gs c std4')
    send_command('wait 0.2; bind %5 gs c std5')
    send_command('wait 0.2; bind %6 gs c std6')
    send_command('wait 0.2; bind %7 gs c std7')
    send_command('wait 0.2; bind %8 gs c std8')
    send_command('wait 0.2; bind %9 gs c std9')
    send_command('wait 0.2; bind %0 gs c std0')
    send_command('wait 0.2; bind %- gs c std-')
    send_command('wait 0.2; bind %= gs c std=')

    send_command('wait 0.2; bind %^1 gs c ctl1')
    send_command('wait 0.2; bind %^2 gs c ctl2')
    send_command('wait 0.2; bind %^3 gs c ctl3')
    send_command('wait 0.2; bind %^4 gs c ctl4')
    send_command('wait 0.2; bind %^5 gs c ctl5')
    send_command('wait 0.2; bind %^6 gs c ctl6')
    send_command('wait 0.2; bind %^7 gs c ctl7')
    send_command('wait 0.2; bind %^8 gs c ctl8')
    send_command('wait 0.2; bind %^9 gs c ctl9')
    send_command('wait 0.2; bind %^0 gs c ctl0')
    send_command('wait 0.2; bind %^- gs c ctl-')
    send_command('wait 0.2; bind %^= gs c ctl=')

    send_command('wait 0.2; bind %!1 gs c alt1')
    send_command('wait 0.2; bind %!2 gs c alt2')
    send_command('wait 0.2; bind %!3 gs c alt3')
    send_command('wait 0.2; bind %!4 gs c alt4')
    send_command('wait 0.2; bind %!5 gs c alt5')
    send_command('wait 0.2; bind %!6 gs c alt6')
    send_command('wait 0.2; bind %!7 gs c alt7')
    send_command('wait 0.2; bind %!8 gs c alt8')
    send_command('wait 0.2; bind %!9 gs c alt9')
    send_command('wait 0.2; bind %!0 gs c alt0')
    send_command('wait 0.2; bind %!- gs c alt-')
    send_command('wait 0.2; bind %!= gs c alt=')
	
	send_command('wait 0.2; bind %!^1 gs c ca1')
	send_command('wait 0.2; bind %!^2 gs c ca2')
	send_command('wait 0.2; bind %!^3 gs c ca3')
	send_command('wait 0.2; bind %!^4 gs c ca4')
	send_command('wait 0.2; bind %!^5 gs c ca5')
	send_command('wait 0.2; bind %!^6 gs c ca6')
	send_command('wait 0.2; bind %!^7 gs c ca7')
	send_command('wait 0.2; bind %!^8 gs c ca8')
	send_command('wait 0.2; bind %!^9 gs c ca9')
	send_command('wait 0.2; bind %!^0 gs c ca0')
	send_command('wait 0.2; bind %!^- gs c ca-')
	send_command('wait 0.2; bind %!^= gs c ca=')
	
	send_command('wait 0.2; bind %~1 gs c shi1')
	send_command('wait 0.2; bind %~2 gs c shi2')
	send_command('wait 0.2; bind %~3 gs c shi3')
	send_command('wait 0.2; bind %~4 gs c shi4')
	send_command('wait 0.2; bind %~5 gs c shi5')
	send_command('wait 0.2; bind %~6 gs c shi6')
	send_command('wait 0.2; bind %~7 gs c shi7')
	send_command('wait 0.2; bind %~8 gs c shi8')
	send_command('wait 0.2; bind %~9 gs c shi9')
	send_command('wait 0.2; bind %~0 gs c shi0')
	send_command('wait 0.2; bind %~- gs c shi-')
	send_command('wait 0.2; bind %~= gs c shi=')

    send_command('wait 0.2; bind ` input /target <bt>')
end

--------------------------------------------------------------------------------------------------
-- NAME: File Unload.
--------------------------------------------------------------------------------------------------
function file_unload()
    -- Clear Keybinds --
    -- send_command('clearbinds')
end

--------------------------------------------------------------------------------------------------
-- NAME: Cancel Buffs.
-- DESC: Function to cancel buffs if they'd conflict with using the spell you're attempting.
--------------------------------------------------------------------------------------------------
function cancel_buffs(spell)
    if(spell.action_type == 'Ability') then
        local abil_recasts = windower.ffxi.get_ability_recasts()
        if(abil_recasts[spell.index] and (abil_recasts[spell.index] > 0)) then
            add_to_chat(123,'Cancel '..spell.english..': Ability waiting on recast.')
            cancel_spell()
            return true
        end
    elseif(spell.action_type == 'Magic') then
        local spell_recasts = windower.ffxi.get_spell_recasts()
        if(spell_recasts[spell.index] and (spell_recasts[spell.index] > 0)) then
            add_to_chat(123,'Cancel '..spell.english..': Spell waiting on recast.')
            cancel_spell()
            return true
        end
    end
    
    -- Cancel Sneak --
    if(buffactive.sneak) then
        if(spell.english == 'Spectral Jig') then
            cast_delay(0.2)
            send_command('cancel sneak')
        elseif((spell.english == 'Sneak') and (spell.target.type == 'SELF')) then
            send_command('cancel sneak')
        elseif spell.english:startswith('Monomi') then
            send_command('cancel sneak')
        end
    end
    --cor rules
    if spell.english == "Light Shot" or spell.english == "Dark Shot" then
        equip(sets.ja['QDA'])
        
        elseif spell.english == 'Water Shot' then
        equip(sets.ja['QDTP'])
    
    elseif spell.type == 'CorsairShot' then
        equip(sets.ja['Quick Draw'])
        
    end
    
    if spell.type == 'CorsairRoll' or spell.english == "Double-Up" then
         
            sets.ja['Phantom Roll'] = sets.ja['Phantom Roll']
            equip(sets.ja['Phantom Roll'])
 
    end

                  
                    
     
    if spell.english == "Blitzer's Roll" then
        equip(sets.ja["Blitzer's Roll"])
    end
    if spell.english == "Tactician's Roll" then
        equip(sets.ja["Tactician's Roll"])
    end
    if spell.english == "Courser's Roll" then
        equip(sets.ja["Courser's Roll"])
    end
    if spell.english == "Castor's Roll" then
        equip(sets.ja["Caster's Roll"])
    end
	
			 if spell.english == "Valiance" then
        equip(sets.ja["Valiance"])
    end
	
			 if spell.english == "Vallation" then
        equip(sets.ja["Vallation"])
    end
	
			 if spell.english == "Pflug" then
        equip(sets.ja["Pflug"])
    end
	
			 if spell.english == "Battuta" then
        equip(sets.ja["Battuta"])
    end
	
			 if spell.english == "Liement" then
        equip(sets.ja["Liement"])
    end
	
			 if spell.english == "Gambit" then
        equip(sets.ja["Gambit"])
    end
	
			 if spell.english == "Rayke" then
        equip(sets.ja["Rayke"])
    end
	
			 if spell.english == "Swipe" then
        equip(sets.ja["Swipe"])
    end
	
			 if spell.english == "Lunge" then
        equip(sets.ja["Lunge"])
    end
	
	
	
	
	    if spell.english == "Reverse Flourish" then
        equip(sets.ja["Reverse Flourish"])
    end
	
		 if spell.english == "Climactic Flourish" then
        equip(sets.ja["Climactic Flourish"])
    end
	
	if spell.type == "Waltz" then	
		equip(sets.ja['Waltz'])
		end
	
	    if spell.type == "Step" then
	if sets.step[spell.english] then
            equip(sets.step[spell.english])
        else
            equip(sets.step)
      end
	  end

	if spell.type == "Jig" then
        if spell.english == 'Spectral Jig' and buffactive.Sneak then
            cast_delay(0.2)
            send_command('cancel Sneak')
		
        end
		end
		
		if spell.type == "Jig" then
  
		    equip(sets.jig)
        end
		
		  if spell.type == 'Waltz' then
        if buffactive['Saber Dance'] then
            cast_delay(0.2)
            send_command('cancel Saber Dance')
		
        end
		end
		
		
  if spell.type == 'Samba' then
        if buffactive['Fan Dance'] then
            cast_delay(0.2)
            send_command('cancel Fan Dance')
		
        end
		end
		  if spell.type == 'Samba' then
        
			equip(sets.samba)
        end
		
        
	if spell.type:endswith('Flourish') then
        if sets.flourish[spell.english] then
            equip(sets.flourish[spell.english])
        end
		end
		
		


    -- Cancel Shadows --
 --   if(spell.english == 'Utsusemi: Ichi') then
 --       send_command('cancel copy image*')
--    end

    -- Cancel Stoneskin --
    if(spell.english == 'Stoneskin') then
        send_command('cancel stoneskin')
    end

    return false
end

--------------------------------------------------------------------------------------------------
-- NAME: Toggle Offense
--------------------------------------------------------------------------------------------------
function toggle_offense()
    if(off == 'atk') then
        off = 'acc'
        add_to_chat(104, '-- Offense: acc --')
    elseif(off == 'acc') then
        off = 'mp'
        add_to_chat(104, '-- Offense: refresh/th --')
    else
        off = 'atk'
        add_to_chat(104, '-- Offense: atk --')
    end

    eq_default()
end


--------------------------------------------------------------------------------------------------
-- NAME: Toggle Swap
------------------------------------------------------------------------------

function toggle_swap()
    if(swap) then
        swap = false
        add_to_chat(104,'Swap: Off')
    else
        swap = true
        add_to_chat(104,'Swap: On')
    end
end
--------------------------------------------------------------------------------------------------
-- NAME: Toggle Defense
--------------------------------------------------------------------------------------------------
function toggle_defense()
    -- None/MDT/PDT Toggle --
    if(def == 'none') then
        def = 'mdt'
        add_to_chat(104, '-- Defense: MDT --')
    elseif(def == 'mdt') then
        def = 'pdt'
        add_to_chat(104, '-- Defense: PDT --')
	elseif(def == 'pdt') then
        def = 'tur'
        add_to_chat(104, '-- Defense: TUR --')	
	
    else
        def = 'none'
        add_to_chat(104, '-- Defense: None --')
    end

    eq_default()
end

function toggle_mb()
	if(mb == 'off') then
		mb = 'on' 
		add_to_chat(104, '-- MB --') 
	elseif(mb== 'on') then
		mb = 'mp'
		add_to_chat(104, '-- MP --') 
	elseif(mb== 'mp') then
		mb = 'off'
		add_to_chat(104, '-- Free --')
		end
	end
	function toggle_Auto_AM()
	if(Auto_AM == 'off') then
		Auto_AM = 'Enabled'
		add_to_chat(104, '-- AAM --')
	else
		Auto_AM = 'off'
		add_to_chat(104, '-- spam --')
		end
	end
	
	function toggle_ac()
	if(ac == 'off') then
		ac = 'on'
		add_to_chat(104, '-- AC --')
	else
		ac = 'off'
		add_to_chat(104, '-- low --')
		end
	end
	
--------------------------------------------------------------------------------------------------
-- NAME: Get Offense.
--------------------------------------------------------------------------------------------------
function get_offense()
    return off
end

--------------------------------------------------------------------------------------------------
-- NAME: Get Defense.
--------------------------------------------------------------------------------------------------
function get_defense()
    return def
end

function get_mb()
    return on
end

function get_ac()
    return on
end
--------------------------------------------------------------------------------------------------
-- NAME: Get Spell Group.
--------------------------------------------------------------------------------------------------
function get_group(spell)
    return spell_groups[spell.english]
end

--------------------------------------------------------------------------------------------------
-- NAME: Change Spell
-- DESC: Cancel the previous spell and replace it with the specified spell
--------------------------------------------------------------------------------------------------
function change_spell(spell)
    cancel_spell()
    send_command(spell)
end

--------------------------------------------------------------------------------------------------
-- Is Target PC?
--------------------------------------------------------------------------------------------------
function is_target_pc()
    if(player.target.type == 'NONE')   then return true end
    if(player.target.type == 'SELF')   then return true end
    if(player.target.type == 'PLAYER') then return true end

    return false
end

--------------------------------------------------------------------------------------------------
-- Is Target Enemy?
--------------------------------------------------------------------------------------------------
function is_target_enemy()
    return player.target.type == 'MONSTER'
end

--------------------------------------------------------------------------------------------------
-- NAME: Equip Defense Gear.
--------------------------------------------------------------------------------------------------
function eq_defense()
    -- Apply Defense --
    if(sets.defense[def]) then
        equip(sets.defense[def])
    end
end

--------------------------------------------------------------------------------------------------
-- NAME: Equip Default Gear
--------------------------------------------------------------------------------------------------
function eq_default()
    -- Save TP --
if(swap) then
    enable('Main', 'Sub', 'Range')
else
   disable('Main', 'Sub', 'Range')
end

if(player.status == 'Engaged') then
        if(sets.offense[off]) then
            equip(sets.offense[off])
        end

    end
	
	    if((buffactive['Sublimation: Activated']) and player.status == 'Idle') then
            equip(sets.sub)
        
    
    -- Idle Set --
    elseif(player.status == 'Idle') then
        equip(sets.idle)
    end
    

    

    -- Apply Defense --
    eq_defense()
    
        if(player.status == 'Resting') then
       equip(sets.rest)
   end

end

--------------------------------------------------------------------------------------------------
-- NAME: Equip Default Precast Gear
--------------------------------------------------------------------------------------------------
function eq_default_precast(spell)
    -- Cancel Overwritten Buffs --
    cancel_buffs(spell)

    -- Magic PreCast --
    if(spell.action_type == 'Magic') then
        -- Generic Fast Cast --
        equip(sets.fc)

        -- Type Fast Cast --
        if(sets.fc[spell.type]) then
            equip(sets.fc[spell.type])
        end

        -- Skill Fast Cast --
        if(sets.fc[spell.skill]) then
            equip(sets.fc[spell.skill])
        end

        -- Group Fast Cast --
        local group = spell_groups[spell.english]
        if(group and sets.fc[group]) then
            equip(sets.fc[group])
        end

        -- Spell Fast Cast --
        if(sets.fc[spell.english]) then
            equip(sets.fc[spell.english])
        end

        -- Apply Defense --
      --  eq_defense()
    end

    -- Ability PreCast --
    if(spell.action_type == 'Ability') then
        -- Job Ability --
        if((spell.type == 'JobAbility') and sets.ja[spell.english]) then
            equip(sets.ja[spell.english])
        end
		
		
				if((spell.type == 'WeaponSkill') and sets.ac[spell.english]) and (ac=='on') then 
                equip(sets.ac[spell.english])
				end

        -- Weapon Skill -- 
		if((spell.type == 'WeaponSkill') and sets.ws[spell.english]) then 
                equip(sets.ws[spell.english])
				end
        if spell.english == "Rudra's Storm" then
            if buffactive['Climactic Flourish'] then
            equip(sets.ws['CRudras'])
        
            elseif((spell.type == 'WeaponSkill') and sets.ws[spell.english]) then 
                equip(sets.ws[spell.english])
				-- Mythic Auto-AM controls
        elseif WeaponArray[WeaponIndex] == "Tizona" then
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
            elseif spell.english == "Expiacion" and not buffactive["Aftermath: Lv.3"]  and Auto_AM == 'Enabled' and player.tp < 3000 then
                cancel_spell()
                add_to_chat(123, spell.name..' Canceled: [No aftermath active and not enough TP!]')
                return
            end   
        end  
        if ((spell.name == 'Leaden Salute') or (spell.name == 'Wildfire') or (spell.name == 'Aeolian Edge') or (spell.name == 'Sanguine Blade') or (spell.type == 'CorsairShot')) and ((spell.element == world.weather_element) or (spell.element == world.day_element)) then
            equip({ waist="Hachirin-no-Obi"})
        end
	end
    end    
end
--------------------------------------------------------------------------------------------------
-- NAME: Equip Default Midcast Gear
--------------------------------------------------------------------------------------------------
function eq_default_midcast(spell)
    local group = spell_groups[spell.english]

    -- Magic MidCast --
    if(spell.action_type == 'Magic') then
        -- Generic MidCast --
        equip(sets.midcast)

        -- Type MidCast --
        if(sets.midcast[spell.type]) then
            equip(sets.midcast[spell.type])
        end

        -- Skill MidCast --
        if(sets.midcast[spell.skill]) then
            equip(sets.midcast[spell.skill])
        end

        -- Group MidCast --
        if(group and sets.midcast[group]) then
            equip(sets.midcast[group])
        end

        -- Spell MidCast --
        if(sets.midcast[spell.english]) then
            equip(sets.midcast[spell.english])
        end
        
                    -- Magic MidCast --
    if(spell.action_type == 'Magic') and(mb == 'on') then
        -- Generic MidCast --
        equip(sets.mb)
        end

        -- Type MidCast --
        if(sets.mb[spell.type]) and(mb == 'on') then
            equip(sets.mb[spell.type])
        end

        -- Skill MidCast --
        if(sets.mb[spell.skill]) and(mb == 'on') then
            equip(sets.mb[spell.skill])
        end

        -- Group MidCast --
        if(group and sets.mb[group]) and(mb == 'on') then
            equip(sets.mb[group])
        end

        -- Spell MidCast --
        if(sets.mb[spell.english]) and(mb == 'on') then
            equip(sets.mb[spell.english])
        end
		
		                    -- Magic MidCast --
    if(spell.action_type == 'Magic') and(mb == 'mp') then
        -- Generic MidCast --
        equip(sets.mp)
        end

        -- Type MidCast --
        if(sets.mb[spell.type]) and(mb == 'mp') then
            equip(sets.mb[spell.type])
        end

        -- Skill MidCast --
        if(sets.mb[spell.skill]) and(mb == 'mp') then
            equip(sets.mp[spell.skill])
        end

        -- Group MidCast --
        if(group and sets.mb[group]) and(mb == 'mp') then
            equip(sets.mp[group])
        end

        -- Spell MidCast --
        if(sets.mb[spell.english]) and(mb == 'mp') then
            equip(sets.mp[spell.english])
        end

                if spell.action_type == "Magic" then
        if spell.element == world.weather_element then
            equip(sets.obi[spell.element])
    elseif  spell.element == world.day_element then
    	    equip(sets.day[spell.element])
        end
        end
		
		
        -- Apply Defense --
      --  eq_defense()
    end
end

--------------------------------------------------------------------------------------------------
-- NAME: Equip Balrahn --
--------------------------------------------------------------------------------------------------
function eq_balrahn()
    if(toau_zones:contains(zone)) then
        equip({ring1 = "Balrahn's Ring"})
    end
end
