local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.guild_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.random"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "integer"
L6_1.opponent_id = L7_1
L7_1 = {}
L7_1.type = "integer"
L6_1.expedition_id = L7_1
L7_1 = {}
L7_1.type = "boolean"
L6_1.lock = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "lock_guild_expedition_zone"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
end

L5_1.execute_user_world = L6_1

function L6_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = A2_2.model
  L3_2 = L3_2.expedition
  L3_2 = L3_2.info
  L3_2 = L3_2.last_id
  L4_2 = A0_2.args
  L4_2 = L4_2.expedition_id
  if L3_2 ~= L4_2 then
    L3_2 = A0_2.throw
    L4_2 = "invalid expedition id"
    L3_2(L4_2)
  end
  L3_2 = A0_2.args
  L3_2 = L3_2.lock
  if L3_2 then
    L3_2 = A2_2.model
    L3_2 = L3_2.expedition_map
    L4_2 = L3_2
    L3_2 = L3_2.check_state
    L5_2 = A0_2.args
    L5_2 = L5_2.opponent_id
    L6_2 = L3_1.hex_state
    L6_2 = L6_2.not_conquered
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if not L3_2 then
      L3_2 = A0_2.throw
      L4_2 = "opponent is already conquered"
      L3_2(L4_2)
    end
    L3_2 = A2_2.model
    L3_2 = L3_2.expedition_map
    L4_2 = L3_2
    L3_2 = L3_2.opponent_available
    L5_2 = A0_2.args
    L5_2 = L5_2.opponent_id
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = A0_2.throw
      L4_2 = "opponent is not available"
      L3_2(L4_2)
    end
    L3_2 = A2_2.ds
    L3_2 = L3_2.expedition_map
    L4_2 = L3_2
    L3_2 = L3_2.lock
    L5_2 = A0_2.args
    L5_2 = L5_2.opponent_id
    L6_2 = A1_2.user_id
    L7_2 = A1_2.exec_time
    L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
    if not L3_2 then
      L3_2 = error
      L4_2 = {}
      L4_2.code = "expected"
      L4_2.text = "zone already locked"
      L3_2(L4_2)
    end
  else
    L3_2 = A2_2.ds
    L3_2 = L3_2.expedition_map
    L4_2 = L3_2
    L3_2 = L3_2.unlock
    L5_2 = A0_2.args
    L5_2 = L5_2.opponent_id
    L6_2 = A1_2.user_id
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if not L3_2 then
      L3_2 = A0_2.throw
      L4_2 = "failed zone unlock"
      L3_2(L4_2)
    end
  end
end

L5_1.execute_guild_world = L6_1
return L5_1
