local L0_133933 = require, "utils.common"
local L0_133933, L1_133934 = L0_133933("utils.common"), "utils.common"
L1_133934 = require
local L1_133934, L2_133935 = L1_133934("model.commands.base"), "model.commands.base"
L2_133935 = require
L2_133935 = L2_133935("model.defs")
local L3_133936 = L0_133933.class, L1_133934
local L3_133936, L4_133937 = L3_133936(L1_133934), L1_133934
L4_133937 = {}
L3_133936.arguments_def = L4_133937

function L4_133937(A0_133938, A1_133939)
  local L3_133940 = L3_133936.baseclass._init, A0_133938, "quantum_converter_replace"
  local L4_133941 = A0_133938, "quantum_converter_replace", A1_133939
  L3_133940(L4_133941, "quantum_converter_replace", A1_133939)
  local L5_133942 = "quantum_converter_replace"
end

L3_133936._init = L4_133937

function L4_133937(A0_133943, A1_133944)
  local L2_133945
  L2_133945 = A1_133944.exec_time
  local L3_133946 = A1_133944.ds.actions.get, A1_133944.ds.actions, "quantum_converter"
  L3_133946 = L3_133946(A1_133944.ds.actions, "quantum_converter", L2_133945)
  if not L3_133946.active then
    local L4_133947 = A0_133943.throw, "action not active"
    L4_133947("action not active")
    local L5_133948 = "action not active"
  end
  L4_133947 = A1_133944.ds
  L4_133947 = L4_133947.quantum_converter
  L5_133948 = L4_133947.hero_info
  L5_133948 = L5_133948.changes
  if L5_133948 < 0 then
    A0_133943.throw("can not generate nagative")
  end
  local L6_133949 = math.min, L4_133947.state
  local L7_133950 = L4_133947.state.replace_count + 1, L2_133935.quantum_converter_prices
  L6_133949 = L6_133949(L7_133950, #L2_133935.quantum_converter_prices.by_level)
  L7_133950 = L2_133935.quantum_converter_prices
  L7_133950 = L7_133950.by_level
  L7_133950 = L7_133950[L6_133949]
  L7_133950 = L7_133950.gems
  L7_133950 = L5_133948 * L7_133950
  if L7_133950 > A1_133944.ds.user.resources.gems then
    A0_133943.throw("need more gems")
  end
  if not L4_133947:replace_reward(A1_133944, L2_133945) then
    A0_133943.throw("cant change reward hero")
  end
  local L8_133951, L9_133952 = A1_133944.ds.user.spend_gems, A1_133944.ds.user, L7_133950
  local L10_133953 = L7_133950, A0_133943
  L8_133951(L9_133952, L10_133953, A0_133943)
  local L11_133954 = A0_133943
end

L3_133936.execute_impl = L4_133937
return L3_133936
