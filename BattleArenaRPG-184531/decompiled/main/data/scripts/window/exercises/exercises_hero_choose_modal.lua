local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.hero_choose.hero_choose_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.string"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "client.utils"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.message_box"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "island_hero_choose"
L8_1 = 5

function L9_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = {}
  L2_2 = {}
  L2_2.layout = "ui/hero_choose/middle_panel.layout"
  L1_2[1] = L2_2
  A0_2.layout_subitems = L1_2
end

L7_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.resize_tabs
  L1_2(L2_2)
end

L7_1.setup_window_type = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = {}
  A0_2.heroes = L1_2
  L1_2 = {}
  A0_2.heroes_not_available = L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.heroes
  L2_2 = assert
  L3_2 = L4_1.special_stages
  L3_2 = L3_2.by_id
  L4_2 = A0_2.data
  L4_2 = L4_2.stage_id
  L3_2 = L3_2[L4_2]
  L2_2 = L2_2(L3_2)
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.special_stages
  L5_2 = L4_2
  L4_2 = L4_2.filter_heroes
  L6_2 = L3_2
  L7_2 = L2_2.exercise_id
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L1_2 = L4_2
  L5_2 = A0_2
  L4_2 = A0_2.create_available_heroes
  L6_2 = L1_2
  L4_2(L5_2, L6_2)
end

L7_1.fill_heroes_enemies = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L4_1.special_stages
  L1_2 = L1_2.by_id
  L2_2 = A0_2.data
  L2_2 = L2_2.stage_id
  L1_2 = L1_2[L2_2]
  L2_2 = L1_2.exercise_id
  L3_2 = {}
  L4_2 = L3_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.islands_squad
  L4_2 = L4_2[L2_2]
  if L4_2 then
    L4_2 = L3_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.islands_squad
    L4_2 = L4_2[L2_2]
    L5_2 = L4_2
    L4_2 = L4_2.dump
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
  end
  L4_2 = next
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L4_2 = L3_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.squad
    L5_2 = A0_2.type
    L4_2 = L4_2[L5_2]
    if L4_2 then
      L4_2 = L3_1.instance
      L4_2 = L4_2.model
      L4_2 = L4_2.squad
      L5_2 = A0_2.type
      L4_2 = L4_2[L5_2]
      L5_2 = L4_2
      L4_2 = L4_2.dump
      L4_2 = L4_2(L5_2)
      L3_2 = L4_2
    end
  end
  return L3_2
end

L7_1.get_saved_squad = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.stateSelected
  if L2_2 then
    L2_2 = A0_2.chosen_heroes
    L2_2 = #L2_2
    L3_2 = L8_1
    if L2_2 < L3_2 then
      L2_2 = A0_2.chosen_heroes
      L2_2 = #L2_2
      L4_2 = A0_2
      L3_2 = A0_2.get_available_units
      L3_2 = L3_2(L4_2)
      if L2_2 < L3_2 then
        L2_2 = L6_1.show
        L3_2 = {}
        L4_2 = TRSTR
        L4_2 = L4_2["team.you_can_add_more_heroes"]
        L3_2.text = L4_2
        L4_2 = {}
        L5_2 = TRSTR
        L5_2 = L5_2.TO_BATTLE
        L4_2.text = L5_2
        
        function L5_2()
          local L0_3, L1_3
          L0_3 = A0_2
          L1_3 = L0_3
          L0_3 = L0_3.do_next
          L0_3(L1_3)
        end
        
        L4_2.on = L5_2
        L3_2.ok = L4_2
        L4_2 = {}
        L4_2.red = true
        L3_2.cancel = L4_2
        L2_2 = L2_2(L3_2)
        A0_2._mb = L2_2
        return
      end
    end
    L2_2 = L3_1.instance
    L4_2 = L2_2
    L3_2 = L2_2.server_time
    L3_2 = L3_2(L4_2)
    L4_2 = L2_2.ds
    L4_2 = L4_2.special_stages
    L5_2 = A0_2.data
    L5_2 = L5_2.stage_id
    L4_2 = L4_2[L5_2]
    L6_2 = L4_2
    L5_2 = L4_2.is_active_today
    L7_2 = L3_2
    L5_2 = L5_2(L6_2, L7_2)
    if L5_2 then
      L7_2 = A0_2
      L6_2 = A0_2.do_next
      L6_2(L7_2)
    else
      L6_2 = assert
      L7_2 = L4_1.special_stages
      L7_2 = L7_2.by_id
      L8_2 = A0_2.data
      L8_2 = L8_2.stage_id
      L7_2 = L7_2[L8_2]
      L6_2 = L6_2(L7_2)
      L7_2 = L6_1.show
      L8_2 = {}
      L9_2 = L5_1.get_exercise_days_string
      L10_2 = L6_2.exercise_id
      L9_2 = L9_2(L10_2)
      L8_2.text = L9_2
      L9_2 = {}
      L10_2 = TRSTR
      L10_2 = L10_2.OK
      L9_2.text = L10_2
      
      function L10_2()
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.close
        L0_3(L1_3)
      end
      
      L9_2.on = L10_2
      L8_2.ok = L9_2
      L7_2 = L7_2(L8_2)
      A0_2._mb = L7_2
    end
  else
    L3_2 = A0_2
    L2_2 = A0_2.lock_battle
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.show_lock_battle_popup
      L4_2 = A1_2
      L2_2(L3_2, L4_2)
      return
    end
  end
end

L7_1.on_next_MouseButtonClick = L9_1
return L7_1
