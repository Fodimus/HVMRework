local L0_136918, L7_136925 = require, "utils.common"
L0_136918 = L0_136918(L7_136925)
L7_136925 = require
local L7_136925, L2_136920 = L7_136925("model.commands.base"), "model.commands.base"
L2_136920 = require
local L2_136920, L3_136921 = L2_136920("model.defs"), "model.defs"
L3_136921 = require
local L3_136921, L4_136922 = L3_136921("model.hero"), "model.hero"
L4_136922 = require
L4_136922 = L4_136922("model.constants")
local L5_136923 = L0_136918.class, L7_136925
local L5_136923, L6_136924 = L5_136923(L7_136925), L7_136925

function L6_136924(A0_136926, A1_136927)
  local L3_136928 = L5_136923.baseclass._init, A0_136926, "skin_unlock"
  local L4_136929 = A0_136926, "skin_unlock", A1_136927
  L3_136928(L4_136929, "skin_unlock", A1_136927)
  local L5_136930 = "skin_unlock"
end

L5_136923._init = L6_136924
L6_136924 = {}
L6_136924.hero_id = {type = "number"}
L6_136924.skin_id = {type = "number"}
L5_136923.arguments_def = L6_136924

function L6_136924(A0_136931, A1_136932)
  local L2_136933, L3_136934
  L2_136933 = A0_136931.args
  local L2_136933, L4_136935 = L2_136933.hero_id, nil
  L3_136934 = A0_136931.args
  L3_136934 = L3_136934.skin_id
  L4_136935 = L3_136921.check_hero_exist
  L4_136935(A1_136932, L2_136933)
  L4_136935 = L2_136920.skins
  L4_136935 = L4_136935.by_id
  L4_136935 = L4_136935[L3_136934]
  if not L4_136935 then
    A0_136931.throw("skin def not exist")
  end
  if L4_136935.type ~= L4_136922.skin_types.rare then
    local L5_136936 = A0_136931.throw, "unlock avail only for rare skin"
    L5_136936("unlock avail only for rare skin")
  end
  L5_136936 = L2_136920.skin_unlocks
  L5_136936 = L5_136936.by_id
  L5_136936 = L5_136936[L3_136934]
  if not L5_136936 then
    A0_136931.throw("unlock def not exist")
  end
  if L4_136935.hero_id ~= L2_136933 then
    A0_136931.throw("skin belong to another hero")
  end
  A1_136932.ds.user:spend_currency(L5_136936.currency, L5_136936.price, A0_136931)
  A0_136931.spent_resources = {}
  A0_136931.spent_resources[L4_136922.currency[L5_136936.currency]] = L5_136936.price
  local L6_136937, L7_136938 = A0_136931.add_item, A0_136931, A1_136932
  local L8_136939 = A1_136932, {
    type = L4_136922.reward_type.skin
  }
  local L10_136941 = {
    type = L4_136922.reward_type.skin
  }
  L10_136941.id = L3_136934
  L10_136941.amount = 1
  L6_136937(L7_136938, L8_136939, L10_136941)
end

L5_136923.execute_impl = L6_136924
return L5_136923
