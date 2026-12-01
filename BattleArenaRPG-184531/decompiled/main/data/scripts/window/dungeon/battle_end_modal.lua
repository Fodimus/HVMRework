local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.hero_cell"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.anim.counter"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.anim.icon"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.string"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "utils.animation"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.units_controller"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.pet_cell"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "model.defs"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = L1_1
L12_1 = L12_1(L13_1)
L12_1.name = "battle_end"

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L12_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L2_2(L3_2)
  A0_2.layout = "ui/dungeon/battle_end_window.layout"
  L2_2 = A1_2.log
  A0_2.log = L2_2
  A0_2.data = A1_2
  L2_2 = A1_2.result
  A0_2.result = L2_2
  L2_2 = {}
  L3_2 = L0_1.copy
  L4_2 = A1_2.player_data
  L3_2 = L3_2(L4_2)
  L2_2.player_data = L3_2
  A0_2.stat_info = L2_2
  L2_2 = A1_2.drop
  A0_2.drop = L2_2
  L2_2 = {}
  A0_2.drop_resources = L2_2
  A0_2.type = "dungeon"
  L2_2 = A1_2.full_hp
  A0_2.full_hp = L2_2
  L2_2 = A1_2.old_hp
  A0_2.old_hp = L2_2
  L2_2 = A1_2.new_hp
  A0_2.new_hp = L2_2
end

L12_1._init = L13_1

function L13_1(A0_2)
  local L1_2
  L1_2 = A0_2.drop_resources
  return L1_2
end

L12_1.get_drop_resources = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L11_1.units
  L3_2 = L3_2.by_id
  L4_2 = A1_2.id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.unit_type
  L5_2 = L2_1.unit_type
  L5_2 = L5_2.pet
  L4_2 = L4_2 ~= L5_2
  if L4_2 then
    L5_2 = L3_1
    if L5_2 then
      goto lbl_18
    end
  end
  L5_2 = L10_1
  ::lbl_18::
  L6_2 = L5_2.fill_layout
  L8_2 = A0_2
  L7_2 = A0_2.findWidget
  L9_2 = "hero_cell"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A1_2
  L9_2 = A2_2
  L6_2(L7_2, L8_2, L9_2)
  L6_2 = A1_2.hp_percent
  if 0 < L6_2 then
    L6_2 = L5_2.set_alive
    L7_2 = A0_2
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.findWidget
    L8_2 = "hp_progress"
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = A1_2.hp_percent
    L6_2.progressPosition = L7_2
  else
    L6_2 = L5_2.set_dead
    L8_2 = A0_2
    L7_2 = A0_2.findWidget
    L9_2 = "container"
    L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
    L6_2(L7_2, L8_2, L9_2)
  end
end

L12_1.setup_unit = L13_1

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L9_1.filter_heroes
  L5_2 = A2_2
  L4_2 = L4_2(L5_2)
  L5_2 = L9_1.setup_units_panel
  L6_2 = {}
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "hero_container"
  L7_2 = L7_2(L8_2, L9_2)
  L6_2.container = L7_2
  L6_2.units = L4_2
  L6_2.hero_layout = "ui/spaceport/opp_hero_cell_battle_end.layout"
  L6_2.pet_layout = "ui/spaceport/opp_pet_cell_battle_end.layout"
  L7_2 = {}
  L7_2.mirror = A3_2
  L6_2.flags = L7_2
  L7_2 = L12_1.setup_unit
  L6_2.setup_item = L7_2
  L6_2.on_unit_click = nil
  L5_2(L6_2)
end

L12_1.setup_player = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = A0_2.log
  if not L1_2 then
    return
  end
  L1_2 = L0_1.copy
  L2_2 = A0_2.log
  L2_2 = L2_2.heroes
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1.copy
  L3_2 = A0_2.log
  L3_2 = L3_2.enemies
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "player_panel"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.setup_player
  L6_2 = L3_2
  L7_2 = L1_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "opponent_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = A0_2
  L5_2 = A0_2.setup_player
  L7_2 = L4_2
  L8_2 = L2_2
  L9_2 = true
  L5_2(L6_2, L7_2, L8_2, L9_2)
end

L12_1.fill_heroes = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_header
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L12_1.on_show = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_heroes
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_progress
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.fill_drop
  L1_2(L2_2)
end

L12_1.setup_window = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.log
  if not L2_2 then
    L1_2.caption = ""
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "stats_button"
    L2_2 = L2_2(L3_2, L4_2)
    L2_2.visible = false
    return
  end
  L2_2 = A0_2.data
  L2_2 = L2_2.log
  L2_2 = L2_2.result
  L3_2 = L2_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 == L3_2 then
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "header_font"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.changeWidgetSkin
    L5_2 = "ng_battle_end_header_gold"
    L3_2(L4_2, L5_2)
    L4_2 = L1_2
    L3_2 = L1_2.changeWidgetSkin
    L5_2 = "ng_header_gold_label"
    L3_2(L4_2, L5_2)
    L3_2 = TRSTR
    L3_2 = L3_2.VICTORY
    L1_2.caption = L3_2
  else
    L3_2 = L2_1.battle_result_code
    L3_2 = L3_2.timeout
    if L2_2 ~= L3_2 then
      L3_2 = L2_1.battle_result_code
      L3_2 = L3_2.draw
      if L2_2 ~= L3_2 then
        goto lbl_59
      end
    end
    L3_2 = A0_2.root
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "header_font"
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.changeWidgetSkin
    L5_2 = "ng_battle_end_header_green"
    L3_2(L4_2, L5_2)
    L4_2 = L1_2
    L3_2 = L1_2.changeWidgetSkin
    L5_2 = "ng_header_green_label"
    L3_2(L4_2, L5_2)
    L3_2 = TRSTR
    L3_2 = L3_2.DRAW
    L1_2.caption = L3_2
    goto lbl_76
    ::lbl_59::
    L3_2 = L2_1.battle_result_code
    L3_2 = L3_2.lose
    if L2_2 == L3_2 then
      L3_2 = A0_2.root
      L4_2 = L3_2
      L3_2 = L3_2.findWidget
      L5_2 = "header_font"
      L3_2 = L3_2(L4_2, L5_2)
      L4_2 = L3_2
      L3_2 = L3_2.changeWidgetSkin
      L5_2 = "ng_battle_end_header_blue"
      L3_2(L4_2, L5_2)
      L4_2 = L1_2
      L3_2 = L1_2.changeWidgetSkin
      L5_2 = "ng_header_blue_label"
      L3_2(L4_2, L5_2)
      L3_2 = TRSTR
      L3_2 = L3_2.FAILED
      L1_2.caption = L3_2
    end
  end
  ::lbl_76::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "stats_button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2(...)
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_stats_click
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2)
end

L12_1.setup_header = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L1_2 = A0_2.full_hp
  L2_2 = A0_2.old_hp
  L3_2 = A0_2.new_hp
  L4_2 = math
  L4_2 = L4_2.floor
  L5_2 = L1_2 - L3_2
  L5_2 = L5_2 / L1_2
  L5_2 = L5_2 * 100
  L4_2 = L4_2(L5_2)
  L5_2 = math
  L5_2 = L5_2.floor
  L6_2 = L2_2 - L3_2
  L6_2 = L6_2 / L1_2
  L6_2 = L6_2 * 100
  L5_2 = L5_2(L6_2)
  if L4_2 < 0 then
    L4_2 = 0
  end
  if L5_2 < 0 then
    L5_2 = 0
  end
  L6_2 = L4_2 - L5_2
  L7_2 = A0_2.root
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "progress_bg"
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L7_2
  L8_2 = L7_2.findWidget
  L10_2 = "progress_label"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = L4_2
  L10_2 = "%"
  L9_2 = L9_2 .. L10_2
  L8_2.caption = L9_2
  L8_2 = math
  L8_2 = L8_2.max
  L9_2 = math
  L9_2 = L9_2.floor
  L10_2 = L7_2.width
  L10_2 = L10_2 * L4_2
  L10_2 = L10_2 / 100
  L9_2 = L9_2(L10_2)
  L10_2 = 16
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "full_progress"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = L8_2
  L12_2 = L7_2.height
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.size = L10_2
  L10_2 = L7_2
  L9_2 = L7_2.findWidget
  L11_2 = "boss_progress_overlay"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = L8_2
  L12_2 = L7_2.height
  L10_2 = L10_2(L11_2, L12_2)
  L9_2.size = L10_2
  if 0 < L5_2 then
    if L6_2 == 0 then
      L10_2 = L7_2
      L9_2 = L7_2.findWidget
      L11_2 = "additional_progress"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.visible = false
      L10_2 = L7_2
      L9_2 = L7_2.findWidget
      L11_2 = "full_progress"
      L9_2 = L9_2(L10_2, L11_2)
      L9_2.colour = "#F8F477"
    else
      L9_2 = math
      L9_2 = L9_2.max
      L10_2 = math
      L10_2 = L10_2.floor
      L11_2 = L7_2.width
      L11_2 = L11_2 * L6_2
      L11_2 = L11_2 / 100
      L10_2 = L10_2(L11_2)
      L11_2 = 8
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L8_2 - L9_2
      L12_2 = L7_2
      L11_2 = L7_2.findWidget
      L13_2 = "additional_progress"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = MyGUI
      L12_2 = L12_2.IntSize
      L13_2 = L10_2
      L14_2 = L7_2.height
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.size = L12_2
      L12_2 = L7_2
      L11_2 = L7_2.findWidget
      L13_2 = "additional_progress"
      L11_2 = L11_2(L12_2, L13_2)
      L12_2 = MyGUI
      L12_2 = L12_2.IntPoint
      L13_2 = L9_2
      L14_2 = 0
      L12_2 = L12_2(L13_2, L14_2)
      L11_2.position = L12_2
    end
  else
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "additional_progress"
    L9_2 = L9_2(L10_2, L11_2)
    L9_2.visible = false
  end
  L9_2 = 0
  L10_2 = ipairs
  L11_2 = A0_2.log
  L11_2 = L11_2.enemies
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = L14_2.damage_taken
    L15_2 = L9_2 + L15_2
    L16_2 = L14_2.heal_done
    L9_2 = L15_2 - L16_2
  end
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = L9_2
  L12_2 = 0
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "damage_label"
  L11_2 = L11_2(L12_2, L13_2)
  L12_2 = TRSTR
  L12_2 = L12_2["dungeon.damage.caption"]
  L13_2 = " #0fe7ff"
  L14_2 = L7_1.int_to_string
  L15_2 = L10_2
  L14_2 = L14_2(L15_2)
  L15_2 = "#ffffff"
  L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2
  L11_2.caption = L12_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "scene"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = Sandbox
  L13_2 = L13_2.ContainerBlend
  L13_2 = L13_2()
  L14_2 = L8_1.load_skeleton_animation
  L15_2 = {}
  L15_2.skelet = "/images/scenes/dungeon/map/chest.nxa"
  L15_2.scale = 0.2
  L14_2 = L14_2(L15_2)
  L15_2 = A0_2.thread
  L16_2 = L15_2
  L15_2 = L15_2.AddThread
  L17_2 = L14_2.controller
  L15_2(L16_2, L17_2)
  L15_2 = {}
  L16_2 = 34
  L17_2 = 36
  L15_2[1] = L16_2
  L15_2[2] = L17_2
  L16_2 = L14_2.transform
  L16_2.Translate = L15_2
  L17_2 = L13_2
  L16_2 = L13_2.AddObject
  L18_2 = L14_2.container
  L16_2(L17_2, L18_2)
  L12_2.object = L13_2
  L16_2 = L14_2.controller
  L17_2 = L16_2
  L16_2 = L16_2.StartAnimation
  L18_2 = "static"
  L19_2 = 0
  L16_2(L17_2, L18_2, L19_2)
  L12_2.object = L13_2
end

L12_1.fill_progress = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L1_2 = L1_2.get_locker
    if L1_2 then
      L1_2 = A0_2.drop
      L2_2 = L1_2
      L1_2 = L1_2.get_locker
      L3_2 = "exp"
      L1_2 = L1_2(L2_2, L3_2)
    end
  end
  L2_2 = A0_2.drop
  if L2_2 then
    L2_2 = A0_2.drop
    L2_2 = L2_2.get_locker
    if L2_2 then
      L2_2 = A0_2.drop
      L3_2 = L2_2
      L2_2 = L2_2.get_locker
      L4_2 = "dungeon_coins"
      L2_2 = L2_2(L3_2, L4_2)
    end
  end
  L3_2 = L1_2 or L3_2
  if L1_2 then
    L4_2 = L1_2
    L3_2 = L1_2.get_diff
    L3_2 = L3_2(L4_2)
  end
  L4_2 = L2_2 or L4_2
  if L2_2 then
    L5_2 = L2_2
    L4_2 = L2_2.get_diff
    L4_2 = L4_2(L5_2)
  end
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "exp_panel"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "coins_panel"
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.visible = false
  L6_2.visible = false
  if L3_2 and 0 < L3_2 then
    L5_2.visible = true
    L7_2 = L6_1.animate_widget
    L9_2 = L5_2
    L8_2 = L5_2.findWidget
    L10_2 = "exp_icon"
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L7_2 = L4_1.setup_exp_color
    L8_2 = A0_2.root
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "exp_label"
    L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
    L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "exp_label"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.caption = L3_2
    L7_2 = L5_1
    L8_2 = {}
    L8_2.window = A0_2
    L9_2 = A0_2.root
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "exp_label"
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.object = L9_2
    L9_2 = L7_1.int_to_string_plus
    L8_2.format = L9_2
    L7_2 = L7_2(L8_2)
    L8_2 = L7_2
    L7_2 = L7_2.set_target
    L9_2 = L3_2
    L7_2(L8_2, L9_2)
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = A0_2.drop_resources
    L9_2 = {}
    L9_2.locker = L1_2
    L10_2 = L4_1.absolute_center
    L12_2 = L5_2
    L11_2 = L5_2.findWidget
    L13_2 = "exp_icon"
    L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
    L10_2 = L10_2(L11_2, L12_2, L13_2)
    L9_2.start_pos = L10_2
    L9_2.count = L3_2
    L7_2(L8_2, L9_2)
    L7_2 = A0_2.drop
    L8_2 = L7_2
    L7_2 = L7_2.remove_locker
    L9_2 = L1_2
    L7_2(L8_2, L9_2)
  end
  if L4_2 and 0 < L4_2 then
    L6_2.visible = true
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "coins_label"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L4_2 or L8_2
    if not L4_2 then
      L8_2 = 0
    end
    L7_2.caption = L8_2
    if L4_2 and 0 < L4_2 then
      L7_2 = L6_1.animate_widget
      L9_2 = L6_2
      L8_2 = L6_2.findWidget
      L10_2 = "coins_icon"
      L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = L8_2(L9_2, L10_2)
      L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
      L7_2 = L5_1
      L8_2 = {}
      L8_2.window = A0_2
      L9_2 = A0_2.root
      L10_2 = L9_2
      L9_2 = L9_2.findWidget
      L11_2 = "coins_label"
      L9_2 = L9_2(L10_2, L11_2)
      L8_2.object = L9_2
      L7_2 = L7_2(L8_2)
      L8_2 = L7_2
      L7_2 = L7_2.set_target
      L9_2 = L4_2
      L7_2(L8_2, L9_2)
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = A0_2.drop_resources
      L9_2 = {}
      L9_2.locker = L2_2
      L10_2 = L4_1.absolute_center
      L12_2 = L6_2
      L11_2 = L6_2.findWidget
      L13_2 = "coins_icon"
      L11_2, L12_2, L13_2 = L11_2(L12_2, L13_2)
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L9_2.start_pos = L10_2
      L9_2.count = L4_2
      L7_2(L8_2, L9_2)
      L7_2 = A0_2.drop
      L8_2 = L7_2
      L7_2 = L7_2.remove_locker
      L9_2 = L2_2
      L7_2(L8_2, L9_2)
    end
  end
end

L12_1.fill_drop = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.item_popup
  if L1_2 then
    L1_2 = A0_2.item_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.drop
  if L1_2 then
    L1_2 = A0_2.drop
    L1_2 = L1_2.free
    if L1_2 then
      L1_2 = A0_2.drop
      L2_2 = L1_2
      L1_2 = L1_2.free
      L1_2(L2_2)
    end
  end
  L1_2 = L12_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L12_1.on_close = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = A0_2.item_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L12_1.show_baloon_popup = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.accepted = true
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L12_1.on_next_MouseButtonClick = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L3_2 = L0_1.copy
  L4_2 = A1_2.log
  L4_2 = L4_2.heroes
  L3_2 = L3_2(L4_2)
  L2_2.heroes = L3_2
  L3_2 = L0_1.copy
  L4_2 = A1_2.log
  L4_2 = L4_2.enemies
  L3_2 = L3_2(L4_2)
  L2_2.enemies = L3_2
  L3_2 = A1_2.player_data
  if L3_2 then
    L3_2 = L0_1.copy
    L4_2 = A1_2.player_data
    L3_2 = L3_2(L4_2)
    L2_2.hero_info = L3_2
  end
  L2_2.type = A0_2
  L3_2 = A1_2.log
  L2_2.log = L3_2
  L2_2.my_log = true
  return L2_2
end

L12_1.create_fight_info_data = L13_1

function L13_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.data
  L1_2 = L1_2.log
  if L1_2 then
    L1_2 = L12_1.create_fight_info_data
    L2_2 = A0_2.type
    L3_2 = A0_2.data
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = require
    L3_2 = "window.fight_stat.fight_stat_controller"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2.show_stat_wnd
    L4_2 = L1_2
    L3_2(L4_2)
  end
end

L12_1.on_stats_click = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.root
  if not L1_2 then
    L1_2 = false
    return L1_2
  end
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
  L1_2 = true
  return L1_2
end

L12_1.on_back_pressed = L13_1
return L12_1
