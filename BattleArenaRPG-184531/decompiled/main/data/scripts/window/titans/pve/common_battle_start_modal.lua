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
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.modal_base"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.actions"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.resource_drop_label"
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
L12_1 = "window.titans.pve.prev_point_popup"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.rewards_fill"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "ui.utils"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "ui.rewards_info_popup"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "ui.titan_cell"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.string"
L16_1 = L16_1(L17_1)
L17_1 = L0_1.class
L18_1 = L5_1
L17_1 = L17_1(L18_1)
L17_1.name = "titans_pve_battle_start"

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L17_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/titans/pve/battle_start_window.layout"
  A0_2.enemy_layout = "ui/titans/pve/battle_start_enemies.layout"
  A0_2.opponent = A1_2
  L4_2 = A0_2.opponent
  L4_2 = L4_2.complexity
  A0_2.complexity = L4_2
  A0_2.scene = A2_2
  A0_2.point_id = A3_2
  A0_2.max_units = 6
  A0_2.unit_size = 40
end

L17_1._init = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L17_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.scene
  L1_2 = L1_2.map
  L2_2 = L1_2
  L1_2 = L1_2.set_selected
  L3_2 = A0_2.point_id
  L1_2(L2_2, L3_2)
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.titans_pve_map
  L2_2 = L1_2
  L1_2 = L1_2.get
  L3_2 = A0_2.opponent
  L3_2 = L3_2.id
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.point = L1_2
  L1_2 = A0_2.point
  L2_2 = L1_2
  L1_2 = L1_2.get_info
  L3_2 = A0_2.complexity
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.point_data = L1_2
  L1_2 = L11_1
  L2_2 = A0_2.root
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.sp_popup = L1_2
  L1_2 = L2_1
  L2_2 = MyGUI
  L2_2 = L2_2.LayoutManager
  L2_2 = L2_2.getInstancePtr
  L2_2 = L2_2()
  L3_2 = L2_2
  L2_2 = L2_2.loadLayout
  L4_2 = "ui/common/baloon_title.layout"
  L5_2 = ""
  L6_2 = A0_2.root
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = L2_2[1]
  L1_2 = L1_2(L2_2)
  A0_2.unit_popup = L1_2
  L1_2 = A0_2.point
  L2_2 = L1_2
  L1_2 = L1_2.get_attack_type
  L1_2 = L1_2(L2_2)
  if L1_2 == "titan_trophy" then
    L2_2 = L7_1
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "titan_trophy_label"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.attack_label = L2_2
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "titan_attack_label"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  else
    L2_2 = L7_1
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "titan_attack_label"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    A0_2.attack_label = L2_2
    L2_2 = L6_1.configure_titans_attack_label
    L3_2 = A0_2.attack_label
    L2_2(L3_2)
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "titan_trophy_label"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_enemies
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_loot
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_auras
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.fill_info
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.resize_wnd
  L2_2(L3_2)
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L5_2 = 0
  L6_2 = ipairs
  L7_2 = L4_2
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = MyGUI
    L11_2 = L11_2.LayoutManager
    L11_2 = L11_2.getInstancePtr
    L11_2 = L11_2()
    L12_2 = L11_2
    L11_2 = L11_2.loadLayout
    L13_2 = A0_2.enemy_layout
    L14_2 = ""
    L15_2 = L3_2
    L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
    L11_2 = L11_2[1]
    L12_2 = MyGUI
    L12_2 = L12_2.IntPoint
    L13_2 = 0
    L14_2 = L5_2
    L12_2 = L12_2(L13_2, L14_2)
    L11_2.position = L12_2
    L12_2 = L11_2.height
    L12_2 = L5_2 + L12_2
    L5_2 = L12_2 + 2
    L12_2 = L9_1.sort_hero_list
    L13_2 = L10_2
    L12_2(L13_2)
    L12_2 = A0_2.max_units
    L13_2 = #L10_2
    L12_2 = L12_2 - L13_2
    L13_2 = A0_2.unit_size
    L12_2 = L12_2 * L13_2
    if 0 < L12_2 then
      L14_2 = L11_2
      L13_2 = L11_2.findWidget
      L15_2 = "panel_line"
      L13_2 = L13_2(L14_2, L15_2)
      L15_2 = L11_2
      L14_2 = L11_2.findWidget
      L16_2 = "enemies_list"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = MyGUI
      L15_2 = L15_2.IntPoint
      L16_2 = L13_2.left
      L16_2 = L16_2 + L12_2
      L17_2 = L13_2.top
      L15_2 = L15_2(L16_2, L17_2)
      L13_2.position = L15_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntPoint
      L16_2 = L14_2.left
      L16_2 = L16_2 + L12_2
      L17_2 = L14_2.top
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.position = L15_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = L13_2.width
      L16_2 = L16_2 - L12_2
      L17_2 = L13_2.height
      L15_2 = L15_2(L16_2, L17_2)
      L13_2.size = L15_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = L14_2.width
      L16_2 = L16_2 - L12_2
      L17_2 = L14_2.height
      L15_2 = L15_2(L16_2, L17_2)
      L14_2.size = L15_2
    end
    L13_2 = L10_1.setup_units_panel
    L14_2 = {}
    L16_2 = L11_2
    L15_2 = L11_2.findWidget
    L17_2 = "enemies_list"
    L15_2 = L15_2(L16_2, L17_2)
    L14_2.container = L15_2
    L14_2.units = L10_2
    L16_2 = A0_2
    L15_2 = A0_2.get_hero_layout
    L15_2 = L15_2(L16_2)
    L14_2.hero_layout = L15_2
    L16_2 = A0_2
    L15_2 = A0_2.get_pet_layout
    L15_2 = L15_2(L16_2)
    L14_2.pet_layout = L15_2
    L16_2 = A0_2
    L15_2 = A0_2.get_hero_layout
    L15_2 = L15_2(L16_2)
    L14_2.titan_layout = L15_2
    
    function L15_2(...)
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_hero
      L2_3 = ...
      L0_3(L1_3, L2_3)
    end
    
    L14_2.setup_item = L15_2
    L15_2 = {}
    L15_2.mirror = true
    L14_2.flags = L15_2
    L14_2.space = 2
    L14_2.multy = 5
    L13_2(L14_2)
    L14_2 = L11_2
    L13_2 = L11_2.findWidget
    L15_2 = "text"
    L13_2 = L13_2(L14_2, L15_2)
    L14_2 = L0_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2["islands.heroes_slot"]
    L15_2.idx = L9_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L13_2.caption = L14_2
  end
  L5_2 = L5_2 - 2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L3_2.width
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  L3_2.size = L6_2
  L6_2 = MyGUI
  L6_2 = L6_2.IntSize
  L7_2 = L1_2.width
  L8_2 = L2_2.height
  L8_2 = L5_2 + L8_2
  L6_2 = L6_2(L7_2, L8_2)
  L1_2.size = L6_2
end

L17_1.fill_enemies = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "result_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2.top
  L3_2 = L1_2.height
  L2_2 = L2_2 + L3_2
  L3_2 = L1_2.height
  if 0 < L3_2 then
    L2_2 = L2_2 + 3
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "enemies_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MyGUI
  L4_2 = L4_2.IntPoint
  L5_2 = L3_2.left
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.position = L4_2
  L4_2 = L3_2.height
  L4_2 = L2_2 + L4_2
  L2_2 = L4_2 + 3
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "loot_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MyGUI
  L5_2 = L5_2.IntPoint
  L6_2 = L4_2.left
  L7_2 = L2_2
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.position = L5_2
  L5_2 = L4_2.height
  L5_2 = L2_2 + L5_2
  L2_2 = L5_2 + 4
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "bottom_cont"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = MyGUI
  L6_2 = L6_2.IntPoint
  L7_2 = L5_2.left
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.position = L6_2
  L6_2 = L5_2.height
  L6_2 = L2_2 + L6_2
  L2_2 = L6_2 + 10
  L6_2 = A0_2.no_replay
  if L6_2 then
    L5_2.visible = false
    L6_2 = L5_2.height
    L2_2 = L2_2 - L6_2
  end
  L6_2 = A0_2.root
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = A0_2.root
  L8_2 = L8_2.width
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.size = L7_2
  L7_2 = A0_2
  L6_2 = A0_2.center_root
  L6_2(L7_2)
end

L17_1.resize_wnd = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
    L5_3 = L4_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L3_1.units
  L4_2 = L4_2.by_id
  L5_2 = A2_2.id
  L4_2 = L4_2[L5_2]
  L5_2 = L4_2.unit_type
  L6_2 = L8_1.unit_type
  L6_2 = L6_2.hero
  L5_2 = L5_2 == L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "hp_progress"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "mp_progress"
  L7_2 = L7_2(L8_2, L9_2)
  if L6_2 then
    L8_2 = L5_2 or L8_2
    if L5_2 then
      L8_2 = A0_2.point
      L9_2 = L8_2
      L8_2 = L8_2.need_save_units_state
      L8_2 = L8_2(L9_2)
    end
    L6_2.visible = L8_2
  end
  if L7_2 then
    L7_2.visible = false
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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "auras"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 30
  L3_2 = L1_2.width
  L3_2 = L3_2 - L2_2
  L4_2 = A0_2.opponent
  L4_2 = L4_2.hp_mod
  if 100 < L4_2 then
    L5_2 = L1_2
    L4_2 = L1_2.createWidget
    L6_2 = "MaskImageWidget"
    L7_2 = "ng_common_skill_icon_small"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = L3_2
    L10_2 = 5
    L11_2 = 25
    L12_2 = 22
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L9_2 = L9_2()
    L10_2 = "skill"
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = L4_1.get_skill_icon
    L6_2 = "opponent_hp_icon"
    L5_2 = L5_2(L6_2)
    L4_2.image = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.findSkinWidget
    L7_2 = "frame"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.colour = "#00ff00"
    L6_2 = L4_2
    L5_2 = L4_2.eventMouseButtonPressed
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_aura_popup
      L2_3 = L4_2
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["hp_mod.header"]
      L3_3.name = L4_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["hp_mod.text"]
      L7_3 = A0_2.opponent
      L7_3 = L7_3.hp_mod
      L7_3 = L7_3 - 100
      L5_3.percent = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
    L3_2 = L3_2 - L2_2
  end
  L4_2 = A0_2.opponent
  L4_2 = L4_2.dmg_mod
  if 100 < L4_2 then
    L5_2 = L1_2
    L4_2 = L1_2.createWidget
    L6_2 = "MaskImageWidget"
    L7_2 = "ng_common_skill_icon_small"
    L8_2 = MyGUI
    L8_2 = L8_2.IntCoord
    L9_2 = L3_2
    L10_2 = 5
    L11_2 = 25
    L12_2 = 22
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2)
    L9_2 = MyGUI
    L9_2 = L9_2.Align
    L9_2 = L9_2()
    L10_2 = "skill"
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    L5_2 = L4_1.get_skill_icon
    L6_2 = "opponent_pd_icon"
    L5_2 = L5_2(L6_2)
    L4_2.image = L5_2
    L6_2 = L4_2
    L5_2 = L4_2.findSkinWidget
    L7_2 = "frame"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.colour = "#00ff00"
    L6_2 = L4_2
    L5_2 = L4_2.eventMouseButtonPressed
    
    function L7_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_aura_popup
      L2_3 = L4_2
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["pd_mod.header"]
      L3_3.name = L4_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["pd_mod.text"]
      L7_3 = A0_2.opponent
      L7_3 = L7_3.dmg_mod
      L7_3 = L7_3 - 100
      L5_3.percent = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L5_2(L6_2, L7_2)
  end
end

L17_1.fill_auras = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.aura_popup
  if not L3_2 then
    L3_2 = L2_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/notification_popup2.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L5_2 = {}
    L5_2.resizable = true
    L3_2 = L3_2(L4_2, L5_2)
    A0_2.aura_popup = L3_2
  end
  L3_2 = A0_2.aura_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L17_1.show_aura_popup = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = L8_1.titans_map_point_type
  L1_2 = L1_2._tostring
  L2_2 = A0_2.point
  L2_2 = L2_2.def
  L2_2 = L2_2.type
  L1_2 = L1_2[L2_2]
  L2_2 = TRSTR
  L3_2 = "titans_pve."
  L4_2 = L1_2
  L5_2 = ".name"
  L3_2 = L3_2 .. L4_2 .. L5_2
  L2_2 = L2_2[L3_2]
  L3_2 = A0_2.opponent
  L3_2 = L3_2.user
  L3_2 = L3_2.type_name
  L4_2 = " - "
  L5_2 = L2_2
  L3_2 = L3_2 .. L4_2 .. L5_2
  L4_2 = A0_2.point
  L4_2 = L4_2.def
  L4_2 = L4_2.lock_all
  if L4_2 then
    L4_2 = TRSTR
    L4_2 = L4_2.icon_scull
    L5_2 = L4_1.colors
    L5_2 = L5_2.attrib_add
    L6_2 = " "
    L7_2 = L3_2
    L3_2 = L4_2 .. L5_2 .. L6_2 .. L7_2
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "wnd_caption"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.caption = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "lock_info"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.point
  L5_2 = L5_2.def
  L5_2 = L5_2.lock_all
  L4_2.visible = L5_2
  L5_2 = A0_2
  L4_2 = A0_2.update_button
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.fill_buffs
  L4_2(L5_2)
end

L17_1.fill_info = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "result_panel"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.titans_pve
  L3_2 = A0_2.point
  L3_2 = L3_2.def
  L3_2 = L3_2.group
  L5_2 = L2_2
  L4_2 = L2_2.get_season_buff
  L6_2 = L3_2
  L7_2 = A0_2.complexity
  L4_2, L5_2 = L4_2(L5_2, L6_2, L7_2)
  L7_2 = L2_2
  L6_2 = L2_2.get_season_debuff
  L8_2 = L3_2
  L9_2 = A0_2.complexity
  L6_2, L7_2 = L6_2(L7_2, L8_2, L9_2)
  if L4_2 or L6_2 then
    L8_2 = 30
    if L6_2 then
      L10_2 = A0_2
      L9_2 = A0_2.team_aura
      L12_2 = L1_2
      L11_2 = L1_2.findWidget
      L13_2 = "team_auras"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L8_2
      L13_2 = L6_2
      L14_2 = L7_2
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
      L8_2 = L8_2 + 30
    end
    if L4_2 then
      L10_2 = A0_2
      L9_2 = A0_2.team_aura
      L12_2 = L1_2
      L11_2 = L1_2.findWidget
      L13_2 = "team_auras"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = L8_2
      L13_2 = L4_2
      L14_2 = L5_2
      L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
    end
  else
    L9_2 = L1_2
    L8_2 = L1_2.findWidget
    L10_2 = "team_auras"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L9_2 = L1_2
    L8_2 = L1_2.findWidget
    L10_2 = "team_auras_lb"
    L8_2 = L8_2(L9_2, L10_2)
    L8_2.visible = false
    L8_2 = MyGUI
    L8_2 = L8_2.IntSize
    L9_2 = L1_2.width
    L10_2 = 0
    L8_2 = L8_2(L9_2, L10_2)
    L1_2.size = L8_2
  end
end

L17_1.fill_buffs = L18_1

function L18_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L5_2 = A1_2.width
  L5_2 = L5_2 - A2_2
  L7_2 = A1_2
  L6_2 = A1_2.createWidget
  L8_2 = "MaskImageWidget"
  L9_2 = "ng_common_skill_icon_small"
  L10_2 = MyGUI
  L10_2 = L10_2.IntCoord
  L11_2 = L5_2
  L12_2 = 0
  L13_2 = 25
  L14_2 = 22
  L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
  L11_2 = MyGUI
  L11_2 = L11_2.Align
  L11_2 = L11_2()
  L12_2 = ""
  L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  L7_2 = L4_1.get_skill_icon
  L8_2 = A3_2.icon
  L7_2 = L7_2(L8_2)
  L6_2.image = L7_2
  L8_2 = L6_2
  L7_2 = L6_2.findSkinWidget
  L9_2 = "frame"
  L7_2 = L7_2(L8_2, L9_2)
  if 0 < A4_2 then
    L8_2 = "#00ff00"
    if L8_2 then
      goto lbl_31
    end
  end
  L8_2 = "#ff0000"
  ::lbl_31::
  L7_2.colour = L8_2
  L7_2 = L17_1.fill_buff_descr
  L8_2 = A3_2
  L9_2 = A4_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L6_2
  L8_2 = L6_2.eventMouseButtonPressed
  
  function L10_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.show_unit_popup
    L2_3 = L6_2
    L3_3 = L7_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L8_2(L9_2, L10_2)
end

L17_1.team_aura = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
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
  L7_2 = A0_2.point_data
  L7_2 = L7_2.attack_type
  if L7_2 == "titan_trophy" then
    L7_2 = L1_2.model
    L7_2 = L7_2.titans_pve
    L8_2 = L7_2
    L7_2 = L7_2.get_trophy
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_31
    end
  end
  L7_2 = L1_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_titan_attack
  L9_2 = L2_2
  L7_2 = L7_2(L8_2, L9_2)
  ::lbl_31::
  L8_2 = A0_2.point_data
  L8_2 = L8_2.attack_type
  if L8_2 == "titan_trophy" then
    L8_2 = images
    L8_2 = L8_2.icons
    L8_2 = L8_2.currency
    L8_2 = L8_2.titan_trophy_big
    if L8_2 then
      goto lbl_45
    end
  end
  L8_2 = images
  L8_2 = L8_2.icons
  L8_2 = L8_2.currency
  L8_2 = L8_2.titan_attack_big
  ::lbl_45::
  L5_2.image = L8_2
  if L6_2 > L7_2 then
    L8_2 = L4_1.colors
    L8_2 = L8_2.insufficient
    if L8_2 then
      goto lbl_53
    end
  end
  L8_2 = ""
  ::lbl_53::
  L9_2 = L8_2
  L10_2 = A0_2.point_data
  L10_2 = L10_2.price
  L9_2 = L9_2 .. L10_2
  L4_2.caption = L9_2
  L9_2 = A0_2.point
  L10_2 = L9_2
  L9_2 = L9_2.can_be_attacket
  L11_2 = A0_2.complexity
  L9_2 = L9_2(L10_2, L11_2)
  L9_2 = L9_2 and L6_2 <= L7_2
  L3_2.stateSelected = L9_2
  L10_2 = L13_1.center_widgets_in_container_h
  L11_2 = L3_2
  L12_2 = {}
  L13_2 = L4_2
  L14_2 = L5_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L13_2 = 2
  L10_2(L11_2, L12_2, L13_2)
  if L9_2 then
    L10_2 = "#ffffff"
    if L10_2 then
      goto lbl_83
    end
  end
  L10_2 = "#969696"
  ::lbl_83::
  L5_2.colour = L10_2
  L4_2.enabled = L9_2
end

L17_1.update_button = L18_1

function L18_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = L1_1.instance
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "loot_panel"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "loot_container"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2.point
  L5_2 = L4_2
  L4_2 = L4_2.is_completed
  L6_2 = A0_2.complexity
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.point
    L4_2 = L4_2.def
    L4_2 = L4_2.generate_info
    L4_2 = L4_2.replay
    if not L4_2 then
      A0_2.no_replay = true
      L3_2.visible = false
      L5_2 = L2_2
      L4_2 = L2_2.findWidget
      L6_2 = "loot_caption"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = false
      L5_2 = L2_2
      L4_2 = L2_2.findWidget
      L6_2 = "no_replay"
      L4_2 = L4_2(L5_2, L6_2)
      L4_2.visible = true
      return
    end
  end
  L4_2 = A0_2.point
  L5_2 = L4_2
  L4_2 = L4_2.get_rewards_def
  L6_2 = A0_2.complexity
  L8_2 = L1_2
  L7_2 = L1_2.server_time
  L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L7_2(L8_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L5_2 = 0
  L6_2 = L4_2.rewards_list
  if not L6_2 then
    L6_2 = L4_2.replay_rewards_list
    if not L6_2 then
      goto lbl_138
    end
  end
  L6_2 = L4_2.rewards_list
  if L6_2 then
    L6_2 = L4_2.rewards_list
    L6_2 = L6_2.rewards
    if L6_2 then
      goto lbl_53
    end
  end
  L6_2 = L4_2.replay_rewards_list
  ::lbl_53::
  if L6_2 then
    L7_2 = L6_2[1]
    if L7_2 then
      L7_2 = L6_2.by_n_sorted
      if not L7_2 then
        L7_2 = L6_2
      end
      L8_2 = ipairs
      L9_2 = L7_2
      L8_2, L9_2, L10_2 = L8_2(L9_2)
      for L11_2, L12_2 in L8_2, L9_2, L10_2 do
        L13_2 = MyGUI
        L13_2 = L13_2.LayoutManager
        L13_2 = L13_2.getInstancePtr
        L13_2 = L13_2()
        L14_2 = L13_2
        L13_2 = L13_2.loadLayout
        L15_2 = "ui/treasure/reward_empty.layout"
        L16_2 = ""
        L17_2 = L3_2
        L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
        L13_2 = L13_2[1]
        L13_2.inheritsPick = true
        L14_2 = L12_2.color
        if not L14_2 then
          L14_2 = "#ffffff"
        end
        L15_2 = L12_1.create_mini_reward_item
        L16_2 = L13_2
        L17_2 = L12_2
        L18_2 = {}
        L18_2.x = 1
        L18_2.y = 3
        L19_2 = {}
        L19_2.skin = "nx_item_38x33_text"
        L19_2.skin_x = 38
        L19_2.skin_y = 33
        L20_2 = A0_2.unit_popup
        L19_2.popup = L20_2
        L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
        L16_2 = L13_2.width
        L5_2 = L5_2 + L16_2
        L17_2 = L15_2
        L16_2 = L15_2.findSkinWidget
        L18_2 = "x_value"
        L16_2 = L16_2(L17_2, L18_2)
        L16_2.visible = false
        L18_2 = L13_2
        L17_2 = L13_2.createWidget
        L19_2 = "MaskTextWidget"
        L20_2 = "TextBoxAutoWidthSkin"
        L21_2 = MyGUI
        L21_2 = L21_2.IntCoord
        L22_2 = 2
        L23_2 = 26
        L24_2 = 36
        L25_2 = 12
        L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
        L22_2 = MyGUI
        L22_2 = L22_2.Align
        L23_2 = "Center"
        L22_2 = L22_2(L23_2)
        L23_2 = ""
        L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2, L22_2, L23_2)
        L19_2 = L17_2
        L18_2 = L17_2.setProperty
        L20_2 = "FontName"
        L21_2 = "ng_main_12_ol"
        L18_2(L19_2, L20_2, L21_2)
        L19_2 = L17_2
        L18_2 = L17_2.setProperty
        L20_2 = "TextOutlineColour"
        L21_2 = "#000000"
        L18_2(L19_2, L20_2, L21_2)
        L19_2 = L17_2
        L18_2 = L17_2.setProperty
        L20_2 = "TextAlign"
        L21_2 = "Right Bottom"
        L18_2(L19_2, L20_2, L21_2)
        L18_2 = L14_2
        L19_2 = MyGUI
        L19_2 = L19_2.LanguageManager
        L19_2 = L19_2.getOnlyText
        L20_2 = L16_2.caption
        L19_2 = L19_2(L20_2)
        L18_2 = L18_2 .. L19_2
        L17_2.caption = L18_2
      end
    end
  end
  ::lbl_138::
  L6_2 = L4_2.drop_rewards_list
  if L6_2 then
    L6_2 = L4_2.drop_rewards_list
    L6_2 = L6_2.rewards
    if L6_2 then
      L7_2 = L6_2[1]
      if L7_2 then
        L7_2 = ipairs
        L8_2 = L6_2.by_drop_id_sorted
        L7_2, L8_2, L9_2 = L7_2(L8_2)
        for L10_2, L11_2 in L7_2, L8_2, L9_2 do
          L12_2 = {}
          L13_2 = L11_2.count
          L12_2.amount = L13_2
          L12_2.drop = L11_2
          L13_2 = L11_2.drop_type
          L14_2 = L8_1.drop_type
          L14_2 = L14_2.titan_soul_stone
          if L13_2 == L14_2 then
            L12_2.string_type = "titan_soul_stone_rnd"
          else
            L13_2 = L11_2.drop_type
            L14_2 = L8_1.drop_type
            L14_2 = L14_2.legend_titan_soul_stone
            if L13_2 == L14_2 then
              L12_2.string_type = "legend_titan_soul_stone_rnd"
            else
              L13_2 = L11_2.drop_type
              L14_2 = L8_1.drop_type
              L14_2 = L14_2.elemental_stone
              if L13_2 == L14_2 then
                L12_2.string_type = "elemental_stone"
                L13_2 = L11_2.quality
                if L13_2 then
                  L13_2 = L11_2.quality
                  L12_2.quality = L13_2
                  L13_2 = "elemental_stone_"
                  L14_2 = L11_2.quality
                  L13_2 = L13_2 .. L14_2
                  L12_2.string_type = L13_2
                end
              else
                L13_2 = L11_2.drop_type
                L14_2 = L8_1.drop_type
                L14_2 = L14_2.elemental_stone_rnd
                if L13_2 == L14_2 then
                  L12_2.string_type = "elemental_stone_rnd"
                else
                  L13_2 = L11_2.drop_type
                  L14_2 = L8_1.drop_type
                  L14_2 = L14_2.titan_spark
                  if L13_2 == L14_2 then
                    L12_2.string_type = "item"
                    L13_2 = L8_1.item_category_types
                    L13_2 = L13_2.titan_spark
                    L14_2 = L3_1
                    L15_2 = L14_2
                    L14_2 = L14_2.get_items_by_category
                    L16_2 = L13_2
                    L14_2 = L14_2(L15_2, L16_2)
                    L15_2 = ipairs
                    L16_2 = L14_2
                    L15_2, L16_2, L17_2 = L15_2(L16_2)
                    for L18_2, L19_2 in L15_2, L16_2, L17_2 do
                      L20_2 = L19_2.quality
                      L21_2 = L11_2.quality
                      if L20_2 == L21_2 then
                        L20_2 = L19_2.id
                        L12_2.id = L20_2
                      end
                    end
                  else
                    L13_2 = L11_2.drop_type
                    L14_2 = L8_1.drop_type
                    L14_2 = L14_2.titan_exp_item
                    if L13_2 == L14_2 then
                      L12_2.string_type = "item"
                      L13_2 = L8_1.item_category_types
                      L13_2 = L13_2.titan_exp
                      L14_2 = L3_1
                      L15_2 = L14_2
                      L14_2 = L14_2.get_items_by_category
                      L16_2 = L13_2
                      L14_2 = L14_2(L15_2, L16_2)
                      L15_2 = ipairs
                      L16_2 = L14_2
                      L15_2, L16_2, L17_2 = L15_2(L16_2)
                      for L18_2, L19_2 in L15_2, L16_2, L17_2 do
                        L20_2 = L19_2.quality
                        L21_2 = L11_2.quality
                        if L20_2 == L21_2 then
                          L20_2 = L19_2.id
                          L12_2.id = L20_2
                        end
                      end
                    end
                  end
                end
              end
            end
          end
          L13_2 = L12_2.string_type
          if L13_2 then
            L13_2 = MyGUI
            L13_2 = L13_2.LayoutManager
            L13_2 = L13_2.getInstancePtr
            L13_2 = L13_2()
            L14_2 = L13_2
            L13_2 = L13_2.loadLayout
            L15_2 = "ui/treasure/reward_empty.layout"
            L16_2 = ""
            L17_2 = L3_2
            L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
            L13_2 = L13_2[1]
            L14_2 = L12_1.fill_event_reward
            L15_2 = L13_2
            L16_2 = L12_2
            L17_2 = {}
            L17_2.is_small = true
            L14_2 = L14_2(L15_2, L16_2, L17_2)
            if L14_2 then
              L15_2 = MyGUI
              L15_2 = L15_2.IntPoint
              L16_2 = L5_2
              L17_2 = -1
              L15_2 = L15_2(L16_2, L17_2)
              L13_2.position = L15_2
              L15_2 = L14_2.width
              L5_2 = L5_2 + L15_2
              L15_2 = L13_1.setup_button_click
              L16_2 = L13_2
              
              function L17_2()
                local L0_3, L1_3, L2_3, L3_3
                L0_3 = A0_2
                L1_3 = L0_3
                L0_3 = L0_3.on_reward_click
                L2_3 = L13_2
                L3_3 = L12_2
                L0_3(L1_3, L2_3, L3_3)
              end
              
              L15_2(L16_2, L17_2)
            end
          else
            L13_2 = L11_2.drop_type
            L14_2 = L8_1.drop_type
            L14_2 = L14_2.titan_fragment
            if L13_2 == L14_2 then
              L13_2 = L11_2.quality
              L12_2.quality = L13_2
              L13_2 = L8_1.item_category_types
              L13_2 = L13_2.titan_fragment
              L12_2.category = L13_2
              L13_2 = MyGUI
              L13_2 = L13_2.LayoutManager
              L13_2 = L13_2.getInstancePtr
              L13_2 = L13_2()
              L14_2 = L13_2
              L13_2 = L13_2.loadLayout
              L15_2 = "ui/treasure/reward_empty.layout"
              L16_2 = ""
              L17_2 = L3_2
              L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
              L13_2 = L13_2[1]
              L13_2.inheritsPick = true
              L14_2 = MyGUI
              L14_2 = L14_2.IntPoint
              L15_2 = L5_2
              L16_2 = 0
              L14_2 = L14_2(L15_2, L16_2)
              L13_2.position = L14_2
              L15_2 = L13_2
              L14_2 = L13_2.createWidget
              L16_2 = "ItemWidget"
              L17_2 = "nx_item_38x33_text"
              L18_2 = MyGUI
              L18_2 = L18_2.IntCoord
              L19_2 = 1
              L20_2 = 3
              L21_2 = 38
              L22_2 = 33
              L18_2 = L18_2(L19_2, L20_2, L21_2, L22_2)
              L19_2 = MyGUI
              L19_2 = L19_2.Align
              L19_2 = L19_2()
              L20_2 = ""
              L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
              L15_2 = L15_1.fill_variant_layout
              L16_2 = L14_2
              L17_2 = L12_2
              L15_2(L16_2, L17_2)
              L14_2.inheritsPick = false
              L15_2 = L13_1.setup_button_click
              L16_2 = L14_2
              
              function L17_2(A0_3)
                local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
                L1_3 = L4_1.quality_to_color
                L2_3 = L12_2.quality
                L1_3 = L1_3(L2_3)
                L2_3 = L4_1.quality_to_name
                L3_3 = L12_2.quality
                L2_3 = L2_3(L3_3)
                L3_3 = "#ffffff"
                L1_3 = L1_3 .. L2_3 .. L3_3
                L2_3 = L0_1.format
                L3_3 = {}
                L4_3 = TRSTR
                L4_3 = L4_3.titan_fragment_descr_format
                L3_3.quality = L1_3
                L3_3[1] = L4_3
                L2_3 = L2_3(L3_3)
                L3_3 = A0_2
                L4_3 = L3_3
                L3_3 = L3_3.show_unit_popup
                L5_3 = A0_3
                L6_3 = L2_3
                L3_3(L4_3, L5_3, L6_3)
              end
              
              L15_2(L16_2, L17_2)
              L15_2 = L14_2.width
              L5_2 = L5_2 + L15_2
              L16_2 = L14_2
              L15_2 = L14_2.findSkinWidget
              L17_2 = "x_value"
              L15_2 = L15_2(L16_2, L17_2)
              L15_2.visible = false
              L17_2 = L13_2
              L16_2 = L13_2.createWidget
              L18_2 = "MaskTextWidget"
              L19_2 = "TextBoxAutoWidthSkin"
              L20_2 = MyGUI
              L20_2 = L20_2.IntCoord
              L21_2 = 2
              L22_2 = 26
              L23_2 = 36
              L24_2 = 12
              L20_2 = L20_2(L21_2, L22_2, L23_2, L24_2)
              L21_2 = MyGUI
              L21_2 = L21_2.Align
              L22_2 = "Center"
              L21_2 = L21_2(L22_2)
              L22_2 = ""
              L16_2 = L16_2(L17_2, L18_2, L19_2, L20_2, L21_2, L22_2)
              L18_2 = L16_2
              L17_2 = L16_2.setProperty
              L19_2 = "FontName"
              L20_2 = "ng_main_12_ol"
              L17_2(L18_2, L19_2, L20_2)
              L18_2 = L16_2
              L17_2 = L16_2.setProperty
              L19_2 = "TextOutlineColour"
              L20_2 = "#000000"
              L17_2(L18_2, L19_2, L20_2)
              L18_2 = L16_2
              L17_2 = L16_2.setProperty
              L19_2 = "TextAlign"
              L20_2 = "Right Bottom"
              L17_2(L18_2, L19_2, L20_2)
              L17_2 = L15_2.caption
              L16_2.caption = L17_2
            end
          end
        end
      end
    end
  end
  L6_2 = A0_2.point
  L7_2 = L6_2
  L6_2 = L6_2.get_scores_range
  L8_2 = A0_2.complexity
  L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
  if 0 < L8_2 then
    L9_2 = L4_1.colors
    L9_2 = L9_2.attrib_base
    if L9_2 then
      goto lbl_378
    end
  end
  L9_2 = ""
  ::lbl_378::
  if 0 < L6_2 then
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/titans/pve/rating_reward_panel.layout"
    L13_2 = ""
    L14_2 = L3_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = L5_2
    L13_2 = 0
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
    L12_2 = L10_2
    L11_2 = L10_2.findWidget
    L13_2 = "icon"
    L11_2 = L11_2(L12_2, L13_2)
    L12_2 = images
    L12_2 = L12_2.icons
    L12_2 = L12_2.currency
    L12_2 = L12_2.titans_points_big
    L11_2.image = L12_2
    L13_2 = L10_2
    L12_2 = L10_2.findWidget
    L14_2 = "x_value"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L9_2
    L14_2 = "x"
    L15_2 = L16_1.int_to_string
    L16_2 = L6_2
    L15_2 = L15_2(L16_2)
    L16_2 = "-"
    L17_2 = L16_1.int_to_string
    L18_2 = L7_2
    L17_2 = L17_2(L18_2)
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
    L12_2.caption = L13_2
    L13_2 = L12_2.textSize
    L13_2 = L13_2.width
    L14_2 = L12_2.width
    if L13_2 < L14_2 then
      L14_2 = L12_2.width
      L14_2 = L14_2 - L13_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = L13_2
      L17_2 = L12_2.height
      L15_2 = L15_2(L16_2, L17_2)
      L12_2.size = L15_2
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = L10_2.width
      L16_2 = L16_2 - L14_2
      L17_2 = L10_2.height
      L15_2 = L15_2(L16_2, L17_2)
      L10_2.size = L15_2
    end
    L14_2 = L13_1.setup_button_click
    L15_2 = L10_2
    
    function L16_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_unit_popup
      L3_3 = A0_3
      L4_3 = TRSTR
      L4_3 = L4_3.titans_points_descr
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L14_2(L15_2, L16_2)
    L14_2 = L10_2.width
    L5_2 = L5_2 + L14_2
  end
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = L5_2
  L12_2 = L3_2.height
  L10_2 = L10_2(L11_2, L12_2)
  L3_2.size = L10_2
  L10_2 = MyGUI
  L10_2 = L10_2.IntPoint
  L11_2 = L2_2.width
  L11_2 = L11_2 - L5_2
  L11_2 = L11_2 - 6
  L12_2 = L3_2.top
  L10_2 = L10_2(L11_2, L12_2)
  L3_2.position = L10_2
end

L17_1.fill_loot = L18_1

function L18_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = L14_1.get_reward_info
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_2.title
    if L4_2 then
      L5_2 = A0_2
      L4_2 = A0_2.show_unit_popup
      L6_2 = A1_2
      L7_2 = L3_2.title
      L4_2(L5_2, L6_2, L7_2)
    end
  end
end

L17_1.on_reward_click = L18_1

function L18_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.point
  L3_2 = L2_2
  L2_2 = L2_2.can_be_attacket
  L4_2 = A0_2.complexity
  L2_2, L3_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    if L3_2 == "lock_defend" then
      L4_2 = A0_2.sp_popup
      L5_2 = L4_2
      L4_2 = L4_2.show
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["titans_pve.lock_defend"]
      L4_2(L5_2, L6_2, L7_2)
    else
      L5_2 = A0_2
      L4_2 = A0_2.show_unit_popup
      L6_2 = A1_2
      L7_2 = TRSTR
      L8_2 = "titans_pve."
      L9_2 = L3_2
      L8_2 = L8_2 .. L9_2
      L7_2 = L7_2[L8_2]
      L4_2(L5_2, L6_2, L7_2)
    end
    return
  end
  L4_2 = L1_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L4_2.titans_pve
  L7_2 = L6_2
  L6_2 = L6_2.pve_is_active
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.show_unit_popup
    L8_2 = A1_2
    L9_2 = TRSTR
    L9_2 = L9_2["titans_pve.lock_event_finished"]
    L6_2(L7_2, L8_2, L9_2)
    return
  end
  L6_2 = A0_2.point_data
  L6_2 = L6_2.price
  L7_2 = A0_2.point_data
  L7_2 = L7_2.attack_type
  if L7_2 == "titan_trophy" then
    L7_2 = L4_2.model
    L7_2 = L7_2.titans_pve
    L8_2 = L7_2
    L7_2 = L7_2.get_trophy
    L7_2 = L7_2(L8_2)
    if L7_2 then
      goto lbl_57
    end
  end
  L7_2 = L4_2.model
  L7_2 = L7_2.user
  L8_2 = L7_2
  L7_2 = L7_2.get_titan_attack
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  ::lbl_57::
  if L6_2 > L7_2 then
    L8_2 = A0_2.point_data
    L8_2 = L8_2.attack_type
    if L8_2 == "titan_attack" then
      L8_2 = L6_1.add_titan_attack
      L8_2()
    else
      L9_2 = A0_2
      L8_2 = A0_2.show_unit_popup
      L10_2 = A1_2
      L11_2 = TRSTR
      L11_2 = L11_2["titans_pve.need_more_trophy"]
      L8_2(L9_2, L10_2, L11_2)
    end
    return
  end
  L9_2 = A0_2
  L8_2 = A0_2.go_to_battle
  L10_2 = A1_2
  L8_2(L9_2, L10_2)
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
  L1_2 = A0_2.aura_popup
  if L1_2 then
    L1_2 = A0_2.aura_popup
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
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = nil
  if 0 < A1_2 then
    L3_2 = TRSTR
    L3_2 = L3_2["titans_pve.buff.descr"]
    if L3_2 then
      goto lbl_10
    end
  end
  L3_2 = TRSTR
  L3_2 = L3_2["titans_pve.debuff.descr"]
  ::lbl_10::
  L4_2 = A0_2.full_value
  if L4_2 then
    L4_2 = ""
    if L4_2 then
      goto lbl_17
    end
  end
  L4_2 = "%"
  ::lbl_17::
  L5_2 = ipairs
  L6_2 = A0_2.fields
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    if L9_2 == "HEALTH_SUPPLY" then
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = TRSTR
      L12_2 = L12_2["titans_pve.debuff_HEALTH_SUPPLY.descr"]
      L13_2 = -1 * A1_2
      L11_2.value = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L2_2 = L10_2
    elseif L2_2 then
      L10_2 = L2_2
      L11_2 = "\n"
      L12_2 = L0_1.format
      L13_2 = {}
      L14_2 = L3_2
      L15_2 = TRSTR
      L16_2 = "ATTR_"
      L17_2 = L9_2
      L16_2 = L16_2 .. L17_2
      L15_2 = L15_2[L16_2]
      L13_2.fields = L15_2
      L15_2 = A1_2
      L16_2 = L4_2
      L15_2 = L15_2 .. L16_2
      L13_2.value = L15_2
      L13_2[1] = L14_2
      L12_2 = L12_2(L13_2)
      L2_2 = L10_2 .. L11_2 .. L12_2
    else
      L10_2 = L0_1.format
      L11_2 = {}
      L12_2 = L3_2
      L13_2 = TRSTR
      L14_2 = "ATTR_"
      L15_2 = L9_2
      L14_2 = L14_2 .. L15_2
      L13_2 = L13_2[L14_2]
      L11_2.fields = L13_2
      L13_2 = A1_2
      L14_2 = L4_2
      L13_2 = L13_2 .. L14_2
      L11_2.value = L13_2
      L11_2[1] = L12_2
      L10_2 = L10_2(L11_2)
      L2_2 = L10_2
    end
  end
  L5_2 = L2_2 or L5_2
  if not L2_2 then
    L5_2 = ""
  end
  return L5_2
end

L17_1.fill_buff_descr = L18_1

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
return L17_1
