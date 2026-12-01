local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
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
L5_1 = "ui.hero_cell"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.modal_base"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.actions"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.item_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.resource_drop_label"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.battle.dungeon_battle"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "utils.animation"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "model.battle.pvp_battle"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L7_1
L14_1 = L14_1(L15_1)
L14_1.name = "dungeon_battle_start"

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/dungeon/battle_start_window.layout"
end

L14_1._init = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L10_1
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "common_energy_label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  A0_2.energy_label = L1_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_data
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_enemies
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_info
  L1_2(L2_2)
end

L14_1.on_show = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L3_2 = A0_2
  L2_2 = A0_2.check_boss_battle
  L2_2(L3_2)
  L3_2 = L1_2
  L2_2 = L1_2.get_opponent_def
  L2_2 = L2_2(L3_2)
  A0_2.enemy_def = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.fill_stage_enemies
  L2_2 = L2_2(L3_2)
  A0_2.enemies = L2_2
end

L14_1.fill_data = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L3_2 = L1_2
  L2_2 = L1_2.is_boss_battle
  L2_2 = L2_2(L3_2)
  A0_2.is_boss_battle = L2_2
  L2_2 = A0_2.is_boss_battle
  if L2_2 then
    L2_2 = L3_1.dungeon_boss_settings
    L2_2 = L2_2.drop_increase
    L2_2 = L2_2 / 100
    if L2_2 then
      goto lbl_16
    end
  end
  L2_2 = 1
  ::lbl_16::
  A0_2.drop_increase = L2_2
  L2_2 = A0_2.is_boss_battle
  if L2_2 then
    L2_2 = L3_1.dungeon_boss_settings
    L2_2 = L2_2.boss_coins
    L2_2 = L2_2 / 100
    if L2_2 then
      goto lbl_26
    end
  end
  L2_2 = 1
  ::lbl_26::
  A0_2.coins_increase = L2_2
  L2_2 = A0_2.is_boss_battle
  if L2_2 then
    L2_2 = L3_1.dungeon_boss_settings
    L2_2 = L2_2.boss_cost
    if L2_2 then
      goto lbl_35
    end
  end
  L2_2 = 1
  ::lbl_35::
  A0_2.energy_cost_increase = L2_2
end

L14_1.check_boss_battle = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = pairs
  L3_2 = A0_2.enemy_def
  L3_2 = L3_2.mobs
  L3_2 = L3_2.by_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = {}
    L10_2 = L6_2.id
    L9_2.id = L10_2
    L10_2 = L6_2.is_boss
    L9_2.is_boss = L10_2
    L7_2(L8_2, L9_2)
  end
  L2_2 = L11_1
  L3_2 = L2_2
  L2_2 = L2_2.get_bot_list
  L4_2 = L1_2
  L5_2 = L1_1.instance
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = table
  L3_2 = L3_2.sort
  L4_2 = L2_2
  
  function L5_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.level
    L3_3 = A1_3.level
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L3_2(L4_2, L5_2)
  return L2_2
end

L14_1.fill_stage_enemies = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.enemies
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "enemies_list"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "enemies_cont_text"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = true
  L4_2 = L0_1.ifind
  L5_2 = L1_2
  
  function L6_2(A0_3)
    local L1_3
    L1_3 = A0_3.boss
    return L1_3
  end
  
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  L6_2 = L13_1.sort_hero_list
  L7_2 = L1_2
  L6_2(L7_2)
  L6_2 = {}
  L7_2 = #L1_2
  L8_2 = 1
  L9_2 = -1
  for L10_2 = L7_2, L8_2, L9_2 do
    L11_2 = L1_2[L10_2]
    if L11_2 ~= L5_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L6_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L1_2 = L6_2
  if L5_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = L5_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = 0
  L8_2 = ipairs
  L9_2 = L1_2
  L8_2, L9_2, L10_2 = L8_2(L9_2)
  for L11_2, L12_2 in L8_2, L9_2, L10_2 do
    L13_2 = nil
    L14_2 = {}
    L15_2 = L7_2
    L16_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L15_2 = L12_2.boss
    if L15_2 then
      L15_2 = MyGUI
      L15_2 = L15_2.LayoutManager
      L15_2 = L15_2.getInstancePtr
      L15_2 = L15_2()
      L16_2 = L15_2
      L15_2 = L15_2.loadLayout
      L17_2 = "ui/dungeon/boss_enemy_cell.layout"
      L18_2 = ""
      L19_2 = L2_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L13_2 = L15_2[1]
    else
      L15_2 = MyGUI
      L15_2 = L15_2.LayoutManager
      L15_2 = L15_2.getInstancePtr
      L15_2 = L15_2()
      L16_2 = L15_2
      L15_2 = L15_2.loadLayout
      L17_2 = "ui/dungeon/start_enemy_cell.layout"
      L18_2 = ""
      L19_2 = L2_2
      L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
      L13_2 = L15_2[1]
      L14_2[2] = 13
    end
    L13_2.position = L14_2
    L15_2 = L13_2.width
    L7_2 = L7_2 + L15_2
    L16_2 = L13_2
    L15_2 = L13_2.findWidget
    L17_2 = "hero_cell"
    L15_2 = L15_2(L16_2, L17_2)
    L16_2 = L4_1.fill_layout
    L17_2 = L15_2
    L18_2 = L12_2
    L16_2(L17_2, L18_2)
    L17_2 = L13_2
    L16_2 = L13_2.findWidget
    L18_2 = "hp_progress"
    L16_2 = L16_2(L17_2, L18_2)
    if L16_2 then
      L17_2 = L12_2.is_dead
      if L17_2 then
        L17_2 = L4_1.set_dead
        L18_2 = L15_2
        L17_2(L18_2)
      else
        L17_2 = L1_1.instance
        L17_2 = L17_2.model
        L17_2 = L17_2.dungeon_opponents
        L18_2 = L12_2.id
        L17_2 = L17_2[L18_2]
        L18_2 = L17_2
        L17_2 = L17_2.dump
        L17_2 = L17_2(L18_2)
        if L17_2 then
          L18_2 = L17_2.hp_percent
          if L18_2 then
            goto lbl_110
          end
        end
        L18_2 = 100
        ::lbl_110::
        L19_2 = L4_1.set_alive
        L20_2 = L13_2
        L19_2(L20_2)
        L16_2.progressPosition = L18_2
        L16_2.colour = "#ffffff"
      end
    end
    L18_2 = L13_2
    L17_2 = L13_2.eventMouseButtonPressed
    
    function L19_2(A0_3, A1_3, A2_3, A3_3)
      local L4_3, L5_3, L6_3, L7_3, L8_3
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.show_unit_popup
      L6_3 = A0_3
      L7_3 = L5_1.get_hero_name
      L8_3 = L12_2.id
      L7_3, L8_3 = L7_3(L8_3)
      L4_3(L5_3, L6_3, L7_3, L8_3)
    end
    
    L17_2(L18_2, L19_2)
  end
end

L14_1.fill_enemies = L15_1

function L15_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.unit_popup
  if not L3_2 then
    L3_2 = L2_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.unit_popup = L3_2
  end
  L3_2 = A0_2.unit_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_unit_popup = L15_1

function L15_1(A0_2, A1_2, A2_2)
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

L14_1.show_aura_popup = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_caption
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_energy_lb
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.load_mod_auras
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_loot
  L1_2(L2_2)
end

L14_1.fill_info = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L3_2 = L1_2
  L2_2 = L1_2.get_level
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = TRSTR
  L4_2 = L4_2["dungeon.level"]
  L5_2 = " "
  L6_2 = L2_2
  L4_2 = L4_2 .. L5_2 .. L6_2
  L3_2.caption = L4_2
end

L14_1.fill_caption = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L3_2 = L1_2
  L2_2 = L1_2.get_level_def
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.energy_cost
  L4_2 = A0_2.energy_cost_increase
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "energy_lb"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = TRSTR
  L5_2 = L5_2["dungeon.start_cost"]
  L6_2 = " #0fe7ff"
  L7_2 = L6_1.int_to_string
  L8_2 = L3_2
  L7_2 = L7_2(L8_2)
  L8_2 = "#ffffff"
  L9_2 = TRSTR
  L9_2 = L9_2.icon_energy
  L5_2 = L5_2 .. L6_2 .. L7_2 .. L8_2 .. L9_2
  L4_2.caption = L5_2
end

L14_1.fill_energy_lb = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = L1_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.dungeon
  L3_2 = L1_2
  L2_2 = L1_2.get_level_def
  L2_2 = L2_2(L3_2)
  L3_2 = "opponent_hp_icon"
  L4_2 = "opponent_pd_icon"
  L5_2 = 30
  L6_2 = 200
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "auras"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = L2_2.hp_mod
  if 100 < L8_2 then
    L9_2 = L7_2
    L8_2 = L7_2.createWidget
    L10_2 = "MaskImageWidget"
    L11_2 = "ng_common_skill_icon_small"
    L12_2 = MyGUI
    L12_2 = L12_2.IntCoord
    L13_2 = L6_2
    L14_2 = 5
    L15_2 = 25
    L16_2 = 22
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = MyGUI
    L13_2 = L13_2.Align
    L13_2 = L13_2()
    L14_2 = "skill"
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = L5_1.get_skill_icon
    L10_2 = L3_2
    L9_2 = L9_2(L10_2)
    L8_2.image = L9_2
    L10_2 = L8_2
    L9_2 = L8_2.findSkinWidget
    L11_2 = "frame"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.colour = "#00ff00"
    L10_2 = L8_2
    L9_2 = L8_2.eventMouseButtonPressed
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_aura_popup
      L2_3 = L8_2
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["hp_mod.header"]
      L3_3.name = L4_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["hp_mod.text"]
      L7_3 = L2_2.hp_mod
      L7_3 = L7_3 - 100
      L5_3.percent = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L9_2(L10_2, L11_2)
    L6_2 = L6_2 - L5_2
  end
  L8_2 = L2_2.pd_mod
  if 100 < L8_2 then
    L9_2 = L7_2
    L8_2 = L7_2.createWidget
    L10_2 = "MaskImageWidget"
    L11_2 = "ng_common_skill_icon_small"
    L12_2 = MyGUI
    L12_2 = L12_2.IntCoord
    L13_2 = L6_2
    L14_2 = 5
    L15_2 = 25
    L16_2 = 22
    L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
    L13_2 = MyGUI
    L13_2 = L13_2.Align
    L13_2 = L13_2()
    L14_2 = "skill"
    L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
    L9_2 = L5_1.get_skill_icon
    L10_2 = L4_2
    L9_2 = L9_2(L10_2)
    L8_2.image = L9_2
    L10_2 = L8_2
    L9_2 = L8_2.findSkinWidget
    L11_2 = "frame"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.colour = "#00ff00"
    L10_2 = L8_2
    L9_2 = L8_2.eventMouseButtonPressed
    
    function L11_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_aura_popup
      L2_3 = L8_2
      L3_3 = {}
      L4_3 = TRSTR
      L4_3 = L4_3["pd_mod.header"]
      L3_3.name = L4_3
      L4_3 = L0_1.format
      L5_3 = {}
      L6_3 = TRSTR
      L6_3 = L6_3["pd_mod.text"]
      L7_3 = L2_2.pd_mod
      L7_3 = L7_3 - 100
      L5_3.percent = L7_3
      L5_3[1] = L6_3
      L4_3 = L4_3(L5_3)
      L3_3.description = L4_3
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L9_2(L10_2, L11_2)
  end
end

L14_1.load_mod_auras = L15_1

function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Sandbox
  L2_2 = L2_2.ContainerBlend
  L2_2 = L2_2()
  L3_2 = L12_1.load_skeleton_animation
  L4_2 = {}
  L4_2.skelet = "/images/scenes/dungeon/map/chest.nxa"
  L4_2.scale = 0.2
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2.thread
  L5_2 = L4_2
  L4_2 = L4_2.AddThread
  L6_2 = L3_2.controller
  L4_2(L5_2, L6_2)
  L4_2 = {}
  L5_2 = 20
  L6_2 = 40
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = L3_2.transform
  L5_2.Translate = L4_2
  L6_2 = L2_2
  L5_2 = L2_2.AddObject
  L7_2 = L3_2.container
  L5_2(L6_2, L7_2)
  L1_2.object = L2_2
  L5_2 = L3_2.controller
  L6_2 = L5_2
  L5_2 = L5_2.StartAnimation
  L7_2 = "static"
  L8_2 = 0
  L5_2(L6_2, L7_2, L8_2)
  L5_2 = L1_1.instance
  L5_2 = L5_2.model
  L5_2 = L5_2.dungeon
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "item_container"
  L6_2 = L6_2(L7_2, L8_2)
  L8_2 = L5_2
  L7_2 = L5_2.get_level_def
  L7_2 = L7_2(L8_2)
  L8_2 = L7_2.coins_reward
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "coins_descr"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["dungeon.dungeon_coinst.reward.describtion"]
  L13_2 = L6_1.int_to_string
  L14_2 = A0_2.coins_increase
  L14_2 = L8_2 * L14_2
  L13_2 = L13_2(L14_2)
  L11_2.amount = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L9_2 = L9_1.resource_cell
  L10_2 = L6_2
  L11_2 = {}
  L11_2.resource_name = "dungeon_coins"
  L9_2(L10_2, L11_2)
end

L14_1.fill_loot = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.go_next = L15_1

function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = L1_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.dungeon
  L4_2 = L2_2
  L3_2 = L2_2.get_level_def
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.energy_cost
  L5_2 = A0_2.energy_cost_increase
  L4_2 = L4_2 * L5_2
  L5_2 = L1_1.instance
  L6_2 = L5_2
  L5_2 = L5_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L1_1.instance
  L6_2 = L6_2.model
  L6_2 = L6_2.user
  L7_2 = L6_2
  L6_2 = L6_2.get_energy
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L4_2 > L6_2 then
    L7_2 = L8_1.add_energy
    L8_2 = {}
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["battle.need_more_energy_to_start_format"]
    L10_2.energy_cost = L4_2
    L12_2 = TRSTR
    L12_2 = L12_2.icon_energy
    L10_2.energy_icon = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.text = L9_2
    L7_2(L8_2)
    return
  end
  L8_2 = A0_2
  L7_2 = A0_2.go_next
  L9_2 = A1_2
  L7_2(L8_2, L9_2)
end

L14_1.on_next_MouseButtonClick = L15_1

function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.energy_label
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
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L15_1
return L14_1
