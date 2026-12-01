local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.battle"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L2_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = A0_2.model
  L1_2 = L1_2.wave_def
  if L1_2 then
    L1_2 = {}
    L2_2 = A0_2.model
    L2_2 = L2_2.battle_def
    L2_2 = L2_2.boss_id
    L3_2 = A0_2.model
    L3_2 = L3_2.battle_def
    L3_2 = L3_2.level
    L4_2 = L3_1.instance
    L4_2 = L4_2.model
    L4_2 = L4_2.bosses
    L4_2 = L4_2[L2_2]
    L4_2 = L4_2.chapter
    L5_2 = ipairs
    L6_2 = L1_1.stages
    L6_2 = L6_2.by_chapter_id
    L6_2 = L6_2[L4_2]
    L5_2, L6_2, L7_2 = L5_2(L6_2)
    for L8_2, L9_2 in L5_2, L6_2, L7_2 do
      L10_2 = L1_1.battles
      L10_2 = L10_2.by_id
      L11_2 = L9_2.stage_group
      L10_2 = L10_2[L11_2]
      L11_2 = L10_2.waves
      L11_2 = L11_2[1]
      L11_2 = L11_2.bg
      L1_2[L8_2] = L11_2
    end
    L5_2 = math
    L5_2 = L5_2.fmod
    L6_2 = L3_2
    L7_2 = #L1_2
    L5_2 = L5_2(L6_2, L7_2)
    L5_2 = L5_2 + 1
    L6_2 = A0_2.background
    L7_2 = L6_2
    L6_2 = L6_2.Load
    L8_2 = application
    L8_2 = L8_2.background_file
    L9_2 = "gamedata/art/backgrounds/"
    L10_2 = L1_2[L5_2]
    L9_2 = L9_2 .. L10_2
    L8_2 = L8_2(L9_2)
    L9_2 = application
    L9_2 = L9_2.resources
    L6_2(L7_2, L8_2, L9_2)
  end
end

L4_1.load_background = L5_1
return L4_1
