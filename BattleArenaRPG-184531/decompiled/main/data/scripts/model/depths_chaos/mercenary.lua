local L0_144388 = require, "utils.common"
local L0_144388, L1_144389 = L0_144388("utils.common"), "utils.common"
L1_144389 = require
local L1_144389, L2_144390 = L1_144389("model.depths_chaos.user_unit"), "model.depths_chaos.user_unit"
L2_144390 = require
L2_144390 = L2_144390("model.constants")
local L3_144391 = L0_144388.class, L1_144389
local L3_144391, L4_144392 = L3_144391(L1_144389), L1_144389

function L4_144392(A0_144393)
  local L1_144394
  L1_144394 = {}
  L1_144394.id = A0_144393.id
  L1_144394.mercenary = true
  L1_144394.type = L2_144390.unit_type.mercenary
  L1_144394.is_used = A0_144393.used == 1
  L1_144394.hp_percent = A0_144393:get_hp_percent()
  L1_144394.mp_percent = A0_144393.mp_percent
  L1_144394.is_dead = A0_144393.is_dead == 1
  L1_144394.unit_type = L2_144390.unit_type.hero
  local L2_144395, L3_144396 = A0_144393.root.depths_chaos.path_unit_proto, A0_144393.root.depths_chaos, L1_144394
  L2_144395(L3_144396, L1_144394)
  local L4_144397 = L1_144394
  return L1_144394
end

L3_144391.dump = L4_144392

function L4_144392(A0_144398)
  local L1_144399
  A0_144398.level = 1
end

L3_144391.set_data = L4_144392
return L3_144391
