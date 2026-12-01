local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.constants"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands.start_islands_battle"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L2_1
L3_1 = L3_1(L4_1)
L4_1 = {}
L5_1 = {}
L5_1.type = "table"
L4_1.heroes = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.history_id = L5_1
L5_1 = {}
L5_1.type = "number"
L4_1.place_id = L5_1
L3_1.arguments_def = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L2_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "start_islands_revenge_battle"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = A1_2.ds
  L2_2 = L2_2.islands
  L3_2 = A1_2.ds
  L3_2 = L3_2.islands_history
  L4_2 = A0_2.args
  L4_2 = L4_2.history_id
  L3_2 = L3_2[L4_2]
  L4_2 = L3_2.type
  L5_2 = L1_1.islands_record
  L5_2 = L5_2.looted
  if L4_2 ~= L5_2 then
    L5_2 = L1_1.islands_record
    L5_2 = L5_2.save
    if L4_2 ~= L5_2 then
      L5_2 = A0_2.throw
      L6_2 = "invalid history_record"
      L5_2(L6_2)
    end
  end
  L5_2 = L3_2.answered
  if L5_2 == 0 then
    L3_2.answered = 1
    L5_2 = L2_2.attack
    L6_2 = L3_2.user_uid
    L5_2.uid = L6_2
    L5_2 = L2_2.attack
    L6_2 = A1_2.exec_time
    L5_2.start_at = L6_2
    L5_2 = A1_2.ds
    L5_2 = L5_2.islands_heroes
    L6_2 = L5_2
    L5_2 = L5_2.clear_units
    L5_2(L6_2)
    L5_2 = L2_2.revenge
    L5_2.chest_taken = 0
    L5_2 = L2_2.revenge
    L5_2.current_wins = 0
    L5_2 = A0_2.args
    L5_2 = L5_2.teams_count
    if L5_2 then
      L5_2 = A0_2.args
      L5_2 = L5_2.teams_count
      if L5_2 ~= 0 then
        L5_2 = L2_2.revenge
        L6_2 = A0_2.args
        L6_2 = L6_2.teams_count
        L5_2.total_enemies = L6_2
      end
    end
  end
  L5_2 = L3_1.baseclass
  L5_2 = L5_2.execute_impl
  L6_2 = A0_2
  L7_2 = A1_2
  L5_2(L6_2, L7_2)
  L5_2 = L2_2.attack
  L6_2 = A0_2.args
  L6_2 = L6_2.place_id
  L5_2.place_id = L6_2
end

L3_1.execute_impl = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.on_attacked = L4_1
return L3_1
