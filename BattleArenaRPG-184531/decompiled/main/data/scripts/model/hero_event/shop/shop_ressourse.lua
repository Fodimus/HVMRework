local L0_153467 = require, "utils.common"
local L0_153467, L1_153468 = L0_153467("utils.common"), "utils.common"
L1_153468 = require
local L1_153468, L2_153469 = L1_153468("model.defs"), "model.defs"
L2_153469 = require
L2_153469 = L2_153469("model.hero_event.shop.shop_item")
local L3_153470 = L0_153467.class, L2_153469
local L3_153470, L4_153471 = L3_153470(L2_153469), L2_153469

function L4_153471(A0_153472)
  local L1_153473, L2_153474, L3_153475
  L1_153473 = L1_153468.hero_event_shop_slots
  L1_153473 = L1_153473.by_type
  L2_153474 = A0_153472.slot_type
  L1_153473 = L1_153473[L2_153474]
  if L1_153473 then
    L2_153474 = L1_153473.variants
    L2_153474 = L2_153474.by_id
    L3_153475 = A0_153472.variant_id
    L2_153474 = L2_153474[L3_153475]
    return L2_153474
  end
end

L3_153470.get_def = L4_153471
return L3_153470
