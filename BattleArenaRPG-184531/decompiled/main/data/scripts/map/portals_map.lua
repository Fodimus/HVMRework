local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "map.campaign_map"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.message_box"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.exercises.exercises_not_available_modal"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L3_1
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.campaign.chapter_locked_popup"
L7_1 = L7_1(L8_1)
L6_1.clouds_intensivity = 0.1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  A0_2.background_name = A2_2
  A0_2.defs = A1_2
  A0_2.images_prefix = A3_2
  L4_2 = L6_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
end

L6_1._init = L8_1

function L8_1(A0_2)
  local L1_2
end

L6_1.apply_new_back = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L6_1.baseclass
  L1_2 = L1_2.present
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.max_width
  L2_2 = A0_2.bounds
  L2_2 = L2_2 * 2
  L1_2 = L1_2 - L2_2
  L2_2 = A0_2.scale
  L1_2 = L1_2 * L2_2
  L3_2 = A0_2
  L2_2 = A0_2.set_pos
  L4_2 = {}
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.width
  L5_2 = L1_2 - L5_2
  L5_2 = L5_2 / 2
  L4_2.x = L5_2
  L4_2.y = 0
  L2_2(L3_2, L4_2)
end

L6_1.present = L8_1

function L8_1(A0_2)
  local L1_2
end

L6_1.add_boss = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L2_2 = A0_2
  L1_2 = A0_2.load_buildings
  L3_2 = A0_2.defs
  L1_2(L2_2, L3_2)
end

L6_1.do_load_buildings = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A2_2.type
  if L3_2 == "lvl" then
    L3_2 = L4_1.show
    L4_2 = {}
    L5_2 = TRSTR
    L6_2 = "exercise."
    L7_2 = A1_2
    L8_2 = ".name"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L5_2 = L5_2[L6_2]
    L4_2.caption = L5_2
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["timeportal.unlock_when_format"]
    L8_2 = A2_2.val
    L6_2.level = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.text = L5_2
    L3_2(L4_2)
  else
    L3_2 = A2_2.type
    if L3_2 == "unavailable" then
      L3_2 = L4_1.show
      L4_2 = {}
      L5_2 = TRSTR
      L6_2 = "exercise."
      L7_2 = A1_2
      L8_2 = ".name"
      L6_2 = L6_2 .. L7_2 .. L8_2
      L5_2 = L5_2[L6_2]
      L4_2.caption = L5_2
      L5_2 = TRSTR
      L5_2 = L5_2["exercise.unavailable"]
      L4_2.text = L5_2
      L3_2(L4_2)
    else
      L3_2 = A2_2.type
      if L3_2 == "no_chances" then
        L3_2 = L5_1
        L4_2 = A1_2
        L5_2 = A2_2.type
        L3_2 = L3_2(L4_2, L5_2)
        L5_2 = L3_2
        L4_2 = L3_2.show
        L4_2(L5_2)
      else
        L3_2 = A2_2.type
        if L3_2 == "day" then
          L3_2 = L5_1
          L4_2 = A1_2
          L5_2 = A2_2.type
          L3_2 = L3_2(L4_2, L5_2)
          L5_2 = L3_2
          L4_2 = L3_2.show
          L4_2(L5_2)
        end
      end
    end
  end
end

L6_1.show_locked_portal = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.get_stage_id
  L2_2 = L2_2(L3_2)
  L4_2 = A1_2
  L3_2 = A1_2.is_unlocked
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = A1_2.cause
    L3_2 = L3_2.type
    if L3_2 ~= "no_chances" then
      goto lbl_21
    end
  end
  L3_2 = A0_2.delegate
  L4_2 = L3_2
  L3_2 = L3_2.show_stage_select
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = A0_2
  L3_2 = A0_2.set_selected
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = true
  do return L3_2 end
  goto lbl_27
  ::lbl_21::
  L4_2 = A0_2
  L3_2 = A0_2.show_locked_portal
  L5_2 = L2_2
  L6_2 = A1_2.cause
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = false
  do return L3_2 end
  ::lbl_27::
end

L6_1.on_stage_selected = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = ipairs
  L2_2 = A0_2._buildings_list
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L7_2 = L5_2
    L6_2 = L5_2.update_visual
    L6_2(L7_2)
  end
end

L6_1.update_map = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L3_2 = A0_2
  L2_2 = A0_2.update_map
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.update_active_actions
  L2_2(L3_2)
end

L6_1.process_events = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L6_1.update = L8_1
return L6_1
