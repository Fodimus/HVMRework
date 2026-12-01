local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.notification_popup"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.modal_base"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.actions"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.resource_drop_label"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.defs"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "model.constants"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.battle.pvp_battle"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "client.units_controller"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.actions.hero_event.prev_point_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_fill"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.string"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.hero_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.message_box"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L4_1
L17_1 = L17_1(L18_1)
L17_1.name = "titans_pve_battle_start"

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L17_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/actions/hero_event/battle_start_window.layout"
  A0_2.enemy_layout = "ui/titans/pve/battle_start_enemies.layout"
  A0_2.boss_enemy_layout = "ui/titans/pve/battle_start_enemies_big.layout"
  A0_2.opponent = A1_2
  A0_2.scene = A2_2
  A0_2.point_id = A3_2
  A0_2.max_units = 6
  A0_2.unit_size = 40
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = L1_2.hero_event
  L4_2 = L3_2
  L3_2 = L3_2.get_action_info
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.current_season
  if L4_2 then
    L4_2 = L3_2.current_season
    L4_2 = L4_2.presale_reskin
    if L4_2 then
      goto lbl_20
    end
  end
  L4_2 = "common"
  ::lbl_20::
  A0_2._reskin = L4_2
  A0_2.attack_reskin = "he_attack"
  L5_2 = A0_2._reskin
  if L5_2 ~= "common" then
    L5_2 = "he_attack_"
    L6_2 = A0_2._reskin
    L5_2 = L5_2 .. L6_2
    A0_2.attack_reskin = L5_2
  end
  L5_2 = L1_2.model
  L5_2 = L5_2.hero_event_enemy_map
  L7_2 = L5_2
  L6_2 = L5_2.get_point_info
  L8_2 = A0_2.point_id
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  A0_2.point_data = L6_2
  L6_2 = L11_1
  L7_2 = A0_2.root
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.sp_popup = L6_2
  L6_2 = L2_1
  L7_2 = MyGUI
  L7_2 = L7_2.LayoutManager
  L7_2 = L7_2.getInstancePtr
  L7_2 = L7_2()
  L8_2 = L7_2
  L7_2 = L7_2.loadLayout
  L9_2 = "ui/common/baloon_title.layout"
  L10_2 = ""
  L11_2 = A0_2.root
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L7_2[1]
  L6_2 = L6_2(L7_2)
  A0_2.unit_popup = L6_2
  L6_2 = L6_1
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "he_attack_label"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2
  L6_2 = L6_2(L7_2, L8_2)
  A0_2.attack_label = L6_2
  L6_2 = L5_1.configure_he_attack_label
  L7_2 = A0_2.attack_label
  L6_2(L7_2)
  L6_2 = L1_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.hero_event_enemy_map
  L7_2 = L6_2
  L6_2 = L6_2.get_protect
  L6_2 = L6_2(L7_2)
  A0_2.protected = L6_2
  L7_2 = A0_2
  L6_2 = A0_2.fill_protect
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_enemies
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_loot
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.fill_info
  L6_2(L7_2)
  L7_2 = A0_2
  L6_2 = A0_2.resize_wnd
  L6_2(L7_2)
end

L17_1.on_show = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/pve/defender_hero_cell.layout"
  return L1_2
end

L17_1.get_hero_layout = L18_1

function L18_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/pve/defender_pet_cell.layout"
  return L1_2
end

L17_1.get_pet_layout = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.protected
  if L1_2 <= 0 then
    return
  end
  L1_2 = A0_2.point_data
  L1_2 = L1_2.is_available
  if not L1_2 then
    return
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ptotect_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "buff_cell"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findSkinWidget
  L5_2 = "icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/hero_event/recover_buff_4.nxi"
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L5_2 = L2_2
  L4_2 = L2_2.findSkinWidget
  L6_2 = "hero_frame"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.colour = "#91ff1c"
end

L17_1.fill_protect = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "enemies_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "auras"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "enemies_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.opponent
  L4_2 = L4_2.teams
  L5_2 = nil
  L6_2 = A0_2.opponent
  L6_2 = L6_2.boss_config
  if L6_2 then
    L6_2 = A0_2.opponent
    L6_2 = L6_2.boss_config
    L5_2 = L6_2.boss_wave
  end
  L6_2 = 0
  L7_2 = nil
  L8_2 = ipairs
  L9_2 = L4_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = A0_2.enemy_layout
    L14_2 = L0_1.copy
    L15_2 = L12_2
    L14_2 = L14_2(L15_2)
    if L5_2 and L11_2 == L5_2 then
      L13_2 = A0_2.boss_enemy_layout
      L15_2 = ipairs
      L16_2 = L14_2
      L15_2, L16_2, L17_2 = L15_2(L16_2)
      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
        L20_2 = L19_2.is_boss
        if L20_2 then
          L7_2 = L19_2
          L20_2 = table
          L20_2 = L20_2.remove
          L21_2 = L14_2
          L22_2 = L18_2
          L20_2(L21_2, L22_2)
        end
      end
    end
    L15_2 = MyGUI
    L15_2 = L15_2.LayoutManager
    L15_2 = L15_2.getInstancePtr
    L15_2 = L15_2()
    L16_2 = L15_2
    L15_2 = L15_2.loadLayout
    L17_2 = L13_2
    L18_2 = ""
    L19_2 = L3_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = L15_2[1]
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = 0
    L18_2 = L6_2
    L16_2 = L16_2(L17_2, L18_2)
    L15_2.position = L16_2
    L16_2 = L15_2.height
    L16_2 = L6_2 + L16_2
    L6_2 = L16_2 + 2
    L16_2 = L9_1.sort_hero_list
    L17_2 = L14_2
    L16_2(L17_2)
    L16_2 = A0_2.max_units
    L17_2 = #L14_2
    L16_2 = L16_2 - L17_2
    L17_2 = A0_2.unit_size
    L16_2 = L16_2 * L17_2
    if L7_2 then
      L17_2 = A0_2.unit_size
      if L17_2 then
        goto lbl_85
      end
    end
    L17_2 = 0
    ::lbl_85::
    L16_2 = L16_2 - L17_2
    L18_2 = L15_2
    L17_2 = L15_2.findWidget
    L19_2 = "enemies_list"
    L17_2 = L17_2(L18_2, L19_2)
    if 0 < L16_2 then
      L19_2 = L15_2
      L18_2 = L15_2.findWidget
      L20_2 = "panel_line"
      L18_2 = L18_2(L19_2, L20_2)
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = L18_2.left
      L20_2 = L20_2 + L16_2
      L21_2 = L18_2.top
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.position = L19_2
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = L17_2.left
      L20_2 = L20_2 + L16_2
      L21_2 = L17_2.top
      L19_2 = L19_2(L20_2, L21_2)
      L17_2.position = L19_2
      L19_2 = MyGUI
      L19_2 = L19_2.IntSize
      L20_2 = L18_2.width
      L20_2 = L20_2 - L16_2
      L21_2 = L18_2.height
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.size = L19_2
      L19_2 = MyGUI
      L19_2 = L19_2.IntSize
      L20_2 = L17_2.width
      L20_2 = L20_2 - L16_2
      L21_2 = L17_2.height
      L19_2 = L19_2(L20_2, L21_2)
      L17_2.size = L19_2
    end
    L18_2 = L10_1.setup_units_panel
    L19_2 = {}
    L19_2.container = L17_2
    L19_2.units = L14_2
    L21_2 = A0_2
    L20_2 = A0_2.get_hero_layout
    L20_2 = L20_2(L21_2)
    L19_2.hero_layout = L20_2
    L21_2 = A0_2
    L20_2 = A0_2.get_pet_layout
    L20_2 = L20_2(L21_2)
    L19_2.pet_layout = L20_2
    
    function L20_2(...)
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_hero
      L2_3 = ...
      L0_3(L1_3, L2_3)
    end
    
    L19_2.setup_item = L20_2
    L20_2 = {}
    L20_2.mirror = true
    L21_2 = A0_2.point_data
    L21_2 = L21_2.is_locked
    L20_2.disabled = L21_2
    L19_2.flags = L20_2
    L19_2.space = 2
    L19_2.multy = 5
    if L7_2 then
      L20_2 = 14
      if L20_2 then
        goto lbl_148
      end
    end
    L20_2 = 0
    ::lbl_148::
    L19_2.pos_y = L20_2
    L18_2(L19_2)
    L19_2 = L15_2
    L18_2 = L15_2.findWidget
    L20_2 = "text"
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = L0_1.format
    L20_2 = {}
    L21_2 = TRSTR
    L21_2 = L21_2["islands.heroes_slot"]
    L20_2.idx = L11_2
    L20_2[1] = L21_2
    L19_2 = L19_2(L20_2)
    L18_2.caption = L19_2
    if L7_2 then
      L18_2 = MyGUI
      L18_2 = L18_2.LayoutManager
      L18_2 = L18_2.getInstancePtr
      L18_2 = L18_2()
      L19_2 = L18_2
      L18_2 = L18_2.loadLayout
      L20_2 = "ui/actions/hero_event/boss_enemy_cell.layout"
      L21_2 = ""
      L22_2 = L17_2
      L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
      L18_2 = L18_2[1]
      L19_2 = MyGUI
      L19_2 = L19_2.IntPoint
      L20_2 = #L14_2
      L21_2 = A0_2.unit_size
      L20_2 = L20_2 * L21_2
      L20_2 = L20_2 + 6
      L21_2 = -10
      L19_2 = L19_2(L20_2, L21_2)
      L18_2.position = L19_2
      L19_2 = L15_1.fill_layout
      L21_2 = L18_2
      L20_2 = L18_2.findWidget
      L22_2 = "hero_cell"
      L20_2 = L20_2(L21_2, L22_2)
      L21_2 = L7_2
      L22_2 = {}
      L22_2.mirror = true
      L19_2(L20_2, L21_2, L22_2)
      L20_2 = L18_2
      L19_2 = L18_2.findWidget
      L21_2 = "hp_progress"
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = L7_2.is_dead
      if L20_2 then
        L20_2 = L15_1.set_dead
        L21_2 = L18_2
        L20_2(L21_2)
      else
        L20_2 = L15_1.set_alive
        L21_2 = L18_2
        L20_2(L21_2)
        L20_2 = L7_2.hp_percent
        L19_2.progressPosition = L20_2
      end
      L21_2 = L18_2
      L20_2 = L18_2.eventMouseButtonPressed
      
      function L22_2(A0_3, A1_3, A2_3, A3_3)
        local L4_3, L5_3, L6_3, L7_3, L8_3
        L4_3 = A0_2
        L5_3 = L4_3
        L4_3 = L4_3.show_unit_popup
        L6_3 = A0_3
        L7_3 = L3_1.get_unit_name
        L8_3 = L7_2.id
        L7_3, L8_3 = L7_3(L8_3)
        L4_3(L5_3, L6_3, L7_3, L8_3)
      end
      
      L20_2(L21_2, L22_2)
    end
  end
  L6_2 = L6_2 - 2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L3_2.width
  L10_2 = L6_2
  L8_2 = L8_2(L9_2, L10_2)
  L3_2.size = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = L1_2.width
  L10_2 = L2_2.height
  L10_2 = L6_2 + L10_2
  L8_2 = L8_2(L9_2, L10_2)
  L1_2.size = L8_2
  L8_2 = L1_1.instance
  L9_2 = L8_2
  L8_2 = L8_2.is_developer
  L8_2 = L8_2(L9_2)
  if L8_2 then
    L8_2 = A0_2.opponent
    L8_2 = L8_2.mod_config
    if L8_2 then
      L9_2 = L1_2
      L8_2 = L1_2.findWidget
      L10_2 = "enemies_dev_text"
      L8_2 = L8_2(L9_2, L10_2)
      L9_2 = A0_2.opponent
      L9_2 = L9_2.mod_config
      L10_2 = " enemy_mod: hp "
      L11_2 = L9_2.hp_mod
      L12_2 = " dmg "
      L13_2 = L9_2.pd_mod
      L10_2 = L10_2 .. L11_2 .. L12_2 .. L13_2
      L11_2 = A0_2.opponent
      L11_2 = L11_2.boss_config
      if L11_2 then
        L11_2 = A0_2.opponent
        L9_2 = L11_2.boss_config
        L11_2 = L10_2
        L12_2 = " / boss_mod: hp "
        L13_2 = L9_2.hp_mod
        L14_2 = " dmg "
        L15_2 = L9_2.pd_mod
        L10_2 = L11_2 .. L12_2 .. L13_2 .. L14_2 .. L15_2
      end
      L11_2 = "#ff4c4c"
      L12_2 = L10_2
      L11_2 = L11_2 .. L12_2
      L8_2.caption = L11_2
    end
  end
end

L17_1.fill_enemies = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "ptotect_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "enemies_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = L1_2.visible
  if L4_2 then
    L4_2 = L1_2.top
    L5_2 = L1_2.height
    L4_2 = L4_2 + L5_2
    L3_2 = L4_2 + 3
  else
    L3_2 = L2_2.top
  end
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L2_2.left
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  L2_2.position = L4_2
  L4_2 = L2_2.height
  L4_2 = L3_2 + L4_2
  L3_2 = L4_2 + 3
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "loot_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2.left
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = L4_2.height
  L5_2 = L3_2 + L5_2
  L3_2 = L5_2 + 4
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "bottom_cont"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2.left
  L8_2 = L3_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = L5_2.height
  L6_2 = L3_2 + L6_2
  L3_2 = L6_2 + 10
  L6_2 = A0_2.point_data
  L6_2 = L6_2.is_locked
  if L6_2 then
    L5_2.visible = false
    L6_2 = L5_2.height
    L3_2 = L3_2 - L6_2
  end
  L6_2 = A0_2.root
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A0_2.root
  L8_2 = L8_2.width
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.size = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.center_root
  L6_2(L7_2)
end

L17_1.resize_wnd = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L10_1.fill_layout_w_track
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_unit_popup
    L4_3 = A0_3
    L5_3 = L3_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "mp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2.visible = false
  end
  L5_2 = L7_1.units
  L5_2 = L5_2.by_id
  L6_2 = A2_2.id
  L5_2 = L5_2[L6_2]
  L6_2 = L5_2.unit_type
  L7_2 = L8_1.unit_type
  L7_2 = L7_2.pet
  if L6_2 == L7_2 then
    L7_2 = A1_2
    L6_2 = A1_2.findWidget
    L8_2 = "hp_progress"
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2.visible = false
    end
  end
end

L17_1.setup_hero = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.unit_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_unit_popup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = TRSTR
  L2_2 = "building.he_point_"
  L3_2 = A0_2.point_data
  L3_2 = L3_2.dump
  L3_2 = L3_2.type
  L4_2 = ".name"
  L2_2 = L2_2 .. L3_2 .. L4_2
  L1_2 = L1_2[L2_2]
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_caption"
  L2_2 = L2_2(L3_2, L4_2)
  L2_2.caption = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.update_button
  L2_2(L3_2)
end

L17_1.fill_info = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L1_2 = L1_1.instance
  L3_2 = L1_2
  L2_2 = L1_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "do_battle"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "do_battle_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L3_2
  L5_2 = L3_2.findWidget
  L7_2 = "attack_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.point_data
  L6_2 = L6_2.price
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_he_attack
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = "he_attack_big"
  L9_2 = A0_2._reskin
  if L9_2 ~= "common" then
    L9_2 = L8_2
    L10_2 = "_"
    L11_2 = A0_2._reskin
    L8_2 = L9_2 .. L10_2 .. L11_2
  end
  L9_2 = images
  L9_2 = L9_2.icons
  L9_2 = L9_2.currency
  L9_2 = L9_2[L8_2]
  L5_2.image = L9_2
  if L6_2 > L7_2 then
    L9_2 = L3_1.colors
    L9_2 = L9_2.insufficient
    if L9_2 then
      goto lbl_41
    end
  end
  L9_2 = ""
  ::lbl_41::
  L10_2 = L9_2
  L11_2 = L6_2
  L10_2 = L10_2 .. L11_2
  L4_2.caption = L10_2
  L10_2 = A0_2.point_data
  L10_2 = L10_2.is_available
  L10_2 = L10_2 and L6_2 <= L7_2
  L11_2 = L1_2.hero_event
  L12_2 = L11_2
  L11_2 = L11_2.get_user_used_squad
  L11_2 = L11_2(L12_2)
  L12_2 = L11_2[1]
  if not L12_2 then
    L10_2 = false
  end
  L12_2 = nil
  L13_2 = ipairs
  L14_2 = L11_2
  L13_2, L14_2, L15_2 = L13_2(L14_2)
  for L16_2, L17_2 in L13_2, L14_2, L15_2 do
    L18_2 = L17_2.is_dead
    if not L18_2 then
      L12_2 = true
      break
    end
  end
  if not L12_2 then
    L10_2 = false
  end
  L3_2.stateSelected = L10_2
  L13_2 = L13_1.center_widgets_in_container_h
  L14_2 = L3_2
  L15_2 = {}
  L16_2 = L4_2
  L17_2 = L5_2
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L16_2 = 2
  L13_2(L14_2, L15_2, L16_2)
  if L10_2 then
    L13_2 = "#ffffff"
    if L13_2 then
      goto lbl_90
    end
  end
  L13_2 = "#969696"
  ::lbl_90::
  L5_2.colour = L13_2
  L4_2.enabled = L10_2
end

L17_1.update_button = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "loot_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "loot_container"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 0
  L4_2 = {}
  L4_2.string_type = "exp"
  L5_2 = L8_1.reward_type
  L5_2 = L5_2.exp
  L4_2.type = L5_2
  L5_2 = A0_2.point_data
  L5_2 = L5_2.exp
  L4_2.amount = L5_2
  L5_2 = MyGUI
  L5_2 = L5_2.LayoutManager
  L5_2 = L5_2.getInstancePtr
  L5_2 = L5_2()
  L6_2 = L5_2
  L5_2 = L5_2.loadLayout
  L7_2 = "ui/treasure/reward_empty.layout"
  L8_2 = ""
  L9_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L5_2 = L5_2[1]
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L3_2
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = L5_2.width
  L3_2 = L3_2 + L6_2
  L6_2 = L12_1.fill_event_reward
  L7_2 = L5_2
  L8_2 = L4_2
  L9_2 = {}
  L9_2.is_small = true
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = L13_1.setup_button_click
  L7_2 = L5_2
  
  function L8_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_unit_popup
    L3_3 = A0_3
    L4_3 = TRSTR
    L4_3 = L4_3["hero_info.exp_description"]
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.point_data
  L6_2 = L6_2.is_mod
  if L6_2 then
    L6_2 = L3_1.colors
    L6_2 = L6_2.attrib_base
    if L6_2 then
      goto lbl_54
    end
  end
  L6_2 = ""
  ::lbl_54::
  L7_2 = {}
  L7_2.string_type = "he_coins"
  L8_2 = L8_1.reward_type
  L8_2 = L8_2.he_coins
  L7_2.type = L8_2
  L8_2 = A0_2.point_data
  L8_2 = L8_2.coins
  L7_2.amount = L8_2
  L7_2.color = L6_2
  L8_2 = MyGUI
  L8_2 = L8_2.LayoutManager
  L8_2 = L8_2.getInstancePtr
  L8_2 = L8_2()
  L9_2 = L8_2
  L8_2 = L8_2.loadLayout
  L10_2 = "ui/treasure/reward_empty.layout"
  L11_2 = ""
  L12_2 = L2_2
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L8_2[1]
  L9_2 = MyGUI
  L9_2 = L9_2.IntPoint
  L10_2 = L3_2
  L11_2 = 0
  L9_2 = L9_2(L10_2, L11_2)
  L8_2.position = L9_2
  L9_2 = L8_2.width
  L3_2 = L3_2 + L9_2
  L9_2 = L12_1.fill_event_reward
  L10_2 = L8_2
  L11_2 = L7_2
  L12_2 = {}
  L12_2.is_small = true
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = L13_1.setup_button_click
  L10_2 = L8_2
  
  function L11_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.show_unit_popup
    L3_3 = A0_3
    L4_3 = TRSTR
    L4_3 = L4_3.he_coins
    L1_3(L2_3, L3_3, L4_3)
  end
  
  L9_2(L10_2, L11_2)
  L9_2 = A0_2.point_data
  L9_2 = L9_2.top_points
  if 0 < L9_2 then
    L10_2 = {}
    L10_2.string_type = "fix_item_icon"
    L10_2.amount = L9_2
    L10_2.icon = "gamedata/art/coins_heaps/he_scores.jpg"
    L11_2 = MyGUI
    L11_2 = L11_2.LayoutManager
    L11_2 = L11_2.getInstancePtr
    L11_2 = L11_2()
    L12_2 = L11_2
    L11_2 = L11_2.loadLayout
    L13_2 = "ui/treasure/reward_empty.layout"
    L14_2 = ""
    L15_2 = L2_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = L11_2[1]
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = L3_2
    L14_2 = 0
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L12_2 = L11_2.width
    L3_2 = L3_2 + L12_2
    L12_2 = L12_1.fill_event_reward
    L13_2 = L11_2
    L14_2 = L10_2
    L15_2 = {}
    L15_2.is_small = true
    L12_2(L13_2, L14_2, L15_2)
    L13_2 = L11_2
    L12_2 = L11_2.findWidget
    L14_2 = "x_value"
    L12_2 = L12_2(L13_2, L14_2)
    L12_2.visible = true
    L13_2 = "x"
    L14_2 = L14_1.int_to_string
    L15_2 = L9_2
    L14_2 = L14_2(L15_2)
    L13_2 = L13_2 .. L14_2
    L12_2.caption = L13_2
    L13_2 = L13_1.setup_button_click
    L14_2 = L11_2
    
    function L15_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_unit_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.he_scores
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L13_2(L14_2, L15_2)
  end
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = L3_2
  L12_2 = L2_2.height
  L10_2 = L10_2(L11_2, L12_2)
  L2_2.size = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L1_2.width
  L11_2 = L11_2 - L3_2
  L11_2 = L11_2 - 6
  L12_2 = L2_2.top
  L10_2 = L10_2(L11_2, L12_2)
  L2_2.position = L10_2
end

L17_1.fill_loot = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L2_2 = A0_2.point_data
  L2_2 = L2_2.is_available
  if not L2_2 then
    L2_2 = A0_2.point_data
    L2_2 = L2_2.is_completed
    if L2_2 then
      L2_2 = A0_2.sp_popup
      L3_2 = L2_2
      L2_2 = L2_2.show
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["he_pass.point_is_completed"]
      L2_2(L3_2, L4_2, L5_2)
    else
      L2_2 = A0_2.sp_popup
      L3_2 = L2_2
      L2_2 = L2_2.show
      L4_2 = A1_2
      L5_2 = TRSTR
      L5_2 = L5_2["titans_pve.lock_defend"]
      L2_2(L3_2, L4_2, L5_2)
    end
    return
  end
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.action_is_active
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.show_unit_popup
    L6_2 = A1_2
    L7_2 = TRSTR
    L7_2 = L7_2["titans_pve.lock_event_finished"]
    L4_2(L5_2, L6_2, L7_2)
    return
  end
  L4_2 = L2_2.hero_event
  L5_2 = L4_2
  L4_2 = L4_2.get_user_squad
  L4_2, L5_2 = L4_2(L5_2)
  L6_2 = L5_2[1]
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_unit_popup
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["hero_event.need_team"]
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L6_2 = L2_2.hero_event
  L7_2 = L6_2
  L6_2 = L6_2.get_user_used_squad
  L6_2 = L6_2(L7_2)
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L6_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = L12_2.unit_type
    L14_2 = L8_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 ~= L14_2 then
      L13_2 = L12_2.is_dead
      if not L13_2 then
        L7_2 = L7_2 + 1
      end
    end
  end
  if L7_2 < 1 then
    L9_2 = A0_2
    L8_2 = A0_2.show_unit_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["hero_event.team_is_dead"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  L8_2 = A0_2.point_data
  L8_2 = L8_2.price
  L9_2 = L2_2.model
  L9_2 = L9_2.user
  L10_2 = L9_2
  L9_2 = L9_2.get_he_attack
  L11_2 = L3_2
  L9_2 = L9_2(L10_2, L11_2)
  if L8_2 > L9_2 then
    L10_2 = L5_1.add_he_attack
    L10_2()
    return
  end
  if L7_2 < 5 then
    L10_2 = L2_2.hero_event
    L11_2 = L10_2
    L10_2 = L10_2.get_user_squad
    L10_2, L11_2 = L10_2(L11_2)
    L12_2 = L2_2.model
    L12_2 = L12_2.hero_event_mercenary
    L13_2 = L12_2
    L12_2 = L12_2.dump_all
    L12_2 = L12_2(L13_2)
    L13_2 = {}
    L14_2 = ipairs
    L15_2 = L11_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.is_used
      if not L19_2 then
        L19_2 = L18_2.is_dead
        if not L19_2 then
          L19_2 = L18_2.unit_type
          L20_2 = L8_1.unit_type
          L20_2 = L20_2.hero
          if L19_2 == L20_2 then
            L19_2 = table
            L19_2 = L19_2.insert
            L20_2 = L13_2
            L21_2 = L18_2
            L19_2(L20_2, L21_2)
          end
        end
      end
    end
    L14_2 = ipairs
    L15_2 = L12_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.is_used
      if not L19_2 then
        L19_2 = L18_2.is_dead
        if not L19_2 then
          L19_2 = table
          L19_2 = L19_2.insert
          L20_2 = L13_2
          L21_2 = L18_2
          L19_2(L20_2, L21_2)
        end
      end
    end
    L14_2 = L13_2[1]
    if L14_2 then
      L14_2 = L16_1.show
      L15_2 = {}
      L16_2 = TRSTR
      L16_2 = L16_2["hero_event.have_unit_for_battle"]
      L15_2.text = L16_2
      L16_2 = {}
      L17_2 = TRSTR
      L17_2 = L17_2["hero_event.add_unit_for_battle"]
      L16_2.text = L17_2
      
      function L17_2()
        local L0_3, L1_3
        A0_2._hire_setup = true
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.close
        L0_3(L1_3)
      end
      
      L16_2.on = L17_2
      L15_2.ok = L16_2
      L16_2 = {}
      L16_2.red = true
      L17_2 = TRSTR
      L17_2 = L17_2.TO_BATTLE
      L16_2.text = L17_2
      
      function L17_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.go_to_battle
        L0_3(L1_3)
      end
      
      L16_2.on = L17_2
      L15_2.cancel = L16_2
      L14_2(L15_2)
      return
    end
  end
  L11_2 = A0_2
  L10_2 = A0_2.go_to_battle
  L10_2(L11_2)
end

L17_1.on_do_battle_MouseButtonClick = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L17_1.go_to_battle = L18_1

function L18_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.attack_label
  L2_2 = L1_2
  L1_2 = L1_2.discard
  L1_2(L2_2)
  L1_2 = A0_2.unit_popup
  if L1_2 then
    L1_2 = A0_2.unit_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.sp_popup
  L2_2 = L1_2
  L1_2 = L1_2.close
  L1_2(L2_2)
  L1_2 = A0_2.scene
  L1_2 = L1_2.map
  L2_2 = L1_2
  L1_2 = L1_2.reset_selected
  L1_2(L2_2)
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L17_1.on_close = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L17_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_button
  L2_2(L3_2)
end

L17_1.process_events = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.hero_event_enemy_map
  L3_2 = L2_2
  L2_2 = L2_2.get_protect
  L2_2 = L2_2(L3_2)
  A0_2.protected = L2_2
  L2_2 = A0_2.protected
  if 0 < L2_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["hero_event.recover_buff_4.descr"]
    L3_2 = "\n"
    L4_2 = TRSTR
    L4_2 = L4_2["hero_event.recover_buff_4.full_descr"]
    L2_2 = L2_2 .. L3_2 .. L4_2
    L4_2 = A0_2
    L3_2 = A0_2.show_unit_popup
    L5_2 = A1_2
    L6_2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
end

L17_1.on_buff_cell_MouseButtonClick = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_unit_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2.he_attack
  L2_2(L3_2, L4_2, L5_2)
end

L17_1.on_he_attack_label_MouseButtonClick = L18_1
return L17_1
