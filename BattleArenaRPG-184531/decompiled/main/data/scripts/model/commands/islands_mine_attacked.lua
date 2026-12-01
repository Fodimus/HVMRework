local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "islands_mine_attacked"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1
L4_1.is_delayed = true
L5_1 = {}
L6_1 = {}
L6_1.type = "id"
L6_1.table = "islands_map"
L5_1.place_id = L6_1
L6_1 = {}
L6_1.type = "boolean"
L5_1.revenge = L6_1
L6_1 = {}
L6_1.type = "boolean"
L5_1.win = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.conquered = L6_1
L6_1 = {}
L6_1.type = "string"
L5_1.attacker_uid = L6_1
L6_1 = {}
L6_1.type = "table"
L5_1.attacker = L6_1
L6_1 = {}
L6_1.type = "number"
L5_1.attacked_at = L6_1
L6_1 = {}
L6_1.type = "number"
L6_1.optional = true
L5_1.locked_conquere_to = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.islands
  L3_2 = A0_2.args
  L3_2 = L3_2.place_id
  L2_2 = L2_2[L3_2]
  L4_2 = L2_2
  L3_2 = L2_2.get_state
  L5_2 = A0_2.args
  L5_2 = L5_2.attacked_at
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.islands_mining_state
  L4_2 = L4_2.active
  if L3_2 ~= L4_2 then
    L4_2 = log
    L4_2 = L4_2.error
    L5_2 = "mine not active at attack time"
    L4_2(L5_2)
    return
  end
  L5_2 = L2_2
  L4_2 = L2_2.is_the_same_work
  L6_2 = A0_2.args
  L6_2 = L6_2.attacked_at
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L4_2 = A0_2.args
    L4_2 = L4_2.win
    if L4_2 then
      L5_2 = L2_2
      L4_2 = L2_2.on_conquered
      L6_2 = A0_2.args
      L6_2 = L6_2.conquered
      L7_2 = A0_2.args
      L7_2 = L7_2.locked_conquere_to
      L4_2(L5_2, L6_2, L7_2)
    end
    L4_2 = A1_2.ds
    L4_2 = L4_2.islands_history
    L5_2 = L4_2
    L4_2 = L4_2.on_mine_attacked
    L6_2 = A0_2.args
    L4_2(L5_2, L6_2)
  else
    L4_2 = log
    L4_2 = L4_2.info
    L5_2 = "[islands_mine] skip conquered, attack at last"
    L4_2(L5_2)
  end
end

L4_1.execute_impl = L5_1
return L4_1
