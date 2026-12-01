local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_choose.hero_choose_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.hero_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.battle.hero"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "client.paragon"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.pet_cell"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "paragon.hero_choose"
L12_1 = 52

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "paragon"
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  A0_2.layout = "ui/hero_choose/paragon_window.layout"
  L2_2 = {}
  L3_2 = {}
  L3_2.layout = "ui/hero_choose/middle_panel.layout"
  L2_2[1] = L3_2
  A0_2.layout_subitems = L2_2
  A0_2._time = 0
  A0_2.opponent_model = A1_2
  L2_2 = L7_1.get_opponent
  L3_2 = L4_1.instance
  L4_2 = A0_2.opponent_model
  L4_2 = L4_2.opponent_uid
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  A0_2.opponent = L3_2
  A0_2.is_resurrect_available = false
end

L11_1._init = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_mod_tags
  L1_2(L2_2)
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_mod_info
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.create_info_panel
  L1_2(L2_2)
end

L11_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_cell.layout"
  return L1_2
end

L11_1.get_hero_layout = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/guild_boss_enemy_cell.layout"
  return L1_2
end

L11_1.get_opponent_layout = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = L12_1
  return L1_2
end

L11_1.get_delegate_size = L13_1

function L13_1(A0_2, A1_2)
  local L2_2
  L2_2 = A1_2.is_dead
  if not L2_2 then
    L2_2 = A1_2.is_defend
    if not L2_2 then
      L2_2 = A1_2.is_locked
    end
  end
  return L2_2
end

L11_1.is_hero_locked = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.heroes
  L3_2 = L1_2.model
  L3_2 = L3_2.paragon
  L4_2 = {}
  A0_2.heroes = L4_2
  L4_2 = {}
  A0_2.heroes_not_available = L4_2
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = L2_1
      L12_2 = L11_2
      L11_2 = L11_2.is_hero_disabled
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L11_2 = L1_2.model
        L11_2 = L11_2.paragon_heroes
        L11_2 = L11_2[L7_2]
        L12_2 = L11_2
        L11_2 = L11_2.dump
        L14_2 = L1_2
        L13_2 = L1_2.server_time
        L13_2, L14_2 = L13_2(L14_2)
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = L3_1.unit_type
        L12_2 = L12_2.hero
        L11_2.type = L12_2
        L12_2 = L10_2.position
        L11_2.position = L12_2
        L12_2 = L10_2.role
        L11_2.role = L12_2
        L12_2 = L6_1
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        L12_2 = L12_2.gs
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L11_2.def = L10_2
        L12_2 = L1_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_hero_max_gs
        L14_2 = L9_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L3_2.is_hero_available
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L12_2 = not L12_2
        L11_2.is_locked = L12_2
        L12_2 = L11_2.is_locked
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.heroes
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.heroes_not_available
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
end

L11_1.fill_heroes_enemies = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  A0_2.pets = L1_2
  L1_2 = {}
  A0_2.pets_not_available = L1_2
  L1_2 = L4_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.pets
  L3_2 = L1_2.model
  L3_2 = L3_2.paragon
  L4_2 = pairs
  L5_2 = L2_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = tonumber
    L10_2 = L7_2
    L9_2 = L9_2(L10_2)
    L10_2 = L2_1.units
    L10_2 = L10_2.by_id
    L10_2 = L10_2[L9_2]
    if L10_2 then
      L11_2 = L2_1
      L12_2 = L11_2
      L11_2 = L11_2.is_hero_disabled
      L13_2 = L10_2
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
        L11_2 = L1_2.model
        L11_2 = L11_2.paragon_heroes
        L11_2 = L11_2[L7_2]
        L12_2 = L11_2
        L11_2 = L11_2.dump
        L14_2 = L1_2
        L13_2 = L1_2.server_time
        L13_2, L14_2 = L13_2(L14_2)
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L12_2 = L3_1.unit_type
        L12_2 = L12_2.pet
        L11_2.type = L12_2
        L11_2.def = L10_2
        L13_2 = A0_2
        L12_2 = A0_2.get_hero_gs
        L14_2 = L11_2
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.gs = L12_2
        L12_2 = L11_2.gs
        L11_2.power = L12_2
        L12_2 = L1_2.available
        L13_2 = L12_2
        L12_2 = L12_2.get_pet_max_gs
        L14_2 = L11_2.id
        L12_2 = L12_2(L13_2, L14_2)
        L11_2.max_gs = L12_2
        L12_2 = L3_2.is_hero_available
        L13_2 = L8_2
        L12_2 = L12_2(L13_2)
        L12_2 = not L12_2
        L11_2.is_locked = L12_2
        L12_2 = L11_2.is_locked
        if not L12_2 then
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.pets
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        else
          L12_2 = table
          L12_2 = L12_2.insert
          L13_2 = A0_2.pets_not_available
          L14_2 = L11_2
          L12_2(L13_2, L14_2)
        end
      end
    end
  end
end

L11_1.fill_pets = L13_1

function L13_1(A0_2)
  local L1_2
end

L11_1.get_filter_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "window_caption"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = 80
  L4_2 = 0
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L11_1.setup_window_type = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = A2_2.is_locked
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A1_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["spaceport.min_hero_level_format"]
    L9_2 = L2_1.paragon_settings
    L9_2 = L9_2.unit_min_level
    L7_2.level = L9_2
    L7_2[1] = L8_2
    L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
    L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
    return
  else
    L3_2 = A2_2.is_dead
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A1_2
      L6_2 = TRSTR
      L6_2 = L6_2["paragon.dead"]
      L3_2(L4_2, L5_2, L6_2)
      return
    else
      L3_2 = A2_2.is_defend
      if L3_2 then
        L4_2 = A0_2
        L3_2 = A0_2.show_notification_popup
        L5_2 = A1_2
        L6_2 = TRSTR
        L6_2 = L6_2["paragon.used"]
        L3_2(L4_2, L5_2, L6_2)
        return
      end
    end
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.check_hero_list_popup
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.check_hero_list_popup = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if not L3_2 then
    L3_2 = A1_2.is_locked
    if not L3_2 then
      L3_2 = A1_2.is_defend
      if not L3_2 then
        L3_2 = L11_1.baseclass
        L3_2 = L3_2.on_hero_list_click
        L4_2 = A0_2
        L5_2 = A1_2
        L6_2 = A2_2
        L3_2(L4_2, L5_2, L6_2)
      end
    end
  end
end

L11_1.on_hero_list_click = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2.is_dead
  if L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.show_notification_popup
    L5_2 = A2_2
    L6_2 = TRSTR
    L6_2 = L6_2["paragon.dead"]
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = false
    return L3_2
  else
    L3_2 = A1_2.is_defend
    if L3_2 then
      L4_2 = A0_2
      L3_2 = A0_2.show_notification_popup
      L5_2 = A2_2
      L6_2 = TRSTR
      L6_2 = L6_2["paragon.used"]
      L3_2(L4_2, L5_2, L6_2)
      L3_2 = false
      return L3_2
    end
  end
  L3_2 = true
  return L3_2
end

L11_1.try_select_hero = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L4_2 = A2_2.is_dead
  if not L4_2 then
    L4_2 = A2_2.is_defend
    if not L4_2 then
      goto lbl_8
    end
  end
  A3_2 = true
  ::lbl_8::
  L4_2 = L5_1.fill_layout
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "hero_cell"
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = A1_2
  end
  L6_2 = A2_2
  L7_2 = {}
  L8_2 = A3_2 or L8_2
  if not A3_2 then
    L8_2 = A2_2.is_locked
  end
  L7_2.disabled = L8_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A2_2.is_dead
  if L4_2 then
    L4_2 = L5_1.set_dead_visible
    L5_2 = A1_2
    L6_2 = true
    L4_2(L5_2, L6_2)
    L5_2 = A1_2
    L4_2 = A1_2.findSkinWidget
    L6_2 = "died"
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      L5_2 = A1_2
      L4_2 = A1_2.findWidget
      L6_2 = "died"
      L4_2 = L4_2(L5_2, L6_2)
    end
    L5_2 = TRSTR
    L5_2 = L5_2["paragon.dead"]
    L4_2.caption = L5_2
  else
    L4_2 = A2_2.is_defend
    if L4_2 then
      L4_2 = L5_1.set_dead_visible
      L5_2 = A1_2
      L6_2 = true
      L4_2(L5_2, L6_2)
      L5_2 = A1_2
      L4_2 = A1_2.findSkinWidget
      L6_2 = "died"
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L5_2 = A1_2
        L4_2 = A1_2.findWidget
        L6_2 = "died"
        L4_2 = L4_2(L5_2, L6_2)
      end
      L5_2 = TRSTR
      L5_2 = L5_2["paragon.used"]
      L4_2.caption = L5_2
    else
      L4_2 = L5_1.set_dead_visible
      L5_2 = A1_2
      L6_2 = false
      L4_2(L5_2, L6_2)
    end
  end
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "arrow"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
    L5_2 = ipairs
    L6_2 = A2_2.def
    L6_2 = L6_2.tags
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = A0_2._sp_tags
      if L10_2 then
        L10_2 = A0_2._sp_tags
        L10_2 = L10_2[L9_2]
      end
      if L10_2 then
        L4_2.visible = true
        L11_2 = L10_2.key
        if L11_2 == "negative_tags" then
          L11_2 = images
          L11_2 = L11_2.icons
          L11_2 = L11_2.arrow_down
          if L11_2 then
            goto lbl_94
          end
        end
        L11_2 = images
        L11_2 = L11_2.icons
        L11_2 = L11_2.arrow_up_new
        ::lbl_94::
        L4_2.image = L11_2
        L11_2 = L0_1.iif
        L12_2 = A3_2
        L13_2 = "#808080"
        L14_2 = "#ffffff"
        L11_2 = L11_2(L12_2, L13_2, L14_2)
        L4_2.colour = L11_2
      end
    end
  end
end

L11_1.fill_hero = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = "ui/hero_choose/paragon_hero_items.layout"
  return L1_2
end

L11_1.get_delegate_layout = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  L2_2 = not L2_2
  if L2_2 then
    L2_2 = A1_2
  end
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.set_next_btn_enabled
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end

L11_1.set_next_btn_enabled = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2
  L2_2 = A0_2.lock_battle
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_notification_popup
    L4_2 = A1_2
    L5_2 = TRSTR
    L5_2 = L5_2["server_is_update.popup"]
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end

L11_1.show_lock_battle_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = {}
  A0_2._sp_tags = L1_2
  L1_2 = A0_2._sp_tags
  L2_2 = A0_2.opponent
  L2_2 = L2_2.negative_mod
  L3_2 = {}
  L3_2.key = "negative_tags"
  L4_2 = L2_1.paragon_settings
  L4_2 = L4_2.tag_negative_mod
  L3_2.val = L4_2
  L1_2[L2_2] = L3_2
  L1_2 = A0_2._sp_tags
  L2_2 = A0_2.opponent
  L2_2 = L2_2.positive_mod
  L3_2 = {}
  L3_2.key = "positive_tags"
  L4_2 = L2_1.paragon_settings
  L4_2 = L4_2.tag_positive_mod
  L3_2.val = L4_2
  L1_2[L2_2] = L3_2
end

L11_1.fill_mod_tags = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = pairs
  L2_2 = A0_2._sp_tags
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = "goto_filter_tag_"
    L7_2 = L4_2
    L6_2 = L6_2 .. L7_2
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = L6_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = L7_2
      L8_2 = L7_2.createWidget
      L10_2 = "ImageWidget"
      L11_2 = "ng_common_image_keep_aspect"
      L12_2 = MyGUI
      L12_2 = L12_2.IntCoord
      L13_2 = 20
      L14_2 = 0
      L15_2 = 15
      L16_2 = 16
      L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L13_2 = MyGUI
      L13_2 = L13_2.Align
      L14_2 = ""
      L13_2 = L13_2(L14_2)
      L14_2 = ""
      L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
      L8_2.inheritsPick = true
      L9_2 = L5_2.key
      if L9_2 == "negative_tags" then
        L9_2 = images
        L9_2 = L9_2.icons
        L9_2 = L9_2.arrow_down
        if L9_2 then
          goto lbl_42
        end
      end
      L9_2 = images
      L9_2 = L9_2.icons
      L9_2 = L9_2.arrow_up_new
      ::lbl_42::
      L8_2.image = L9_2
    end
  end
end

L11_1.update_mod_info = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L4_2 = pairs
  L5_2 = A1_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2 in L4_2, L5_2, L6_2 do
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "goto_"
    L11_2 = L7_2
    L10_2 = L10_2 .. L11_2
    L8_2 = L8_2(L9_2, L10_2)
    L10_2 = L8_2
    L9_2 = L8_2.eventMouseButtonPressed
    
    function L11_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L1_3 = A2_2
      L2_3 = L1_3
      L1_3 = L1_3.get_current_tab
      L1_3 = L1_3(L2_3)
      L1_3 = L1_3.name
      L2_3 = L7_2
      if L1_3 == L2_3 then
        L1_3 = A0_2
        L2_3 = L1_3
        L1_3 = L1_3.show_tabs_popup
        L3_3 = A2_2
        L4_3 = L3_3
        L3_3 = L3_3.get_current_tab
        L3_3 = L3_3(L4_3)
        L3_3 = L3_3.tag
        L4_3 = A0_3
        L5_3 = TRSTR
        L6_3 = "team.hint_category_"
        L7_3 = L7_2
        L6_3 = L6_3 .. L7_3
        L5_3 = L5_3[L6_3]
        L6_3 = A3_2
        L1_3(L2_3, L3_3, L4_3, L5_3, L6_3)
      end
    end
    
    L9_2(L10_2, L11_2)
  end
end

L11_1.create_tabs_popup = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = A0_2._sp_tags
  L5_2 = L5_2[A1_2]
  if L5_2 then
    L5_2 = A3_2
    L6_2 = [[

#0fe7ff]]
    L7_2 = L0_1.format
    L8_2 = {}
    L9_2 = TRSTR
    L10_2 = "paragon."
    L11_2 = A0_2._sp_tags
    L11_2 = L11_2[A1_2]
    L11_2 = L11_2.key
    L12_2 = ".info"
    L10_2 = L10_2 .. L11_2 .. L12_2
    L9_2 = L9_2[L10_2]
    L10_2 = A0_2._sp_tags
    L10_2 = L10_2[A1_2]
    L10_2 = L10_2.val
    L8_2.proc = L10_2
    L8_2[1] = L9_2
    L7_2 = L7_2(L8_2)
    A3_2 = L5_2 .. L6_2 .. L7_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.show_notification_popup
  L7_2 = A2_2
  L8_2 = A3_2
  L9_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L11_1.show_tabs_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "hero_choose_heroes"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = MyGUI
  L2_2 = L2_2.IntPoint
  L3_2 = L1_2.left
  L4_2 = L1_2.top
  L4_2 = L4_2 + 36
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.position = L2_2
  L2_2 = MyGUI
  L2_2 = L2_2.IntSize
  L3_2 = L1_2.width
  L4_2 = L1_2.height
  L4_2 = L4_2 - 36
  L2_2 = L2_2(L3_2, L4_2)
  L1_2.size = L2_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "select_bg_w"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "info_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = MyGUI
  L4_2 = L4_2.LayoutManager
  L4_2 = L4_2.getInstancePtr
  L4_2 = L4_2()
  L5_2 = L4_2
  L4_2 = L4_2.loadLayout
  L6_2 = "ui/paragon/resurrect_panel.layout"
  L7_2 = ""
  L8_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L4_2[1]
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "tags_info_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L7_2 = L4_2
  L6_2 = L4_2.findWidget
  L8_2 = "resurrect_btn"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L6_2
  L6_2 = L6_2.eventMouseButtonClick
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.on_resurrect_btn_click
    L3_3 = A0_3
    L1_3(L2_3, L3_3)
  end
  
  L6_2(L7_2, L8_2)
  L7_2 = L5_2
  L6_2 = L5_2.findWidget
  L8_2 = "tag_positive"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.findWidget
  L9_2 = "tag_negative"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.opponent
  L8_2 = L8_2.positive_mod
  L9_2 = A0_2.opponent
  L9_2 = L9_2.negative_mod
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.tags
  L10_2 = L10_2[L8_2]
  L6_2.image = L10_2
  L10_2 = images
  L10_2 = L10_2.icons
  L10_2 = L10_2.tags
  L10_2 = L10_2[L9_2]
  L7_2.image = L10_2
  L11_2 = L6_2
  L10_2 = L6_2.eventMouseButtonClick
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L8_2
    L5_3 = "paragon.up_tags.descr"
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L10_2(L11_2, L12_2)
  L11_2 = L7_2
  L10_2 = L7_2.eventMouseButtonClick
  
  function L12_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_info_tags_popup
    L3_3 = A0_3
    L4_3 = L9_2
    L5_3 = "paragon.down_tags.descr"
    L1_3(L2_3, L3_3, L4_3, L5_3)
  end
  
  L10_2(L11_2, L12_2)
  L11_2 = L5_2
  L10_2 = L5_2.findWidget
  L12_2 = "tag_negative_descr"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L5_2
  L11_2 = L5_2.findWidget
  L13_2 = "tag_positive_descr"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["paragon.up_tags.short_descr"]
  L15_2 = L2_1.paragon_settings
  L15_2 = L15_2.tag_positive_mod
  L13_2.value = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L11_2.caption = L12_2
  L12_2 = L0_1.format
  L13_2 = {}
  L14_2 = TRSTR
  L14_2 = L14_2["paragon.down_tags.short_descr"]
  L15_2 = L2_1.paragon_settings
  L15_2 = L15_2.tag_negative_mod
  L13_2.value = L15_2
  L13_2[1] = L14_2
  L12_2 = L12_2(L13_2)
  L10_2.caption = L12_2
  L13_2 = A0_2
  L12_2 = A0_2.update_info_panel
  L12_2(L13_2)
end

L11_1.create_info_panel = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = L4_1.instance
  L3_2 = L2_2.model
  L3_2 = L3_2.paragon
  L4_2 = L3_2
  L3_2 = L3_2.get_units_reset_cost
  L6_2 = L2_2
  L5_2 = L2_2.server_time
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L5_2(L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  if L3_2 > L4_2 then
    L4_2 = L10_1.need_more_gems
    L5_2 = {}
    L6_2 = TRSTR
    L6_2 = L6_2["pve_boss.recurrect_need_gems"]
    L5_2.text_format = L6_2
    L5_2.cost = L3_2
    L4_2(L5_2)
    return
  end
  L4_2 = L9_1.reset_cooldown
  L5_2 = {}
  L5_2.type = "reset"
  L5_2.category = "paragon_heroes"
  L4_2 = L4_2(L5_2)
  L6_2 = L2_2
  L5_2 = L2_2.execute
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L5_2 = require
    L6_2 = "scenes.paragon_battle_scene"
    L5_2 = L5_2(L6_2)
    L6_2 = application
    L6_2 = L6_2.stat
    L7_2 = L6_2
    L6_2 = L6_2.spent
    L8_2 = {}
    L9_2 = L3_1.currency
    L9_2 = L9_2._tostring
    L10_2 = L4_2.currency
    L9_2 = L9_2[L10_2]
    L8_2.currency = L9_2
    L9_2 = L4_2.spent_currency
    L8_2.amount = L9_2
    L9_2 = L0_1.merge
    L10_2 = L5_2.get_stat_data
    L10_2 = L10_2()
    L11_2 = {}
    L11_2.k1 = "hero_revival"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.mechanics = L9_2
    L9_2 = L2_2.model
    L9_2 = L9_2.user
    L9_2 = L9_2.resources
    L9_2 = L9_2.gems
    L8_2.value = L9_2
    L6_2(L7_2, L8_2)
    L7_2 = A0_2
    L6_2 = A0_2.update_window_data
    L6_2(L7_2)
  end
end

L11_1.on_resurrect_btn_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "select_bg_w"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "info_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "resurrect_btn"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.findWidget
  L5_2 = "tags_info_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L4_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.paragon
  L6_2 = L4_2
  L5_2 = L4_2.has_dead_units
  L5_2 = L5_2(L6_2)
  L2_2.visible = L5_2
  if L5_2 then
    L7_2 = L4_2
    L6_2 = L4_2.get_units_reset_cost
    L8_2 = L4_1.instance
    L9_2 = L8_2
    L8_2 = L8_2.server_time
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L8_2(L9_2)
    L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    A0_2._resurrect_cost = L6_2
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2["hero_choose.resurrect"]
    L9_2 = A0_2._resurrect_cost
    L7_2.cost = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L2_2.caption = L6_2
  else
    A0_2._resurrect_cost = nil
  end
  L6_2 = L3_2.width
  if L5_2 then
    L7_2 = L2_2.width
    L7_2 = L7_2 + 10
    if L7_2 then
      goto lbl_47
    end
  end
  L7_2 = 0
  ::lbl_47::
  L6_2 = L6_2 - L7_2
  L8_2 = L1_2
  L7_2 = L1_2.findWidget
  L9_2 = "bg"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L6_2
  L10_2 = L7_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  L9_2 = L3_2
  L8_2 = L3_2.findWidget
  L10_2 = "tag_positive"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L3_2
  L9_2 = L3_2.findWidget
  L11_2 = "tag_negative"
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L3_2
  L10_2 = L3_2.findWidget
  L12_2 = "tag_positive_descr"
  L10_2 = L10_2(L11_2, L12_2)
  L12_2 = L3_2
  L11_2 = L3_2.findWidget
  L13_2 = "tag_negative_descr"
  L11_2 = L11_2(L12_2, L13_2)
  if L5_2 then
    L12_2 = 50
    if L12_2 then
      goto lbl_75
    end
  end
  L12_2 = 90
  ::lbl_75::
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L12_2
  L15_2 = L10_2.height
  L13_2 = L13_2(L14_2, L15_2)
  L10_2.size = L13_2
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = L12_2
  L15_2 = L11_2.height
  L13_2 = L13_2(L14_2, L15_2)
  L11_2.size = L13_2
  L13_2 = L8_2.width
  L14_2 = L9_2.width
  L13_2 = L13_2 + L14_2
  L13_2 = L13_2 + 10
  L14_2 = L10_2.textSize
  L14_2 = L14_2.width
  L13_2 = L13_2 + L14_2
  L14_2 = L11_2.textSize
  L14_2 = L14_2.width
  L13_2 = L13_2 + L14_2
  L14_2 = math
  L14_2 = L14_2.max
  L15_2 = 0
  L16_2 = math
  L16_2 = L16_2.floor
  L17_2 = L6_2 - L13_2
  L17_2 = L17_2 / 3
  L16_2, L17_2, L18_2, L19_2 = L16_2(L17_2)
  L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2)
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = L14_2
  L17_2 = L8_2.top
  L15_2 = L15_2(L16_2, L17_2)
  L8_2.position = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = L8_2.left
  L17_2 = L8_2.width
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 + 5
  L17_2 = L10_2.top
  L15_2 = L15_2(L16_2, L17_2)
  L10_2.position = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = L10_2.left
  L17_2 = L10_2.textSize
  L17_2 = L17_2.width
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 + L14_2
  L17_2 = L9_2.top
  L15_2 = L15_2(L16_2, L17_2)
  L9_2.position = L15_2
  L15_2 = MyGUI
  L15_2 = L15_2.IntPoint
  L16_2 = L9_2.left
  L17_2 = L9_2.width
  L16_2 = L16_2 + L17_2
  L16_2 = L16_2 + 5
  L17_2 = L11_2.top
  L15_2 = L15_2(L16_2, L17_2)
  L11_2.position = L15_2
  L16_2 = L3_2
  L15_2 = L3_2.findWidget
  L17_2 = "positive_arrow"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L3_2
  L16_2 = L3_2.findWidget
  L18_2 = "negative_arrow"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = L8_2.left
  L18_2 = L18_2 + 16
  L19_2 = L15_2.top
  L17_2 = L17_2(L18_2, L19_2)
  L15_2.position = L17_2
  L17_2 = MyGUI
  L17_2 = L17_2.IntPoint
  L18_2 = L9_2.left
  L18_2 = L18_2 + 16
  L19_2 = L16_2.top
  L17_2 = L17_2(L18_2, L19_2)
  L16_2.position = L17_2
end

L11_1.update_info_panel = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.update_window_data
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_info_panel
  L1_2(L2_2)
end

L11_1.update_window_data = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if 1 <= L2_2 then
    A0_2._time = 0
    L2_2 = L4_1.instance
    L3_2 = A0_2._resurrect_cost
    if L3_2 then
      L3_2 = A0_2._resurrect_cost
      L4_2 = L2_2.model
      L4_2 = L4_2.paragon
      L5_2 = L4_2
      L4_2 = L4_2.get_units_reset_cost
      L7_2 = L2_2
      L6_2 = L2_2.server_time
      L6_2, L7_2 = L6_2(L7_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2)
      if L3_2 ~= L4_2 then
        L4_2 = A0_2
        L3_2 = A0_2.update_info_panel
        L3_2(L4_2)
      end
    end
  end
end

L11_1.update = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L4_2 = TRSTR
  L5_2 = "hero.abilities."
  L6_2 = A2_2
  L5_2 = L5_2 .. L6_2
  L4_2 = L4_2[L5_2]
  L5_2 = A0_2._sp_tags
  L5_2 = L5_2[A2_2]
  if L5_2 then
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2[A3_2]
    L8_2 = TRSTR
    L9_2 = "hero.abilities."
    L10_2 = A2_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L6_2.tag_name = L8_2
    L8_2 = TRSTR
    L9_2 = "icon_"
    L10_2 = A2_2
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2[L9_2]
    L6_2.tag_icon = L8_2
    L8_2 = A0_2._sp_tags
    L8_2 = L8_2[A2_2]
    L8_2 = L8_2.val
    L6_2.value = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2 = L5_2
  end
  L6_2 = A0_2
  L5_2 = A0_2.show_notification_popup
  L7_2 = A1_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end

L11_1.show_info_tags_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_pets_level_format"]
  L4_2 = L2_1.paragon_settings
  L4_2 = L4_2.unit_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L11_1.get_pet_loked_text = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L0_1.format
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.min_hero_level_format"]
  L4_2 = L2_1.paragon_settings
  L4_2 = L4_2.unit_min_level
  L2_2.level = L4_2
  L2_2[1] = L3_2
  return L1_2(L2_2)
end

L11_1.get_separator_text = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["paragon.used"]
  return L1_2
end

L11_1.get_pet_defender_text = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = TRSTR
  L1_2 = L1_2["paragon.dead"]
  return L1_2
end

L11_1.get_pet_dead_text = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A2_2.is_defend
  if L3_2 then
    L3_2 = L8_1.set_dead_visible
    L4_2 = A1_2
    L5_2 = true
    L3_2(L4_2, L5_2)
    L4_2 = A1_2
    L3_2 = A1_2.findSkinWidget
    L5_2 = "died"
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L4_2 = A1_2
      L3_2 = A1_2.findWidget
      L5_2 = "died"
      L3_2 = L3_2(L4_2, L5_2)
    end
    L5_2 = A0_2
    L4_2 = A0_2.get_pet_defender_text
    L4_2 = L4_2(L5_2)
    L3_2.caption = L4_2
  else
    L3_2 = L8_1.set_dead_visible
    L4_2 = A1_2
    L5_2 = false
    L3_2(L4_2, L5_2)
  end
end

L11_1.set_pet_not_dead = L13_1
return L11_1
