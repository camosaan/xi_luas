function build_HUD()
  
-- Only thing you should need to change here are set_positions and set_locations, just the X and Y
-- values until happy with positioning. Will eventually move this to global configs.
  
-- Box, background, borders    
  
        hudBord = 'sam_hud_border'
        
        windower.prim.create(hudBord)
        windower.prim.set_color(hudBord, 200, 32, 32, 32)
        windower.prim.set_position(hudBord, options.HUD.x+2, options.HUD.y)
        windower.prim.set_size(hudBord, 2002, 18)
        windower.prim.set_visibility(hudBord, true)
        
        hudBG = 'sam_hud_background'
        
        windower.prim.create(hudBG)
        windower.prim.set_color(hudBG, 100, 0, 0, 0)
        windower.prim.set_position(hudBG, options.HUD.x, options.HUD.y-2)
        windower.prim.set_size(hudBG, 2004, 22)
        windower.prim.set_visibility(hudBG, true) 
	
--Labels & Value mappings
	
		rtWeaponLabel = 'sam_realtime_weapon_label'
		
        windower.text.create(rtWeaponLabel)
		windower.text.set_location(rtWeaponLabel, options.HUD.x+4, options.HUD.y)
		windower.text.set_bg_color(rtWeaponLabel, 0, 0, 0, 0)
		windower.text.set_color(rtWeaponLabel, 255, 255, 255, 255)
		windower.text.set_font(rtWeaponLabel, 'Arial')
		windower.text.set_font_size(rtWeaponLabel, 11)
		windower.text.set_bold(rtWeaponLabel, true)
		windower.text.set_italic(rtWeaponLabel, false)
		windower.text.set_text(rtWeaponLabel, 'Weapon:')
		windower.text.set_bg_visibility(rtWeaponLabel, options.HUD.visible)
        windower.text.set_visibility(rtWeaponLabel, options.HUD.visible)	
		
		rtWeaponValue = 'sam_realtime_weapon_value'
		
        windower.text.create(rtWeaponValue)
		windower.text.set_location(rtWeaponValue, options.HUD.x+72, options.HUD.y)
		windower.text.set_bg_color(rtWeaponValue, 0, 0, 0, 0)
		windower.text.set_color(rtWeaponValue, 255, 102, 178, 255)
		windower.text.set_font(rtWeaponValue, 'Arial')
		windower.text.set_font_size(rtWeaponValue, 11)
		windower.text.set_bold(rtWeaponValue, false)
		windower.text.set_italic(rtWeaponValue, true)
		windower.text.set_text(rtWeaponValue, WeaponArray[WeaponIndex])
		windower.text.set_bg_visibility(rtWeaponValue, options.HUD.visible)
        windower.text.set_visibility(rtWeaponValue, options.HUD.visible)		
	
		rtStanceLabel = 'sam_realtime_stance_label'
		
        windower.text.create(rtStanceLabel)
		windower.text.set_location(rtStanceLabel, options.HUD.x+210, options.HUD.y)
		windower.text.set_bg_color(rtStanceLabel, 0, 0, 0, 0)
		windower.text.set_color(rtStanceLabel, 255, 255, 255, 255)
		windower.text.set_font(rtStanceLabel, 'Arial')
		windower.text.set_font_size(rtStanceLabel, 11)
		windower.text.set_bold(rtStanceLabel, true)
		windower.text.set_italic(rtStanceLabel, false)
		windower.text.set_text(rtStanceLabel, 'Stance:')
		windower.text.set_bg_visibility(rtStanceLabel, options.HUD.visible)
        windower.text.set_visibility(rtStanceLabel, options.HUD.visible)	
		
		rtStanceValue = 'sam_realtime_stance_value'
		
        windower.text.create(rtStanceValue)
		windower.text.set_location(rtStanceValue, options.HUD.x+270, options.HUD.y)
		windower.text.set_bg_color(rtStanceValue, 0, 0, 0, 0)
		windower.text.set_color(rtStanceValue, 255, 102, 178, 255)
		windower.text.set_font(rtStanceValue, 'Arial')
		windower.text.set_font_size(rtStanceValue, 11)
		windower.text.set_bold(rtStanceValue, false)
		windower.text.set_italic(rtStanceValue, true)
		windower.text.set_text(rtStanceValue, '--')
		windower.text.set_bg_visibility(rtStanceValue, options.HUD.visible)
        windower.text.set_visibility(rtStanceValue, options.HUD.visible)		

		rtACCLabel = 'sam_realtime_acc_label'
		
        windower.text.create(rtACCLabel)
		windower.text.set_location(rtACCLabel, options.HUD.x+330, options.HUD.y)
		windower.text.set_bg_color(rtACCLabel, 0, 0, 0, 0)
		windower.text.set_color(rtACCLabel, 255, 255, 255, 255)
		windower.text.set_font(rtACCLabel, 'Arial')
		windower.text.set_font_size(rtACCLabel, 11)
		windower.text.set_bold(rtACCLabel, true)
		windower.text.set_italic(rtACCLabel, false)
		windower.text.set_text(rtACCLabel, 'Acc. Level:')
		windower.text.set_bg_visibility(rtACCLabel, options.HUD.visible)
        windower.text.set_visibility(rtACCLabel, options.HUD.visible)

		rtACCValue = 'sam_realtime_acc_value'		
		
        windower.text.create(rtACCValue)
		windower.text.set_location(rtACCValue, options.HUD.x+415, options.HUD.y)
		windower.text.set_bg_color(rtACCValue, 0, 0, 0, 0)
		windower.text.set_color(rtACCValue, 255, 102, 178, 255)
		windower.text.set_font(rtACCValue, 'Arial')
		windower.text.set_font_size(rtACCValue, 11)
		windower.text.set_bold(rtACCValue, false)
		windower.text.set_italic(rtACCValue, true)
		windower.text.set_text(rtACCValue, '--')
		windower.text.set_bg_visibility(rtACCValue, options.HUD.visible)
        windower.text.set_visibility(rtACCValue, options.HUD.visible)			

		rtArmorLabel = 'sam_realtime_armor_label'
		
        windower.text.create(rtArmorLabel)
		windower.text.set_location(rtArmorLabel, options.HUD.x+1830, options.HUD.y)
		windower.text.set_bg_color(rtArmorLabel, 0, 0, 0, 0)
		windower.text.set_color(rtArmorLabel, 255, 255, 255, 255)
		windower.text.set_font(rtArmorLabel, 'Arial')
		windower.text.set_font_size(rtArmorLabel, 11)
		windower.text.set_bold(rtArmorLabel, true)
		windower.text.set_italic(rtArmorLabel, false)
		windower.text.set_text(rtArmorLabel, 'Defense Mode:')
		windower.text.set_bg_visibility(rtArmorLabel, options.HUD.visible)
        windower.text.set_visibility(rtArmorLabel, options.HUD.visible)	

		rtArmorValue = 'sam_realtime_armor_value'		
		
        windower.text.create(rtArmorValue)
		windower.text.set_location(rtArmorValue, options.HUD.x+1942, options.HUD.y)
		windower.text.set_bg_color(rtArmorValue, 0, 0, 0, 0)
		windower.text.set_color(rtArmorValue, 255, 51, 255, 51)
		windower.text.set_font(rtArmorValue, 'Arial')
		windower.text.set_font_size(rtArmorValue, 11)
		windower.text.set_bold(rtArmorValue, false)
		windower.text.set_italic(rtArmorValue, true)
		windower.text.set_text(rtArmorValue, '--')
		windower.text.set_bg_visibility(rtArmorValue, options.HUD.visible)
        windower.text.set_visibility(rtArmorValue, options.HUD.visible)		
		
		rtAutoAMLabel = 'sam_realtime_autoam_label'
		
        windower.text.create(rtAutoAMLabel)
		windower.text.set_location(rtAutoAMLabel, options.HUD.x+1630, options.HUD.y)
		windower.text.set_bg_color(rtAutoAMLabel, 0, 0, 0, 0)
		windower.text.set_color(rtAutoAMLabel, 255, 255, 255, 255)
		windower.text.set_font(rtAutoAMLabel, 'Arial')
		windower.text.set_font_size(rtAutoAMLabel, 11)
		windower.text.set_bold(rtAutoAMLabel, true)
		windower.text.set_italic(rtAutoAMLabel, false)
		windower.text.set_text(rtAutoAMLabel, 'Auto-Aftermath:')
		windower.text.set_bg_visibility(rtAutoAMLabel, options.HUD.visible)
        windower.text.set_visibility(rtAutoAMLabel, options.HUD.visible)	

		rtAutoAMValue = 'sam_realtime_autoam_value'		
		
        windower.text.create(rtAutoAMValue)
		windower.text.set_location(rtAutoAMValue, options.HUD.x+1750, options.HUD.y)
		windower.text.set_bg_color(rtAutoAMValue, 0, 0, 0, 0)
		windower.text.set_color(rtAutoAMValue, 255, 51, 255, 51)
		windower.text.set_font(rtAutoAMValue, 'Arial')
		windower.text.set_font_size(rtAutoAMValue, 11)
		windower.text.set_bold(rtAutoAMValue, false)
		windower.text.set_italic(rtAutoAMValue, true)
		windower.text.set_text(rtAutoAMValue, '--')
		windower.text.set_bg_visibility(rtAutoAMValue, options.HUD.visible)
        windower.text.set_visibility(rtAutoAMValue, options.HUD.visible)			
		
end

-- Cleanup HUD on unload
  
function file_unload()
	windower.prim.delete(hudBord or "")
	windower.prim.delete(hudBG or "")
	windower.text.delete(rtStanceLabel or "")
	windower.text.delete(rtStanceValue or "")	
	windower.text.delete(rtArmorLabel or "")
	windower.text.delete(rtArmorValue or "")	
	windower.text.delete(rtACCVLabel or "")
	windower.text.delete(rtACCValue or "")
	windower.text.delete(rtAutoAMLabel or "")
	windower.text.delete(rtAutoAMValue or "")	
	windower.text.delete(rtWeaponLabel or "")
	windower.text.delete(rtWeaponValue or "")		
end
  