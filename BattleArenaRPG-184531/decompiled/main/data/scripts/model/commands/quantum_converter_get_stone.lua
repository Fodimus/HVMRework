local L0_133915 = require, "utils.common"
local L0_133915, L1_133916 = L0_133915("utils.common"), "utils.common"
L1_133916 = require
local L1_133916, L2_133917 = L1_133916("model.commands.base"), "model.commands.base"
L2_133917 = require
local L2_133917, L3_133918 = L2_133917("model.defs"), "model.defs"
L3_133918 = require
L3_133918 = L3_133918("model.constants")
local L4_133919 = L0_133915.class, L1_133916
local L4_133919, L5_133920 = L4_133919(L1_133916), L1_133916
L5_133920 = {}
L4_133919.arguments_def = L5_133920

function L5_133920(A0_133921, A1_133922)
  local L3_133923 = L4_133919.baseclass._init, A0_133921, "quantum_converter_get_stone"
  local L4_133924 = A0_133921, "quantum_converter_get_stone", A1_133922
  L3_133923(L4_133924, "quantum_converter_get_stone", A1_133922)
  local L5_133925 = "quantum_converter_get_stone"
end

L4_133919._init = L5_133920

function L5_133920(A0_133926, A1_133927)
  local L2_133928 = A1_133927.ds.actions.quantum_converter.get_info, A1_133927.ds.actions.quantum_converter, A1_133927.exec_time
  L2_133928 = L2_133928(A1_133927.ds.actions.quantum_converter, A1_133927.exec_time)
  if not L2_133928.active then
    A0_133926.throw("action not active")
  end
  if not A1_133927.ds.actions.quantum_converter:need_give_stone(A1_133927.exec_time) then
    A0_133926.throw("stone has already been taken")
  end
  A1_133927.ds.actions.quantum_converter.get_stone_at = L2_133928.start_at
  local L3_133929, L4_133930 = A1_133927.ds.user.add_converter_stone, A1_133927.ds.user, L2_133917.action_settings
  local L5_133931 = L2_133917.action_settings.quantum_converter_stone_gift, A0_133926
  L3_133929(L4_133930, L5_133931, A0_133926)
  local L6_133932 = A0_133926
end

L4_133919.execute_impl = L5_133920
return L4_133919
