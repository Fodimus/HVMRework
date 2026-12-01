local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.battle_end_modal"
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
L7_1 = "ui.string"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.notification_popup"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.pet_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.rewards_fill"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)
L11_1.name = "depths_chaos_room_battle_end"

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = L11_1.baseclass
  L3_2 = L3_2.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.layout = "ui/battle_end/depths_chaos_window_end.layout"
  A0_2.data = A1_2
  L3_2 = A1_2.log
  A0_2.log = L3_2
  L3_2 = A1_2.result_code
  A0_2.result_code = L3_2
  L3_2 = A0_2.result_code
  L4_2 = L3_1.battle_result_code
  L4_2 = L4_2.win
  L3_2 = L3_2 == L4_2
  A0_2.is_win = L3_2
  A0_2.drop = A2_2
  L3_2 = A1_2.start_cache
  if not L3_2 then
    L3_2 = {}
  end
  A0_2.start_cache = L3_2
  L3_2 = L11_1.load_heroes
  L4_2 = A0_2.log
  L4_2 = L4_2.heroes
  L3_2 = L3_2(L4_2)
  A0_2.heroes = L3_2
  L3_2 = {}
  A0_2.bonus = L3_2
  A0_2.dead_heroes = 0
  L3_2 = {}
  A0_2.drop_resources = L3_2
  L3_2 = L4_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.depths_chaos
  L6_2 = L3_2
  L5_2 = L3_2.server_time
  L5_2 = L5_2(L6_2)
  L6_2 = L3_2.model
  L6_2 = L6_2.depths_chaos_map
  L8_2 = L6_2
  L7_2 = L6_2.get_battle_mult
  L7_2 = L7_2(L8_2)
  A0_2.battle_mult = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.get_coins_modifier
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.battle_mult
  L7_2 = L7_2 * L8_2
  A0_2.coins_mod = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.get_scores_modifier
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.battle_mult
  L7_2 = L7_2 * L8_2
  A0_2.scores_mod = L7_2
  L8_2 = L4_2
  L7_2 = L4_2.get_exp_modifier
  L9_2 = L5_2
  L7_2 = L7_2(L8_2, L9_2)
  A0_2.exp_mod = L7_2
  L7_2 = A0_2.log
  L7_2 = L7_2.goblin
  A0_2.goblin = L7_2
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = {}
  L2_2 = ipairs
  L3_2 = A0_2
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L1_2
    L9_2 = 1
    L10_2 = L6_2
    L7_2(L8_2, L9_2, L10_2)
  end
  L2_2 = table
  L2_2 = L2_2.sort
  L3_2 = L1_2
  
  function L4_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = L2_1.units
    L2_3 = L2_3.by_id
    L3_3 = A0_3.id
    L2_3 = L2_3[L3_3]
    L3_3 = L2_3.unit_type
    L4_3 = L3_1.unit_type
    L4_3 = L4_3.pet
    L3_3 = L3_3 == L4_3
    return L3_3
  end
  
  L2_2(L3_2, L4_2)
  return L1_2
end

L11_1.load_heroes = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_victory_window
  L1_2(L2_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = 1
  L2_2 = 3
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = A0_2.root
    L6_2 = L5_2
    L5_2 = L5_2.findWidget
    L7_2 = "star_"
    L8_2 = L4_2
    L7_2 = L7_2 .. L8_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2.visible = false
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "stats_button"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.eventMouseButtonClick
  
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.on_stats_click
    L0_3(L1_3)
  end
  
  L1_2(L2_2, L3_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.result_code
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.win
  if L2_2 ~= L3_2 then
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "header_font"
    L2_2 = L2_2(L3_2, L4_2)
    L4_2 = L2_2
    L3_2 = L2_2.changeWidgetSkin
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
  L2_2 = A0_2.result_code
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.cancel
  if L2_2 == L3_2 then
    L2_2 = TRSTR
    L2_2 = L2_2["depths_chaos.pause_window.retire"]
    L1_2.caption = L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_heroes
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.prepare_fill_loot
  L2_2(L3_2)
end

L11_1.setup_victory_window = L12_1

function L12_1(A0_2)
  local L1_2
  L1_2 = {}
  return L1_2
end

L11_1.get_stars = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "heroes_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = 6
  L3_2 = nil
  L4_2 = nil
  L5_2 = nil
  L6_2 = nil
  L7_2 = ipairs
  L8_2 = A0_2.heroes
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = "ui/hero_cell/battle_end.layout"
    L13_2 = L11_2.type
    L14_2 = L3_1.unit_type
    L14_2 = L14_2.pet
    if L13_2 == L14_2 then
      L12_2 = "ui/pets/battle_end.layout"
    end
    L13_2 = MyGUI
    L13_2 = L13_2.LayoutManager
    L13_2 = L13_2.getInstancePtr
    L13_2 = L13_2()
    L14_2 = L13_2
    L13_2 = L13_2.loadLayout
    L15_2 = L12_2
    L16_2 = ""
    L17_2 = L1_2
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L13_2 = L13_2[1]
    L14_2 = L13_2.size
    L14_2 = L14_2.width
    if not L3_2 then
      L15_2 = L1_2.width
      L16_2 = L2_2 * L14_2
      L15_2 = L15_2 - L16_2
      L15_2 = L15_2 - 6
      L16_2 = L2_2 - 1
      L3_2 = L15_2 / L16_2
    end
    if not L4_2 then
      L15_2 = L1_2.width
      L16_2 = A0_2.heroes
      L16_2 = #L16_2
      L16_2 = L16_2 * L14_2
      L15_2 = L15_2 - L16_2
      L16_2 = A0_2.heroes
      L16_2 = #L16_2
      L16_2 = L16_2 - 1
      L16_2 = L16_2 * L3_2
      L15_2 = L15_2 - L16_2
      L4_2 = 0.5 * L15_2
    end
    L15_2 = L13_2.position
    L16_2 = L10_2 - 1
    L17_2 = L3_2 + L14_2
    L16_2 = L16_2 * L17_2
    L16_2 = L4_2 + L16_2
    L15_2.left = L16_2
    L13_2.position = L15_2
    L17_2 = L13_2
    L16_2 = L13_2.findWidget
    L18_2 = "progress"
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L13_2
    L17_2 = L13_2.findWidget
    L19_2 = "exp_add_label"
    L17_2 = L17_2(L18_2, L19_2)
    L16_2.visible = false
    L17_2.visible = false
    L19_2 = L13_2
    L18_2 = L13_2.findWidget
    L20_2 = "hero_cell"
    L18_2 = L18_2(L19_2, L20_2)
    L19_2 = L11_2.type
    L20_2 = L3_1.unit_type
    L20_2 = L20_2.pet
    if L19_2 == L20_2 then
      L19_2 = L9_1.fill_layout
      L20_2 = L18_2
      L21_2 = L11_2
      L19_2(L20_2, L21_2)
      L5_2 = L18_2
    else
      L19_2 = L5_1.fill_layout
      L20_2 = L18_2
      L21_2 = L11_2
      L19_2(L20_2, L21_2)
      L19_2 = L11_2.is_dead
      if L19_2 then
        L19_2 = L5_1.set_dead
        L20_2 = L18_2
        L19_2(L20_2)
      else
        L6_2 = true
      end
    end
  end
  if not L6_2 and L5_2 then
    L7_2 = L9_1.set_dead
    L8_2 = L5_2
    L7_2(L8_2)
  end
  L8_2 = A0_2
  L7_2 = A0_2.configure_exp_label
  L7_2(L8_2)
end

L11_1.fill_heroes = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = 0
  L2_2 = L2_1.depths_chaos_team_levels
  L2_2 = L2_2.by_level
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    L3_2 = L2_1.depths_chaos_team_levels
    L3_2 = L3_2.by_level
    L4_2 = A0_2 - 1
    L3_2 = L3_2[L4_2]
    L1_2 = L3_2.exp
  else
    L1_2 = L2_2.exp
  end
  return L1_2
end

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "level_block"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.findWidget
  L5_2 = "level_label"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L2_2
  L4_2 = L2_2.findWidget
  L6_2 = "exp_progress"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L4_2
  L5_2 = L4_2.findWidget
  L7_2 = "label"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.data
  L6_2 = L6_2.level
  L7_2 = A0_2.data
  L7_2 = L7_2.exp
  if not L7_2 then
    L7_2 = 0
  end
  L8_2 = L12_1
  L9_2 = L6_2
  L8_2 = L8_2(L9_2)
  
  function L9_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3
    L3_2.caption = A0_3
    L4_2.progressRange = A2_3
    L4_2.progressPosition = A1_3
    L3_3 = L6_1.int_to_string
    L4_3 = A1_3
    L3_3 = L3_3(L4_3)
    L4_3 = "/"
    L5_3 = L6_1.int_to_string
    L6_3 = A2_3
    L5_3 = L5_3(L6_3)
    L3_3 = L3_3 .. L4_3 .. L5_3
    L5_2.caption = L3_3
  end
  
  if not A1_2 then
    L10_2 = A0_2.start_cache
    L10_2 = L10_2.old_level
    if L10_2 then
      L10_2 = A0_2.start_cache
      L10_2 = L10_2.old_exp
      if not L10_2 then
        L10_2 = 0
      end
      L11_2 = Sandbox
      L11_2 = L11_2.LuaThread
      
      function L12_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
        L0_3 = A0_2.start_cache
        L0_3 = L0_3.old_level
        L1_3 = L6_2
        L1_3 = L1_3 - 1
        L2_3 = 1
        for L3_3 = L0_3, L1_3, L2_3 do
          L4_3 = L12_1
          L5_3 = L3_3
          L4_3 = L4_3(L5_3)
          L5_3 = L9_2
          L6_3 = L3_3
          L7_3 = L10_2
          L8_3 = L4_3
          L5_3(L6_3, L7_3, L8_3)
          while true do
            L5_3 = L10_2
            if not (L4_3 > L5_3) then
              break
            end
            L5_3 = coroutine
            L5_3 = L5_3.yield
            L5_3 = L5_3()
            L6_3 = math
            L6_3 = L6_3.ceil
            L7_3 = L4_3 * L5_3
            L6_3 = L6_3(L7_3)
            L7_3 = L10_2
            L7_3 = L7_3 + L6_3
            L10_2 = L7_3
            L7_3 = L10_2
            if L4_3 < L7_3 then
              L10_2 = L4_3
            end
            L7_3 = L9_2
            L8_3 = L3_3
            L9_3 = L10_2
            L10_3 = L4_3
            L7_3(L8_3, L9_3, L10_3)
          end
          L5_3 = 0
          L10_2 = L5_3
        end
        L0_3 = L12_1
        L1_3 = L6_2
        L0_3 = L0_3(L1_3)
        L1_3 = L0_3
        while true do
          L2_3 = L10_2
          L3_3 = L7_2
          if not (L2_3 < L3_3) then
            break
          end
          L2_3 = coroutine
          L2_3 = L2_3.yield
          L2_3 = L2_3()
          L3_3 = math
          L3_3 = L3_3.ceil
          L4_3 = L1_3 * L2_3
          L3_3 = L3_3(L4_3)
          L4_3 = L10_2
          L4_3 = L4_3 + L3_3
          L10_2 = L4_3
          L4_3 = L10_2
          L5_3 = L7_2
          if L4_3 > L5_3 then
            L4_3 = L7_2
            L10_2 = L4_3
          end
        end
        L2_3 = L9_2
        L3_3 = L6_2
        L4_3 = L10_2
        L5_3 = L0_3
        L2_3(L3_3, L4_3, L5_3)
        A0_2._animate_exp_thread = nil
      end
      
      L11_2 = L11_2(L12_2)
      A0_2._animate_exp_thread = L11_2
  end
  else
    L10_2 = L9_2
    L11_2 = L6_2
    L12_2 = L7_2
    L13_2 = L8_2
    L10_2(L11_2, L12_2, L13_2)
  end
end

L11_1.configure_exp_label = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "loot_containter"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = {}
  L3_2 = {}
  L4_2 = {}
  L5_2 = 0
  L6_2 = A0_2.start_cache
  L6_2 = L6_2.old_exp
  if not L6_2 then
    L6_2 = 0
  end
  L7_2 = A0_2.start_cache
  L7_2 = L7_2.old_level
  if L7_2 then
    L7_2 = A0_2.start_cache
    L7_2 = L7_2.old_level
    L8_2 = A0_2.data
    L8_2 = L8_2.level
    L8_2 = L8_2 - 1
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L12_1
      L12_2 = L10_2
      L11_2 = L11_2(L12_2)
      L12_2 = L11_2 - L6_2
      L5_2 = L5_2 + L12_2
      L6_2 = 0
    end
    L7_2 = A0_2.data
    L7_2 = L7_2.exp
    if not L7_2 then
      L7_2 = 0
    end
    L5_2 = L5_2 + L7_2
  end
  if 0 < L5_2 then
    L7_2 = table
    L7_2 = L7_2.insert
    L8_2 = L2_2
    L9_2 = {}
    L9_2.string_type = "fix_item_icon"
    L9_2.amount = L5_2
    L10_2 = A0_2.exp_mod
    if 1 < L10_2 then
      L10_2 = "#24D540"
      if L10_2 then
        goto lbl_53
      end
    end
    L10_2 = "#ffffff"
    ::lbl_53::
    L9_2.color = L10_2
    L9_2.icon = "gamedata/art/coins_heaps/depths_chaos_exp.jpg"
    L10_2 = TRSTR
    L10_2 = L10_2["depths_chaos.exp_description"]
    L9_2.popup = L10_2
    L7_2(L8_2, L9_2)
  end
  L7_2 = A0_2.start_cache
  L7_2 = L7_2.add_top_points
  if L7_2 then
    L7_2 = A0_2.start_cache
    L7_2 = L7_2.add_top_points
    if 0 < L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L2_2
      L9_2 = {}
      L9_2.string_type = "fix_item_icon"
      L10_2 = A0_2.start_cache
      L10_2 = L10_2.add_top_points
      L9_2.amount = L10_2
      L10_2 = A0_2.scores_mod
      if 1 < L10_2 then
        L10_2 = "#24D540"
        if L10_2 then
          goto lbl_82
        end
      end
      L10_2 = "#ffffff"
      ::lbl_82::
      L9_2.color = L10_2
      L9_2.icon = "gamedata/art/coins_heaps/depths_chaos_scores.jpg"
      L10_2 = TRSTR
      L10_2 = L10_2["depths_chaos.start_point.top_points_popup"]
      L9_2.popup = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L7_2 = A0_2.start_cache
  L7_2 = L7_2.add_coins
  if L7_2 then
    L7_2 = A0_2.start_cache
    L7_2 = L7_2.add_coins
    if 0 < L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L2_2
      L9_2 = {}
      L9_2.string_type = "fix_item_icon"
      L10_2 = A0_2.start_cache
      L10_2 = L10_2.add_coins
      L9_2.amount = L10_2
      L10_2 = A0_2.coins_mod
      if 1 < L10_2 then
        L10_2 = "#24D540"
        if L10_2 then
          goto lbl_111
        end
      end
      L10_2 = "#ffffff"
      ::lbl_111::
      L9_2.color = L10_2
      L9_2.icon = "gamedata/art/coins_heaps/depths_chaos_coins.jpg"
      L10_2 = TRSTR
      L10_2 = L10_2.depths_chaos_coins
      L9_2.popup = L10_2
      L7_2(L8_2, L9_2)
      L7_2 = A0_2.drop
      if L7_2 then
        L7_2 = A0_2.drop
        L8_2 = L7_2
        L7_2 = L7_2.get_locker
        L9_2 = "depths_chaos_coins"
        L7_2 = L7_2(L8_2, L9_2)
      end
      if L7_2 then
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = A0_2.drop_resources
        L10_2 = {}
        L10_2.locker = L7_2
        L11_2 = L8_1.absolute_center
        L12_2 = L1_2
        L11_2 = L11_2(L12_2)
        L10_2.start_pos = L11_2
        L12_2 = L7_2
        L11_2 = L7_2.get_diff
        L11_2 = L11_2(L12_2)
        L10_2.count = L11_2
        L8_2(L9_2, L10_2)
        L8_2 = A0_2.drop
        L9_2 = L8_2
        L8_2 = L8_2.remove_locker
        L10_2 = L7_2
        L8_2(L9_2, L10_2)
        L8_2 = table
        L8_2 = L8_2.insert
        L9_2 = L4_2
        L10_2 = #L2_2
        L8_2(L9_2, L10_2)
      end
    end
  end
  L7_2 = A0_2.start_cache
  L7_2 = L7_2.add_coins2
  if L7_2 then
    L7_2 = A0_2.start_cache
    L7_2 = L7_2.add_coins2
    if 0 < L7_2 then
      L7_2 = table
      L7_2 = L7_2.insert
      L8_2 = L2_2
      L9_2 = {}
      L9_2.string_type = "fix_item_icon"
      L10_2 = A0_2.start_cache
      L10_2 = L10_2.add_coins2
      L9_2.amount = L10_2
      L9_2.color = "#ffffff"
      L9_2.icon = "gamedata/art/coins_heaps/depths_chaos_coins2.jpg"
      L10_2 = TRSTR
      L10_2 = L10_2.depths_chaos_coins2
      L9_2.popup = L10_2
      L7_2(L8_2, L9_2)
    end
  end
  L7_2 = A0_2.drop
  if L7_2 then
    L7_2 = A0_2.drop
    L7_2 = L7_2.get_locker
    if L7_2 then
      L7_2 = A0_2.drop
      L8_2 = L7_2
      L7_2 = L7_2.get_locker
      L9_2 = "exp"
      L7_2 = L7_2(L8_2, L9_2)
    end
  end
  L8_2 = L7_2 or L8_2
  if L7_2 then
    L9_2 = L7_2
    L8_2 = L7_2.get_diff
    L8_2 = L8_2(L9_2)
  end
  if L8_2 then
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L2_2
    L11_2 = {}
    L11_2.string_type = "fix_item_icon"
    L11_2.amount = L8_2
    L12_2 = A0_2.battle_mult
    if 1 < L12_2 then
      L12_2 = "#24D540"
      if L12_2 then
        goto lbl_200
      end
    end
    L12_2 = "#ffffff"
    ::lbl_200::
    L11_2.color = L12_2
    L11_2.icon = "gamedata/art/coins_heaps/exp.jpg"
    L12_2 = TRSTR
    L12_2 = L12_2["hero_info.exp_description"]
    L11_2.popup = L12_2
    L9_2(L10_2, L11_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = A0_2.drop_resources
    L11_2 = {}
    L11_2.locker = L7_2
    L12_2 = L8_1.absolute_center
    L13_2 = L1_2
    L12_2 = L12_2(L13_2)
    L11_2.start_pos = L12_2
    L11_2.count = L8_2
    L9_2(L10_2, L11_2)
    L9_2 = A0_2.drop
    L10_2 = L9_2
    L9_2 = L9_2.remove_locker
    L11_2 = L7_2
    L9_2(L10_2, L11_2)
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L4_2
    L11_2 = #L2_2
    L9_2(L10_2, L11_2)
  end
  L9_2 = ipairs
  L10_2 = L2_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L14_2 = MyGUI
    L14_2 = L14_2.LayoutManager
    L14_2 = L14_2.getInstancePtr
    L14_2 = L14_2()
    L15_2 = L14_2
    L14_2 = L14_2.loadLayout
    L16_2 = "ui/treasure/reward_empty.layout"
    L17_2 = ""
    L18_2 = L1_2
    L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
    L14_2 = L14_2[1]
    L3_2[L12_2] = L14_2
    L15_2 = L10_1.fill_event_reward
    L16_2 = L14_2
    L17_2 = L13_2
    L18_2 = {}
    L18_2.is_mini = true
    L15_2 = L15_2(L16_2, L17_2, L18_2)
    L17_2 = L15_2
    L16_2 = L15_2.findWidget
    L18_2 = "x_value"
    L16_2 = L16_2(L17_2, L18_2)
    L18_2 = L16_2
    L17_2 = L16_2.setProperty
    L19_2 = "FontName"
    L20_2 = "ng_main_10_ol"
    L17_2(L18_2, L19_2, L20_2)
    L18_2 = L16_2
    L17_2 = L16_2.setProperty
    L19_2 = "TextAlign"
    L20_2 = "Center"
    L17_2(L18_2, L19_2, L20_2)
    L17_2 = L6_1.int_to_string
    L18_2 = L13_2.amount
    L17_2 = L17_2(L18_2)
    L18_2 = L13_2.color
    L19_2 = "x"
    L20_2 = L17_2
    L18_2 = L18_2 .. L19_2 .. L20_2
    L16_2.caption = L18_2
    L16_2.visible = true
    L18_2 = L8_1.setup_button_click
    L19_2 = L14_2
    
    function L20_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L14_2
      L3_3 = L13_2.popup
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L18_2(L19_2, L20_2)
  end
  L9_2 = A0_2.goblin
  if L9_2 then
    L10_2 = L1_2
    L9_2 = L1_2.createWidget
    L11_2 = "Widget"
    L12_2 = "PanelEmpty"
    L13_2 = MyGUI
    L13_2 = L13_2.IntCoord
    L14_2 = 0
    L15_2 = 0
    L16_2 = 50
    L17_2 = 40
    L13_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
    L14_2 = MyGUI
    L14_2 = L14_2.Align
    L14_2 = L14_2()
    L15_2 = ""
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
    L9_2.inheritsPick = false
    L10_2 = table
    L10_2 = L10_2.insert
    L11_2 = L3_2
    L12_2 = L9_2
    L10_2(L11_2, L12_2)
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/treasure/reward_empty.layout"
    L13_2 = ""
    L14_2 = L9_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L10_2.inheritsPick = true
    L11_2 = L10_1.fill_event_reward
    L12_2 = L10_2
    L13_2 = {}
    L13_2.string_type = "fix_icon"
    L14_2 = "gamedata/art/depths_chaos/general/goblin_"
    L15_2 = A0_2.goblin
    L15_2 = L15_2.type
    L16_2 = ".nxi"
    L14_2 = L14_2 .. L15_2 .. L16_2
    L13_2.icon = L14_2
    L14_2 = {}
    L14_2.is_mini = true
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L12_2 = nil
    L13_2 = nil
    L14_2 = {}
    L15_2 = 0
    L16_2 = 0
    L17_2 = 0
    L18_2 = 0
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L14_2[3] = L17_2
    L14_2[4] = L18_2
    L15_2 = A0_2.goblin
    L15_2 = L15_2.win
    if L15_2 then
      L15_2 = TRSTR
      L13_2 = L15_2["depths_chaos.goblin_result_win"]
      L12_2 = nil
      L15_2 = MyGUI
      L15_2 = L15_2.IntSize
      L16_2 = 40
      L17_2 = 40
      L15_2 = L15_2(L16_2, L17_2)
      L9_2.size = L15_2
    else
      L15_2 = TRSTR
      L13_2 = L15_2["depths_chaos.goblin_result_lose"]
      L15_2 = application
      L15_2 = L15_2.resources
      L16_2 = L15_2
      L15_2 = L15_2.GetDelayedImage
      L17_2 = "gamedata/art/depths_chaos/general/red_cross.nxi"
      L15_2 = L15_2(L16_2, L17_2)
      L12_2 = L15_2
      L15_2 = {}
      L16_2 = 6
      L17_2 = 10
      L18_2 = 20
      L19_2 = 20
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L15_2[3] = L18_2
      L15_2[4] = L19_2
      L14_2 = L15_2
    end
    L15_2 = MyGUI
    L15_2 = L15_2.LayoutManager
    L15_2 = L15_2.getInstancePtr
    L15_2 = L15_2()
    L16_2 = L15_2
    L15_2 = L15_2.loadLayout
    L17_2 = "ui/common/image_over_cell.layout"
    L18_2 = ""
    L19_2 = L9_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = L15_2[1]
    L16_2 = MyGUI
    L16_2 = L16_2.IntSize
    L17_2 = L14_2[3]
    L18_2 = L14_2[4]
    L16_2 = L16_2(L17_2, L18_2)
    L15_2.size = L16_2
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = L14_2[1]
    L18_2 = L14_2[2]
    L16_2 = L16_2(L17_2, L18_2)
    L15_2.position = L16_2
    L15_2.inheritsPick = true
    L15_2.image = L12_2
    L16_2 = L8_1.setup_button_click
    L17_2 = L9_2
    
    function L18_2()
      local L0_3, L1_3, L2_3, L3_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.show_popup
      L2_3 = L9_2
      L3_3 = L13_2
      L0_3(L1_3, L2_3, L3_3)
    end
    
    L16_2(L17_2, L18_2)
  end
  L9_2 = L8_1.center_widgets_in_container_h
  L10_2 = L1_2
  L11_2 = L3_2
  L12_2 = 4
  L9_2(L10_2, L11_2, L12_2)
  L9_2 = ipairs
  L10_2 = L4_2
  L9_2, L10_2, L11_2 = L9_2(L10_2)
  for L12_2, L13_2 in L9_2, L10_2, L11_2 do
    L15_2 = L1_2
    L14_2 = L1_2.getChildAt
    L16_2 = L13_2 - 1
    L14_2 = L14_2(L15_2, L16_2)
    L15_2 = A0_2.drop_resources
    L15_2 = L15_2[L12_2]
    if L14_2 and L15_2 then
      L16_2 = L8_1.absolute_center
      L17_2 = L14_2
      L16_2 = L16_2(L17_2)
      L15_2.start_pos = L16_2
    end
  end
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "no_loot_label"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L3_2[1]
  L10_2 = not L10_2
  L9_2.visible = L10_2
end

L11_1.prepare_fill_loot = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L7_1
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
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_popup = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.skip_anim
  L1_2(L2_2)
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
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
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._animate_exp_thread
  if L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.skip_anim
    L2_2(L3_2)
    return
  end
  A0_2.accepted = true
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L11_1.on_next_MouseButtonClick = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._animate_exp_thread
  if L1_2 then
    A0_2._animate_exp_thread = nil
    L2_2 = A0_2
    L1_2 = A0_2.configure_exp_label
    L3_2 = true
    L1_2(L2_2, L3_2)
  end
end

L11_1.skip_anim = L13_1

function L13_1(A0_2)
  local L1_2, L2_2
  L1_2 = {}
  L2_2 = A0_2.log
  L2_2 = L2_2.heroes
  L1_2.heroes = L2_2
  L2_2 = {}
  L1_2.enemies = L2_2
  L1_2.type = "depths_chaos_battle"
  L2_2 = A0_2.data
  L2_2 = L2_2.log
  L1_2.log = L2_2
  L1_2.my_log = true
  return L1_2
end

L11_1.create_fight_info_data = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2.log
  if L1_2 then
    L2_2 = A0_2
    L1_2 = A0_2.create_fight_info_data
    L1_2 = L1_2(L2_2)
    L2_2 = require
    L3_2 = "window.fight_stat.depths_chaos_fight_stat_modal"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L4_2 = L1_2
    L3_2 = L3_2(L4_2)
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L11_1.on_stats_click = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._animate_exp_thread
  if L2_2 then
    L2_2 = A0_2._animate_exp_thread
    L3_2 = L2_2
    L2_2 = L2_2.Update
    L4_2 = A1_2
    L2_2(L3_2, L4_2)
  end
  L2_2 = L11_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L11_1.update = L13_1
return L11_1
