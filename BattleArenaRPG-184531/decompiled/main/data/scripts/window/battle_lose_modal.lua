local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.can_improve_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.battle_end_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L5_1.name = "battle_lose"

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L3_2(L4_2)
  A0_2.data = A2_2
  A0_2.type = A1_2
  L3_2 = A2_2.heroes
  A0_2.heroes = L3_2
  L3_2 = {}
  A0_2.team_heroes = L3_2
  L3_2 = ipairs
  L4_2 = A0_2.heroes
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L8_2 = L7_2.type
    if L8_2 ~= nil then
      L8_2 = L7_2.type
      L9_2 = L3_1.unit_type
      L9_2 = L9_2.mercenary
      if L8_2 == L9_2 then
        goto lbl_51
      end
    end
    L8_2 = L7_2.type
    L9_2 = L3_1.unit_type
    L9_2 = L9_2.hero
    if L8_2 == L9_2 then
      L8_2 = L4_1.instance
      L8_2 = L8_2.model
      L8_2 = L8_2.heroes
      L9_2 = L7_2.id
      L8_2 = L8_2[L9_2]
      L7_2.hero_model = L8_2
    else
      L8_2 = L7_2.type
      L9_2 = L3_1.unit_type
      L9_2 = L9_2.pet
      if L8_2 == L9_2 then
        L8_2 = L4_1.instance
        L8_2 = L8_2.model
        L8_2 = L8_2.pets
        L9_2 = L7_2.id
        L8_2 = L8_2[L9_2]
        L7_2.hero_model = L8_2
      end
    end
    L8_2 = table
    L8_2 = L8_2.insert
    L9_2 = A0_2.team_heroes
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
    ::lbl_51::
  end
  A0_2.layout = "ui/battle_end/lose_window.layout"
  L3_2 = L2_1.is_need_stat
  L4_2 = A0_2.type
  L3_2 = L3_2(L4_2)
  A0_2.show_statisticks = L3_2
  A0_2.mechanics = "campaign_loss"
end

L5_1._init = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "header_label"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.data
  L2_2 = L2_2.log
  L2_2 = L2_2.result
  L3_2 = L3_1.battle_result_code
  L3_2 = L3_2.timeout
  L2_2 = L2_2 == L3_2
  L3_2 = A0_2.data
  L3_2 = L3_2.log
  L3_2 = L3_2.result
  L4_2 = L3_1.battle_result_code
  L4_2 = L4_2.draw
  L3_2 = L3_2 == L4_2
  L4_2 = A0_2.data
  L4_2 = L4_2.log
  if L4_2 then
    if L2_2 then
      L4_2 = TRSTR
      L4_2 = L4_2.TIMEOUT
      if L4_2 then
        goto lbl_41
      end
    end
    if L3_2 then
      L4_2 = TRSTR
      L4_2 = L4_2.DRAW
      if L4_2 then
        goto lbl_41
      end
    end
    L4_2 = TRSTR
    L4_2 = L4_2.FAILED
    ::lbl_41::
    L1_2.caption = L4_2
  else
    L4_2 = TRSTR
    L4_2 = L4_2.FAILED
    L1_2.caption = L4_2
  end
  L4_2 = A0_2.show_statisticks
  if L4_2 then
    L4_2 = A0_2.data
    L4_2 = L4_2.log
    if L4_2 then
      L4_2 = A0_2.root
      L5_2 = L4_2
      L4_2 = L4_2.findWidget
      L6_2 = "stats_button"
      L4_2 = L4_2(L5_2, L6_2)
      L5_2 = L4_2
      L4_2 = L4_2.eventMouseButtonClick
      
      function L6_2(...)
        local L0_3, L1_3
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.on_stats_click
        L0_3(L1_3)
      end
      
      L4_2(L5_2, L6_2)
  end
  else
    L4_2 = A0_2.root
    L5_2 = L4_2
    L4_2 = L4_2.findWidget
    L6_2 = "stats_button"
    L4_2 = L4_2(L5_2, L6_2)
    L4_2.visible = false
  end
end

L5_1.setup_header = L6_1

function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L5_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
end

L5_1.on_show = L6_1

function L6_1(A0_2, ...)
  local L1_2, L2_2
  A0_2.retry = false
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L5_1.on_next_MouseButtonClick = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.data
  L1_2 = L1_2.log
  if L1_2 then
    L1_2 = L2_1.create_fight_info_data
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

L5_1.on_stats_click = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.team_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.unit_check_lvlup
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      return
    end
  end
end

L5_1.check_lvlup = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.team_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.unit_check_evolve
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      return
    end
  end
end

L5_1.check_evolve = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.team_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.unit_check_improve_skills
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      return
    end
  end
end

L5_1.check_improve_skills = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.team_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.unit_check_wear_equip
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      return
    end
  end
end

L5_1.check_wear_equip = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.team_heroes
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = A0_2
    L6_2 = A0_2.unit_check_enchant
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      return
    end
  end
end

L5_1.check_enchant = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  
  function L2_2()
    local L0_3, L1_3
    L0_3 = A1_2
    L0_3()
  end
  
  A0_2.callback = L2_2
end

L5_1.plan_to_open = L6_1
return L5_1
