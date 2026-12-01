local L0_157949 = require, "utils.common"
local L0_157949, L1_157950 = L0_157949("utils.common"), "utils.common"
L1_157950 = require
local L1_157950, L2_157951 = L1_157950("model.isometric_tutorial.chest"), "model.isometric_tutorial.chest"
L2_157951 = require
L2_157951 = L2_157951("model.defs")
local L3_157952 = L0_157949.class, L1_157950
local L3_157952, L4_157953 = L3_157952(L1_157950), L1_157950

function L4_157953(A0_157954, A1_157955, A2_157956)
  local L3_157957
  L3_157957 = L2_157951.isometric_tutorial_map_config
  L3_157957 = L3_157957.by_id
  L3_157957 = L3_157957[A2_157956.island_id or 0]
  if L3_157957 and L3_157957.chests and L3_157957.chests.by_id[A2_157956.chest_id or 0] and L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards and L2_157951.isometric_tutorial_chest_rewards.by_id[L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards] then
    local L10_157964 = L3_157957.chests.by_id[A2_157956.chest_id or 0], L2_157951.isometric_tutorial_chest_rewards.by_id[L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards], L2_157951.isometric_tutorial_chest_rewards.by_id[L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards].rewards or {}, (L2_157951.isometric_tutorial_chest_rewards.by_id[L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards].rewards or {}).by_num[1], {
      id = A2_157956.art_def.id,
      size = {2, 1},
      origin = {-25, 75},
      type = "equipment_chest",
      animation = "equipment_chest",
      animation_scale = 0.2,
      ["animation_type"] = "_Armor",
      ["animation_scale"] = 0.3,
      ["animation_type"] = "_Sword"
    }, {-25, 75}, -25, 75
    local L11_157965 = L2_157951.isometric_tutorial_chest_rewards.by_id[L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards]
    repeat
      if (L2_157951.isometric_tutorial_chest_rewards.by_id[L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards].rewards or {}).by_num[1] and (L2_157951.isometric_tutorial_chest_rewards.by_id[L3_157957.chests.by_id[A2_157956.chest_id or 0].rewards].rewards or {}).by_num[1].id == 109 then
        break -- pseudo-goto
      end
    until true
    A2_157956.art_def = {
      id = A2_157956.art_def.id,
      size = {2, 1},
      origin = {-25, 75},
      type = "equipment_chest",
      animation = "equipment_chest",
      animation_scale = 0.2,
      ["animation_type"] = "_Armor",
      ["animation_scale"] = 0.3,
      ["animation_type"] = "_Sword"
    }
  end
  L10_157964 = L3_157952.baseclass
  L10_157964 = L10_157964._init
  L11_157965 = A0_157954
  local L6_157960 = A1_157955, A2_157956
  L10_157964(L11_157965, L6_157960, A2_157956)
  local L7_157961 = A2_157956
end

L3_157952._init = L4_157953
return L3_157952
