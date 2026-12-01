local L0_134072 = require, "utils.common"
local L0_134072, L1_134073 = L0_134072("utils.common"), "utils.common"
L1_134073 = require
L1_134073 = L1_134073("model.commands.base")
local L2_134074 = L0_134072.class, L1_134073
local L2_134074, L3_134075 = L2_134074(L1_134073), L1_134073

function L3_134075(A0_134076, A1_134077)
  local L3_134078 = L2_134074.baseclass._init, A0_134076, "refresh_bingo_board"
  local L4_134079 = A0_134076, "refresh_bingo_board", A1_134077
  L3_134078(L4_134079, "refresh_bingo_board", A1_134077)
  local L5_134080 = "refresh_bingo_board"
end

L2_134074._init = L3_134075
L3_134075 = {}
L2_134074.arguments_def = L3_134075

function L3_134075(A0_134081, A1_134082)
  local L2_134083
  L2_134083 = A1_134082.ds
  L2_134083 = L2_134083.actions
  L2_134083 = L2_134083.bingo_titans
  if L2_134083:is_active(A1_134082.exec_time) then
    local L3_134084, L4_134085 = L2_134083.board_refresh, L2_134083, A1_134082
    L3_134084(L4_134085, A1_134082)
    local L5_134086 = A1_134082
  end
end

L2_134074.execute_impl = L3_134075
return L2_134074
