local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "map.building_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.message_box"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "alerts.mechanics_closed"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L6_1.arena = true
L6_1.dungeon = true
L6_1.enhance = true
L6_1.bosses_portal = true
L6_1.trial_portal = true
L6_1.timeportal = true
L6_1.headquarters = true
L6_1.market = true
L6_1.tower = true
L6_1.relic = true
L6_1.tournament = true
L6_1.spaceport = true
L6_1.assignments = true
L6_1.paragon = true
L6_1.bastion = true
L6_1.titans = true

function L7_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L5_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L5_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = "tap_gui"
  L3_2 = L2_1.show
  L4_2 = {}
  L4_2.caption = ""
  L5_2 = TRSTR
  L5_2 = L5_2.not_opend_info
  L4_2.text = L5_2
  L4_2.sound = L2_2
  return L3_2(L4_2)
end

L5_1.show_other_locked = L7_1

function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2.map
  if L1_2 then
    L1_2 = A0_2.map
    L2_2 = L1_2
    L1_2 = L1_2.block_building_click
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    if L1_2 then
      return
    end
  end
  L2_2 = A0_2
  L1_2 = A0_2.is_unlocked
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  if not L1_2 then
    L4_2 = A0_2._def
    L4_2 = L4_2.name
    L4_2 = L6_1[L4_2]
    if L4_2 then
      L4_2 = application
      L4_2 = L4_2.thread
      L5_2 = L4_2
      L4_2 = L4_2.AddThread
      
      function L6_2()
        local L0_3, L1_3, L2_3
        L0_3 = L4_1
        L1_3 = A0_2._def
        L1_3 = L1_3.name
        L2_3 = L3_2
        L0_3 = L0_3(L1_3, L2_3)
        L2_3 = L0_3
        L1_3 = L0_3.show
        L1_3(L2_3)
        L2_3 = L0_3
        L1_3 = L0_3.wait_close
        L1_3(L2_3)
      end
      
      L4_2(L5_2, L6_2)
    else
      L4_2 = A0_2.show_restrict_mb
      L5_2 = L2_2
      L6_2 = L3_2
      return L4_2(L5_2, L6_2)
    end
  end
  L4_2 = A0_2._def
  L4_2 = L4_2.on_click
  if L4_2 and L1_2 then
    L4_2 = load
    L5_2 = A0_2._def
    L5_2 = L5_2.on_click
    L4_2 = L4_2(L5_2)
    L4_2()
  end
end

L5_1.on_click = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = "tap_gui"
  if A0_2 == "playerlevel" and A1_2 then
    L3_2 = L2_1.show
    L4_2 = {}
    L4_2.caption = ""
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["stageselect.available_on_level"]
    L6_2.level = A1_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.text = L5_2
    L4_2.sound = L2_2
    return L3_2(L4_2)
  elseif A0_2 == "campaignchapter" and A1_2 then
    L3_2 = L2_1.show
    L4_2 = {}
    L4_2.caption = ""
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2.need_complete_chapter
    L8_2 = A1_2 - 1
    L6_2.chapter = L8_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.text = L5_2
    L4_2.sound = L2_2
    return L3_2(L4_2)
  elseif A0_2 == "campaignstage" and A1_2 then
    L3_2 = L3_1.stages
    L3_2 = L3_2.by_id
    L4_2 = A1_2 - 1
    L3_2 = L3_2[L4_2]
    L4_2 = L2_1.show
    L5_2 = {}
    L5_2.caption = ""
    L6_2 = L0_1.format
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2.need_complete_stage
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = L3_2.stage_num
    L10_2.idx = L11_2
    L11_2 = TRSTR
    L11_2 = L11_2["stageselect.name_format"]
    L12_2 = TRSTR
    L13_2 = "stage."
    L14_2 = L3_2.id
    L15_2 = ".name"
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2 = L12_2[L13_2]
    L10_2.name = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L7_2.name = L9_2
    L9_2 = L3_2.chapter_id
    L7_2.chapter = L9_2
    L9_2 = TRSTR
    L10_2 = "battle.hardness."
    L11_2 = L3_2.level
    L10_2 = L10_2 .. L11_2
    L9_2 = L9_2[L10_2]
    L7_2.complexity = L9_2
    L7_2[1] = L8_2
    L6_2 = L6_2(L7_2)
    L5_2.text = L6_2
    L5_2.sound = L2_2
    return L4_2(L5_2)
  else
    L3_2 = L5_1.show_other_locked
    L4_2 = A0_2
    L5_2 = A1_2
    return L3_2(L4_2, L5_2)
  end
end

L5_1.show_restrict_mb = L7_1
return L5_1
