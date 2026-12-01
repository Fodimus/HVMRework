local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.titans.pve.common_battle_start_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.battle.pvp_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.units_controller"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L2_1
L7_1 = L7_1(L8_1)
L7_1.name = "titans_pve_boss_battle_start"

function L8_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  A0_2.enemy_layout = "ui/titans/pve/battle_start_enemies_big.layout"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2
  L1_2 = "ui/titans/pve/defender_boss_cell.layout"
  return L1_2
end

L7_1.get_boss_layout = L8_1

function L8_1(A0_2)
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
    L12_2 = L3_1.sort_hero_list
    L13_2 = L10_2
    L12_2(L13_2)
    L12_2 = {}
    L13_2 = nil
    L14_2 = ipairs
    L15_2 = L10_2
    L14_2, L15_2, L16_2 = L14_2(L15_2)
    for L17_2, L18_2 in L14_2, L15_2, L16_2 do
      L19_2 = L18_2.is_boss
      if L19_2 then
        L13_2 = L18_2
      else
        L19_2 = table
        L19_2 = L19_2.insert
        L20_2 = L12_2
        L21_2 = L18_2
        L19_2(L20_2, L21_2)
      end
    end
    L15_2 = L11_2
    L14_2 = L11_2.findWidget
    L16_2 = "enemies_list"
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = 0
    if L13_2 then
      L17_2 = A0_2
      L16_2 = A0_2.get_boss_layout
      L16_2 = L16_2(L17_2)
      L17_2 = MyGUI
      L17_2 = L17_2.LayoutManager
      L17_2 = L17_2.getInstancePtr
      L17_2 = L17_2()
      L18_2 = L17_2
      L17_2 = L17_2.loadLayout
      L19_2 = L16_2
      L20_2 = ""
      L21_2 = L14_2
      L17_2 = L17_2(L18_2, L19_2, L20_2, L21_2)
      L17_2 = L17_2[1]
      L15_2 = L17_2.width
      L19_2 = A0_2
      L18_2 = A0_2.setup_hero
      L20_2 = L17_2
      L21_2 = L13_2
      L22_2 = {}
      L22_2.mirror = true
      L18_2(L19_2, L20_2, L21_2, L22_2)
    end
    L16_2 = L4_1.setup_units_panel
    L17_2 = {}
    L17_2.container = L14_2
    L17_2.units = L12_2
    L19_2 = A0_2
    L18_2 = A0_2.get_hero_layout
    L18_2 = L18_2(L19_2)
    L17_2.hero_layout = L18_2
    L19_2 = A0_2
    L18_2 = A0_2.get_pet_layout
    L18_2 = L18_2(L19_2)
    L17_2.pet_layout = L18_2
    
    function L18_2(...)
      local L0_3, L1_3, L2_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.setup_hero
      L2_3 = ...
      L0_3(L1_3, L2_3)
    end
    
    L17_2.setup_item = L18_2
    L18_2 = {}
    L18_2.mirror = true
    L17_2.flags = L18_2
    L17_2.space = 2
    L17_2.multy = 5
    L17_2.start_pos_x = L15_2
    L17_2.pos_y = 14
    L16_2(L17_2)
    L17_2 = L11_2
    L16_2 = L11_2.findWidget
    L18_2 = "text"
    L16_2 = L16_2(L17_2, L18_2)
    L17_2 = L0_1.format
    L18_2 = {}
    L19_2 = TRSTR
    L19_2 = L19_2["islands.heroes_slot"]
    L18_2.idx = L9_2
    L18_2[1] = L19_2
    L17_2 = L17_2(L18_2)
    L16_2.caption = L17_2
  end
  L6_2 = L3_2.height
  L6_2 = L6_2 - L5_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L3_2.width
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L3_2.size = L7_2
  L7_2 = MyGUI
  L7_2 = L7_2.IntSize
  L8_2 = L1_2.width
  L9_2 = L2_2.height
  L9_2 = L5_2 + L9_2
  L7_2 = L7_2(L8_2, L9_2)
  L1_2.size = L7_2
end

L7_1.fill_enemies = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = L4_1.fill_layout_w_track
  L5_2 = A1_2
  L6_2 = A2_2
  L7_2 = A3_2
  
  function L8_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.show_unit_popup
    L4_3 = A0_3
    L5_3 = L1_1.get_unit_name
    L6_3 = A1_3.id
    L5_3, L6_3 = L5_3(L6_3)
    L2_3(L3_3, L4_3, L5_3, L6_3)
  end
  
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "hp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "mp_progress"
  L5_2 = L5_2(L6_2, L7_2)
  if L4_2 then
    L6_2 = A0_2.point
    L7_2 = L6_2
    L6_2 = L6_2.need_save_units_state
    L6_2 = L6_2(L7_2)
    L4_2.visible = L6_2
  end
  if L5_2 then
    L5_2.visible = false
  end
end

L7_1.setup_hero = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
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
    L5_2 = L1_1.get_skill_icon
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
      L6_3 = L6_3["hp_mod.boss.text"]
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
    L5_2 = L1_1.get_skill_icon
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
      L6_3 = L6_3["pd_mod.boss.text"]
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
  L4_2 = nil
  L5_2 = ipairs
  L6_2 = A0_2.opponent
  L6_2 = L6_2.teams
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = ipairs
    L11_2 = L9_2
    L10_2, L11_2, L12_2 = L10_2(L11_2)
    for L13_2, L14_2 in L10_2, L11_2, L12_2 do
      L15_2 = L14_2.is_boss
      if L15_2 then
        L4_2 = L14_2.id
        break
      end
    end
  end
  if L4_2 then
    L6_2 = L1_2
    L5_2 = L1_2.findWidget
    L7_2 = "info"
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = true
    L6_2 = L5_2.width
    L3_2 = L3_2 - L6_2
    L6_2 = L5_1.setup_button_click
    L7_2 = L5_2
    
    function L8_2(A0_3)
      local L1_3, L2_3, L3_3, L4_3
      L1_3 = A0_2
      L2_3 = L1_3
      L1_3 = L1_3.show_boss_popup
      L3_3 = A0_3
      L4_3 = L4_2
      L1_3(L2_3, L3_3, L4_3)
    end
    
    L6_2(L7_2, L8_2)
    L6_2 = MyGUI
    L6_2 = L6_2.IntPoint
    L7_2 = L3_2
    L8_2 = L5_2.top
    L6_2 = L6_2(L7_2, L8_2)
    L5_2.position = L6_2
  end
end

L7_1.fill_auras = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = L6_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[A2_2]
  L4_2 = "guild_expedition."
  L5_2 = L3_2.name
  L6_2 = ".description"
  L4_2 = L4_2 .. L5_2 .. L6_2
  L5_2 = TRSTR
  L5_2 = L5_2[L4_2]
  L7_2 = A0_2
  L6_2 = A0_2.show_unit_popup
  L8_2 = A1_2
  L9_2 = L0_1.format
  L10_2 = {}
  L11_2 = L5_2
  L10_2[1] = L11_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  L6_2(L7_2, L8_2, L9_2, L10_2, L11_2)
end

L7_1.show_boss_popup = L8_1
return L7_1
