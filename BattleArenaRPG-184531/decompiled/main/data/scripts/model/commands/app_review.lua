local L0_127955, L5_127960 = require, "utils.common"
L0_127955 = L0_127955(L5_127960)
L5_127960 = require
local L5_127960, L2_127957 = L5_127960("model.commands.base"), "model.commands.base"
L2_127957 = require
L2_127957 = L2_127957("model.constants")
local L3_127958 = L0_127955.class, L5_127960
local L3_127958, L4_127959 = L3_127958(L5_127960), L5_127960
L4_127959 = {}
L4_127959.stars = {type = "int"}
L3_127958.arguments_def = L4_127959

function L4_127959(A0_127961, A1_127962)
  local L3_127963 = L3_127958.baseclass._init, A0_127961, "app_review"
  local L4_127964 = A0_127961, "app_review", A1_127962
  L3_127963(L4_127964, "app_review", A1_127962)
  local L5_127965 = "app_review"
end

L3_127958._init = L4_127959

function L4_127959(A0_127966, A1_127967)
  local L2_127968, L3_127969
  L2_127968 = A1_127967.ds
  L2_127968 = L2_127968.user
  L2_127968 = L2_127968.stats
  L3_127969 = A1_127967.ds
  L3_127969 = L3_127969.user
  L3_127969 = L3_127969.stats
  L3_127969 = L3_127969.ingame_review_number
  L3_127969 = L3_127969 + 1
  L2_127968.ingame_review_number = L3_127969
  L2_127968 = A1_127967.ds
  L2_127968 = L2_127968.user
  L2_127968 = L2_127968.stats
  L3_127969 = A0_127966.args
  L3_127969 = L3_127969.stars
  L2_127968.review_stars = L3_127969
  L2_127968 = A0_127966.args
  L2_127968 = L2_127968.stars
  L3_127969 = L2_127957.stars_for_real_review
  if L2_127968 >= L3_127969 then
    L2_127968 = A1_127967.ds
    L2_127968 = L2_127968.user
    L2_127968 = L2_127968.stats
    L3_127969 = A1_127967.exec_time
    L2_127968.review_at = L3_127969
  end
end

L3_127958.execute_impl = L4_127959
return L3_127958
