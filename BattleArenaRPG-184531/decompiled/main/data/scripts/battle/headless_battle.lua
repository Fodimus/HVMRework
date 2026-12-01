local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.popup"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "battle.spaceport_battle"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "scenes.spaceport_battle_scene"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = 40
L7_1 = L0_1.class
L7_1 = L7_1()
L8_1 = L3_1.process_autoplay
L7_1.process_autoplay = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = A0_2.mechanics
  L1_2(L2_2)
  L1_2 = assert
  L2_2 = A0_2.data
  L1_2(L2_2)
  L1_2 = L1_1.show
  L2_2 = {}
  L3_2 = TRSTR
  L3_2 = L3_2["spaceport.play"]
  L2_2.text = L3_2
  L2_2.layout = "ui/spaceport/auto_battle_popup.layout"
  L1_2 = L1_2(L2_2)
  A0_2.popup = L1_2
  L1_2 = A0_2.popup
  L1_2 = L1_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "progress"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.progressPosition = 0
  L1_2.progressRange = 100
  A0_2.popup_progress = L1_2
  L3_2 = A0_2
  L2_2 = A0_2.init_battle
  L2_2(L3_2)
  A0_2.active = true
  A0_2.autoplay = true
  L2_2 = A0_2.model
  L3_2 = L2_2
  L2_2 = L2_2.start
  L2_2(L3_2)
end

L7_1.start = L8_1

function L8_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.popup_progress
  if L2_2 then
    L2_2 = A0_2.popup_progress
    L2_2.progressPosition = A1_2
  end
end

L7_1.update_progress = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
    A0_2.popup = nil
    A0_2.popup_progress = nil
  end
  L2_2 = A0_2
  L1_2 = A0_2.stat_end
  L1_2(L2_2)
end

L7_1.on_end = L8_1

function L8_1(A0_2)
  local L1_2
end

L7_1.stat_end = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = assert
  L3_2 = false
  L4_2 = "need implement"
  L2_2(L3_2, L4_2)
end

L7_1.dump_unit = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = A0_2.data
  L2_2 = L2_1.instance
  L3_2 = L2_2
  L2_2 = L2_2.server_time
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = ipairs
  L5_2 = L1_2.heroes
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = nil
    L10_2 = L8_2.type
    L11_2 = L5_1.unit_type
    L11_2 = L11_2.hero
    if L10_2 ~= L11_2 then
      L10_2 = L8_2.type
      L11_2 = L5_1.unit_type
      L11_2 = L11_2.pet
      if L10_2 ~= L11_2 then
        goto lbl_26
      end
    end
    L11_2 = A0_2
    L10_2 = A0_2.dump_unit
    L12_2 = L8_2.id
    L10_2 = L10_2(L11_2, L12_2)
    L9_2 = L10_2
    goto lbl_39
    ::lbl_26::
    L10_2 = L8_2.type
    L11_2 = L5_1.unit_type
    L11_2 = L11_2.mercenary
    if L10_2 == L11_2 then
      L10_2 = L2_1.instance
      L10_2 = L10_2.model
      L10_2 = L10_2.mercenaries
      L11_2 = A0_2.mechanics
      L10_2 = L10_2[L11_2]
      L11_2 = L10_2
      L10_2 = L10_2.dump
      L10_2 = L10_2(L11_2)
      L9_2 = L10_2
    end
    ::lbl_39::
    if L9_2 then
      L10_2 = L8_2.type
      L9_2.type = L10_2
      L9_2.selected_at = L2_2
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L3_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = L1_2.enemies
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.is_dead
    if not L10_2 then
      L10_2 = table
      L10_2 = L10_2.insert
      L11_2 = L4_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end

L7_1.get_units_data = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = assert
  L2_2 = false
  L3_2 = "need implement"
  L1_2(L2_2, L3_2)
end

L7_1.init_battle = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.model
  L2_2 = L1_2.time
  L3_2 = os
  L3_2 = L3_2.timems
  L3_2 = L3_2()
  L4_2 = L6_1
  while true do
    L6_2 = L1_2
    L5_2 = L1_2.is_playing
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      break
    end
    L6_2 = L1_2
    L5_2 = L1_2.do_tick
    L5_2(L6_2)
    L5_2 = os
    L5_2 = L5_2.timems
    L5_2 = L5_2()
    L5_2 = L5_2 - L3_2
    if not (33.333333333333336 < L5_2) then
      L6_2 = L1_2.tick
      if not (L4_2 < L6_2) then
        goto lbl_38
      end
    end
    L7_2 = A0_2
    L6_2 = A0_2.update_progress
    L8_2 = L1_2.time
    L8_2 = L2_2 - L8_2
    L8_2 = L8_2 / L2_2
    L8_2 = L8_2 * 100
    L6_2(L7_2, L8_2)
    L6_2 = coroutine
    L6_2 = L6_2.yield
    L6_2()
    L6_2 = L1_2.tick
    L7_2 = L6_1
    L4_2 = L6_2 + L7_2
    L6_2 = os
    L6_2 = L6_2.timems
    L6_2 = L6_2()
    L3_2 = L6_2
    ::lbl_38::
    L7_2 = A0_2
    L6_2 = A0_2.process_autoplay
    L6_2(L7_2)
  end
  L6_2 = A0_2
  L5_2 = A0_2.on_end
  L5_2(L6_2)
end

L7_1.process = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.get_units_list
  L3_2 = {}
  L3_2.battle = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end

L7_1.get_units_list = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_units_list
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_player_info_list
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L7_1.get_player_units = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.get_units_list
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_enemy_info_list
  L3_2, L4_2 = L3_2(L4_2)
  return L1_2(L2_2, L3_2, L4_2)
end

L7_1.get_enemy_units = L8_1
return L7_1
