local L0_153118, L4_153122 = require, "utils.common"
L0_153118 = L0_153118(L4_153122)
L4_153122 = require
local L4_153122, L2_153120 = L4_153122("utils.unit_utils"), "utils.unit_utils"
L2_153120 = require
L2_153120 = L2_153120("model.constants")
local L3_153121 = L0_153118.class()

function L3_153121.get_hp_percent(A0_153123)
  local L1_153124, L2_153125
  L1_153124 = A0_153123.is_dead
  if L1_153124 == 0 then
    L2_153125 = A0_153123.hp_percent
    if L2_153125 ~= 0 then
      L2_153125 = A0_153123.hp_percent
      return L2_153125
    else
      L2_153125 = 100
      return L2_153125
    end
  else
    L2_153125 = 0
    return L2_153125
  end
end

function L3_153121.dump(A0_153126)
  local L1_153127 = L1_153119.get_unit_model, A0_153126.root
  L1_153127 = L1_153127(A0_153126.root, A0_153126.id)
  local L2_153128 = L1_153127:dump()
  A0_153126.root.actions.hero_event:path_unit_proto(L2_153128)
  local L5_153131 = A0_153126.root.actions.hero_event.path_unit_proto
  L5_153131 = A0_153126.get_hp_percent
  local L5_153131, L4_153130 = L5_153131(A0_153126), A0_153126
  L2_153128.hp_percent = L5_153131
  L5_153131 = A0_153126.mp_percent
  L2_153128.mp_percent = L5_153131
  L5_153131 = A0_153126.is_dead
  L5_153131 = L5_153131 == 1
  L2_153128.is_dead = L5_153131
  L5_153131 = A0_153126.used
  L5_153131 = L5_153131 == 1
  L2_153128.is_used = L5_153131
  L5_153131 = A0_153126.def
  L5_153131 = L5_153131.unit_type
  L2_153128.unit_type = L5_153131
  return L2_153128
end

function L3_153121.save_state(A0_153132, A1_153133)
  if A1_153133.is_dead then
    A0_153132.hp_percent = 0
    A0_153132.mp_percent = 0
    A0_153132.is_dead = 1
    A0_153132:set_unused()
  else
    A0_153132.hp_percent = A1_153133.hp_percent or 100
    A0_153132.mp_percent = A1_153133.mp_percent or 0
    A0_153132.is_dead = 0
    if A1_153133.unused then
      A0_153132:set_unused()
      local L3_153134 = A0_153132.set_unused
    end
  end
end

function L3_153121.do_health(A0_153135, A1_153136)
  local L2_153137, L3_153138 = A0_153135:dump(), A0_153135
  L3_153138 = L2_153137.is_dead
  if not L3_153138 then
    L3_153138 = L2_153137.hp_percent
    L3_153138 = L3_153138 + A1_153136
    if 0 < A1_153136 then
      A0_153135.hp_percent = math.min(L3_153138, 100)
    else
      local L4_153139 = math.max, L3_153138
      local L5_153140 = L3_153138, 1
      local L4_153139, L6_153141 = L4_153139(L5_153140, 1), 1
      A0_153135.hp_percent = L4_153139
    end
  end
end

function L3_153121.do_energy(A0_153142, A1_153143)
  local L2_153144, L3_153145 = A0_153142:dump(), A0_153142
  L3_153145 = L2_153144.is_dead
  if not L3_153145 then
    L3_153145 = L2_153144.mp_percent
    L3_153145 = L3_153145 + A1_153143
    if 0 < A1_153143 then
      A0_153142.mp_percent = math.min(L3_153145, 100)
    else
      local L4_153146 = math.max, L3_153145
      local L5_153147 = L3_153145, 0
      local L4_153146, L6_153148 = L4_153146(L5_153147, 0), 0
      A0_153142.mp_percent = L4_153146
    end
  end
end

function L3_153121.do_reborn(A0_153149)
  local L1_153150
  A0_153149.hp_percent = 100
  A0_153149.mp_percent = 0
  A0_153149.is_dead = 0
end

function L3_153121.set_used(A0_153151)
  local L1_153152
  A0_153151.used = 1
end

function L3_153121.set_unused(A0_153153)
  local L1_153154
  A0_153153.used = 0
end

return L3_153121
