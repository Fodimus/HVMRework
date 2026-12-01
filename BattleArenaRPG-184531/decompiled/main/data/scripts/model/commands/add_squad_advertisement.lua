local L0_127919, L5_127924 = require, "utils.common"
L0_127919 = L0_127919(L5_127924)
L5_127924 = require
local L5_127924, L2_127921 = L5_127924("model.commands.base"), "model.commands.base"
L2_127921 = require
L2_127921 = L2_127921("model.defs")
local L3_127922 = L0_127919.class, L5_127924
local L3_127922, L4_127923 = L3_127922(L5_127924), L5_127924
L4_127923 = {}
L4_127923.tags = {type = "table"}
L3_127922.arguments_def = L4_127923

function L4_127923(A0_127925, A1_127926)
  local L3_127927 = L3_127922.baseclass._init, A0_127925, "add_squad_advertisement"
  local L4_127928 = A0_127925, "add_squad_advertisement", A1_127926
  L3_127927(L4_127928, "add_squad_advertisement", A1_127926)
  local L5_127929 = "add_squad_advertisement"
end

L3_127922._init = L4_127923

function L4_127923(A0_127930, A1_127931)
  local L2_127932, L3_127933, L4_127934, L5_127935
  L2_127932 = A1_127931.exec_time
  L3_127933 = L2_127921.advertisement_settings
  L4_127934 = L3_127933.period
  L5_127935 = A1_127931.ds
  L5_127935 = L5_127935.user
  L5_127935 = L5_127935.stats
  L5_127935 = L5_127935.last_advertisement_create_at
  if L2_127932 < L5_127935 + L4_127934 then
    local L6_127936 = A0_127930.throw, "not ready"
    L6_127936("not ready")
    local L7_127937 = "not ready"
  end
  L6_127936 = A1_127931.ds
  L6_127936 = L6_127936.user
  L6_127936 = L6_127936.resources
  L6_127936 = L6_127936.gems
  L7_127937 = L3_127933.price
  if L6_127936 < L7_127937 then
    A0_127930.throw("need more gems")
  end
  A1_127931.ds.user.stats.last_advertisement_create_at = L2_127932
  local L8_127938, L9_127939 = A1_127931.ds.user.spend_gems, A1_127931.ds.user, L7_127937
  local L10_127940 = L7_127937, A0_127930
  L8_127938(L9_127939, L10_127940, A0_127930)
  local L11_127941 = A0_127930
end

L3_127922.execute_impl = L4_127923
return L3_127922
