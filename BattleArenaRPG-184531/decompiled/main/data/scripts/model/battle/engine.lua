local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L1_1 = loadfile
L0_1.loadfile = L1_1
L1_1 = {}
L1_1.minX = 0
L1_1.maxX = 800
L1_1.minY = -120
L1_1.maxY = 120
L0_1.stage_rect = L1_1
L1_1 = L0_1.stage_rect
L2_1 = L0_1.stage_rect
L2_1 = L2_1.maxX
L3_1 = L0_1.stage_rect
L3_1 = L3_1.minX
L2_1 = L2_1 - L3_1
L1_1.width = L2_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2[1]
  L3_2 = A0_2[1]
  L2_2 = L2_2 - L3_2
  L3_2 = A1_2[2]
  L4_2 = A0_2[2]
  L3_2 = L3_2 - L4_2
  L4_2 = L2_2 * L2_2
  L5_2 = L3_2 * L3_2
  L4_2 = L4_2 + L5_2
  return L4_2
end

L0_1.calc_distance_sq = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = math
  L2_2 = L2_2.abs
  L3_2 = A1_2[1]
  L4_2 = A0_2[1]
  L3_2 = L3_2 - L4_2
  return L2_2(L3_2)
end

L0_1.calc_distance_linear = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 - L4_2
  L4_2 = A0_2[2]
  L5_2 = A1_2[2]
  L4_2 = L4_2 - L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L0_1.vec_sub = L1_1

function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 - L4_2
  A2_2[1] = L3_2
  L3_2 = A0_2[2]
  L4_2 = A1_2[2]
  L3_2 = L3_2 - L4_2
  A2_2[2] = L3_2
end

L0_1.vec_sub_x = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = {}
  L3_2 = A0_2[1]
  L3_2 = L3_2 * A1_2
  L4_2 = A0_2[2]
  L4_2 = L4_2 * A1_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L0_1.vec_mult = L1_1

function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = A0_2[1]
  L4_2 = A1_2[1]
  L3_2 = L3_2 * L4_2
  L4_2 = A0_2[2]
  L5_2 = A1_2[2]
  L4_2 = L4_2 * L5_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  return L2_2
end

L0_1.vec_comp_mult = L1_1

function L1_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = A0_2[1]
  L2_2 = A0_2[2]
  L3_2 = L1_2 * L1_2
  L4_2 = L2_2 * L2_2
  L3_2 = L3_2 + L4_2
  L3_2 = L3_2 ^ 0.5
  L3_2 = 1 / L3_2
  L4_2 = {}
  L5_2 = L1_2 * L3_2
  L6_2 = L2_2 * L3_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  return L4_2
end

L0_1.vec_normalize = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2
  L4_2 = ""
  if A1_2 == "hp" then
    if A0_2 then
    else
    end
    L5_2 = L4_2
    L6_2 = "#FF3321"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "mp" then
    L5_2 = L4_2
    L6_2 = "#FFF942"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "cure" then
    L5_2 = L4_2
    L6_2 = "#05e001"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "energy" then
    L5_2 = L4_2
    L6_2 = "#FFF942"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "kill" then
    L5_2 = L4_2
    L6_2 = "#FB8216"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "damage" then
    L5_2 = L4_2
    L6_2 = "#FFFFFF"
    L7_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2
  elseif A1_2 == "action" then
    L5_2 = "#FFFFFF"
    L6_2 = A2_2
    L4_2 = L5_2 .. L6_2
  elseif A1_2 == "buff" then
    L5_2 = "#9CDAFA"
    L6_2 = A2_2
    L4_2 = L5_2 .. L6_2
  elseif A1_2 == "bonus_hp" or A1_2 == "bonus_mp" then
    L5_2 = TRSTR
    L5_2 = L5_2.icon_bonus_atk
    L6_2 = L4_2
    L7_2 = "#ffe21d"
    L8_2 = A2_2
    L4_2 = L5_2 .. L6_2 .. L7_2 .. L8_2
  else
    L4_2 = A2_2
  end
  return L4_2
end

L0_1.format_unit_popup = L1_1

function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L4_2 = require
  L5_2 = "model.defs"
  L4_2 = L4_2(L5_2)
  L5_2 = require
  L6_2 = "model.constants"
  L5_2 = L5_2(L6_2)
  L6_2 = require
  L7_2 = "model.battle.buff"
  L6_2 = L6_2(L7_2)
  L7_2 = require
  L8_2 = "model.battle.unit"
  L7_2 = L7_2(L8_2)
  L8_2 = require
  L9_2 = "utils.common"
  L8_2 = L8_2(L9_2)
  L9_2 = {}
  L9_2.baseclass = A1_2
  L9_2[A2_2] = A3_2
  
  function L10_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = assert
    L3_3 = A0_3
    L4_3 = "original nil"
    L2_3(L3_3, L4_3)
    L2_3 = assert
    L3_3 = A1_3
    L4_3 = "new nil"
    L2_3(L3_3, L4_3)
    
    function L2_3(...)
      local L0_4, L1_4, L2_4
      L0_4 = A1_3
      L1_4 = A0_3
      L2_4 = ...
      return L0_4(L1_4, L2_4)
    end
    
    return L2_3
  end
  
  L9_2.override_method = L10_2
  L10_2 = L0_1
  L9_2.Engine = L10_2
  L9_2.common = L8_2
  L9_2.Defs = L4_2
  L9_2.Constants = L5_2
  L10_2 = log
  L9_2.log = L10_2
  L9_2.Unit = L7_2
  L9_2.Buff = L6_2
  L10_2 = math
  L9_2.math = L10_2
  L10_2 = assert
  L9_2.assert = L10_2
  L10_2 = ipairs
  L9_2.ipairs = L10_2
  L10_2 = pairs
  L9_2.pairs = L10_2
  L10_2 = table
  L9_2.table = L10_2
  L10_2 = print
  L9_2.print = L10_2
  L10_2 = TRSTR
  L9_2.TRSTR = L10_2
  L10_2 = require
  L9_2.require = L10_2
  L10_2 = L0_1.loadfile
  L11_2 = "gamedata/scripts/"
  L12_2 = A0_2
  L13_2 = ".lua"
  L11_2 = L11_2 .. L12_2 .. L13_2
  L12_2 = "bt"
  L13_2 = L9_2
  return L10_2(L11_2, L12_2, L13_2)
end

L0_1.load_script = L1_1
return L0_1
