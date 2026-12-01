local L0_138922, L6_138928 = require, "utils.common"
L0_138922 = L0_138922(L6_138928)
L6_138928 = require
local L6_138928, L2_138924 = L6_138928("model.commands.base"), "model.commands.base"
L2_138924 = require
local L2_138924, L3_138925 = L2_138924("model.titan"), "model.titan"
L3_138925 = require
L3_138925 = L3_138925("model.constants")
local L4_138926 = L0_138922.class, L6_138928
local L4_138926, L5_138927 = L4_138926(L6_138928), L6_138928
L5_138927 = {}
L5_138927.hero_id = {type = "number"}
L5_138927.slot_id = {type = "number"}
L5_138927.stars = {type = "boolean"}
L4_138926.arguments_def = L5_138927

function L5_138927(A0_138929, A1_138930)
  local L3_138931 = L4_138926.baseclass._init, A0_138929, "titan_max_update_item"
  local L4_138932 = A0_138929, "titan_max_update_item", A1_138930
  L3_138931(L4_138932, "titan_max_update_item", A1_138930)
  local L5_138933 = "titan_max_update_item"
end

L4_138926._init = L5_138927

function L5_138927(A0_138934, A1_138935)
  local L2_138936 = A1_138935.data_storage.get, A1_138935.data_storage, "user"
  local L5_138939 = A1_138935.data_storage, "user", "stats", "vip_level"
  L2_138936 = L2_138936(L5_138939, "user", "stats", "vip_level")
  L5_138939 = L3_138925.vip_level_to_enchant_max
  if L2_138936 < L5_138939 then
    L5_138939 = A0_138934.throw
    L5_138939("not enough VIP")
    local L4_138938 = "not enough VIP"
  end
  L5_138939 = A0_138934.args
  L5_138939 = L5_138939.hero_id
  L4_138938 = A0_138934.args
  L4_138938 = L4_138938.slot_id
  L2_138924.check_exist(A1_138935, L5_138939)
  local L6_138940 = A1_138935.ds.titans[L5_138939], A1_138935.ds.titans[L5_138939].get_curr_equip_id, A1_138935.ds.titans[L5_138939], L4_138938
  if not A1_138935.ds.titans[L5_138939]:get_curr_equip_id(L4_138938) then
  end
  if A0_138934.args.stars then
  else
    local L7_138941, L8_138942 = A1_138935.ds.titans[L5_138939]:get_curr_equip_id(L4_138938), A0_138934.update_level, A0_138934, A1_138935
    L8_138942(A0_138934, A1_138935)
    local L9_138943 = A0_138934
  end
end

L4_138926.execute_impl = L5_138927

function L5_138927(A0_138944, A1_138945)
  local L2_138946, L3_138947, L4_138948
  L2_138946 = A0_138944.args
  L2_138946 = L2_138946.hero_id
  L3_138947 = A0_138944.args
  L3_138947 = L3_138947.slot_id
  L4_138948 = A1_138945.ds
  L4_138948 = L4_138948.titans
  L4_138948 = L4_138948[L2_138946]
  local L5_138949 = L4_138948.get_equip_star, L4_138948, L3_138947
  L5_138949 = L5_138949(L4_138948, L3_138947)
  local L6_138950 = L4_138948.get_equip_max_star, L4_138948, L3_138947
  L6_138950 = L6_138950(L4_138948, L3_138947)
  if L5_138949 >= L6_138950 then
    local L7_138951 = A0_138944.throw, "should not do anything, is max"
    L7_138951("should not do anything, is max")
  end
  L7_138951 = require
  L7_138951 = L7_138951("utils.unit_utils")
  local L8_138952 = L7_138951.get_team_power, {
    L4_138948:dump()
  }
  L8_138952 = L8_138952({
    L4_138948:dump()
  })
  local L9_138953 = L4_138948.cacl_star_gems_price, L4_138948, L3_138947
  L9_138953 = L9_138953(L4_138948, L3_138947)
  A1_138945.ds.user:spend_gems(L9_138953, A0_138944)
  L4_138948:set_max_equip_star(L3_138947, L6_138950)
  local L10_138954 = L7_138951.get_team_power, {
    L4_138948:dump()
  }
  L10_138954 = L10_138954({
    L4_138948:dump()
  })
  local L11_138955, L12_138956 = A1_138945.ds.user.update_team_power, A1_138945.ds.user, L10_138954 - L8_138952
  L11_138955(L12_138956, L10_138954 - L8_138952)
  local L13_138957 = L10_138954 - L8_138952
end

L4_138926.update_stars = L5_138927

function L5_138927(A0_138958, A1_138959)
  local L2_138960, L3_138961, L4_138962
  L2_138960 = A0_138958.args
  L2_138960 = L2_138960.hero_id
  L3_138961 = A0_138958.args
  L3_138961 = L3_138961.slot_id
  L4_138962 = A1_138959.ds
  L4_138962 = L4_138962.titans
  L4_138962 = L4_138962[L2_138960]
  local L5_138963 = L4_138962.get_equip_level, L4_138962, L3_138961
  L5_138963 = L5_138963(L4_138962, L3_138961)
  local L6_138964 = L4_138962.get_equip_max_level, L4_138962, L3_138961
  L6_138964 = L6_138964(L4_138962, L3_138961)
  if L5_138963 >= L6_138964 then
    local L7_138965 = A0_138958.throw, "should not do anything, is max"
    L7_138965("should not do anything, is max")
  end
  L7_138965 = require
  L7_138965 = L7_138965("utils.unit_utils")
  local L8_138966 = L7_138965.get_team_power, {
    L4_138962:dump()
  }
  L8_138966 = L8_138966({
    L4_138962:dump()
  })
  local L9_138967 = L4_138962.cacl_level_gems_price, L4_138962, L3_138961
  L9_138967 = L9_138967(L4_138962, L3_138961)
  A1_138959.ds.user:spend_gems(L9_138967, A0_138958)
  L4_138962:set_max_equip_level(L3_138961, L6_138964)
  local L10_138968 = L7_138965.get_team_power, {
    L4_138962:dump()
  }
  L10_138968 = L10_138968({
    L4_138962:dump()
  })
  local L11_138969, L12_138970 = A1_138959.ds.user.update_team_power, A1_138959.ds.user, L10_138968 - L8_138966
  L11_138969(L12_138970, L10_138968 - L8_138966)
  local L13_138971 = L10_138968 - L8_138966
end

L4_138926.update_level = L5_138927
return L4_138926
