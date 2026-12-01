local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "string"
L4_1.line = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.stage = L5_1
L5_1 = {}
L5_1.type = "table"
L4_1.progress = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "isometric_tutorial_complete"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.tutorial
  L2_2 = L2_2.intro
  if 100 <= L2_2 then
    L2_2 = log
    L2_2 = L2_2.error
    L3_2 = "isometric tutorial completed"
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.args
  L2_2 = L2_2.stage
  if 0 < L2_2 then
    L2_2 = A1_2.ds
    L2_2 = L2_2.user
    L2_2 = L2_2.tutorial
    L3_2 = A0_2.args
    L3_2 = L3_2.line
    L2_2 = L2_2[L3_2]
    L3_2 = A1_2.ds
    L3_2 = L3_2.user
    L3_2 = L3_2.tutorial
    L4_2 = A0_2.args
    L4_2 = L4_2.line
    L5_2 = A0_2.args
    L5_2 = L5_2.stage
    L3_2[L4_2] = L5_2
    L4_2 = A1_2
    L3_2 = A1_2.emmit_event
    L5_2 = {}
    L5_2.name = "tutorial_complete"
    L6_2 = A0_2.args
    L6_2 = L6_2.line
    L5_2.line = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.args
    L3_2 = L3_2.stage
    if L3_2 == 100 then
      L3_2 = A1_2.ds
      L3_2 = L3_2.isometric_tutorial
      L4_2 = L3_2
      L3_2 = L3_2.clear
      L3_2(L4_2)
      L3_2 = A1_2.ds
      L3_2 = L3_2.isometric_quests
      L5_2 = L3_2
      L4_2 = L3_2.is_active
      L4_2 = L4_2(L5_2)
      if not L4_2 then
        L5_2 = L3_2
        L4_2 = L3_2.start
        L6_2 = A1_2
        L4_2(L5_2, L6_2)
      end
      return
    elseif L2_2 == 0 then
      L4_2 = A0_2
      L3_2 = A0_2.path_user_world
      L5_2 = A1_2
      L3_2(L4_2, L5_2)
    end
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.isometric_tutorial
  L3_2 = L2_2
  L2_2 = L2_2.save_battle_state
  L4_2 = A1_2
  L5_2 = A0_2.args
  L5_2 = L5_2.progress
  L6_2 = A0_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
end

L3_1.execute_impl = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.stages
  L3_2 = L2_2
  L2_2 = L2_2.clear
  L2_2(L3_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.inventory
  L3_2 = {}
  L4_2 = pairs
  L5_2 = L2_2.items
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = table
    L9_2 = L9_2.insert
    L10_2 = L3_2
    L11_2 = {}
    L12_2 = tonumber
    L13_2 = L7_2
    L12_2 = L12_2(L13_2)
    L11_2.id = L12_2
    L11_2.c = L8_2
    L9_2(L10_2, L11_2)
  end
  L4_2 = ipairs
  L5_2 = L3_2
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L10_2 = L2_2
    L9_2 = L2_2.subtract_item
    L11_2 = L8_2.id
    L12_2 = L8_2.c
    L9_2(L10_2, L11_2, L12_2)
  end
  L4_2 = ipairs
  L5_2 = L2_1.initial_world_heroes
  L5_2 = L5_2.by_no_sorted
  L4_2, L5_2, L6_2 = L4_2(L5_2)
  for L7_2, L8_2 in L4_2, L5_2, L6_2 do
    L9_2 = A1_2.ds
    L9_2 = L9_2.heroes
    L10_2 = L8_2.id
    L9_2 = L9_2[L10_2]
    L10_2 = L2_1.settings
    L10_2 = L10_2.isometric_tutorial_hero_level
    L11_2 = L8_2.no
    L10_2 = L10_2[L11_2]
    if L10_2 and 0 < L10_2 then
      L9_2.level = L10_2
    end
  end
  L4_2 = A1_2.ds
  L4_2 = L4_2.user
  L4_2 = L4_2.stats
  L5_2 = L2_1.settings
  L5_2 = L5_2.isometric_tutorial
  L4_2.isometric_tutorial = L5_2
end

L3_1.path_user_world = L4_1
return L3_1
