local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "window.chest.chest_info_base_modal"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L4_1.name = "islands_chest_info"

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.chest_types
  L2_2 = L2_2.by_type
  L2_2 = L2_2[A1_2]
  L3_2 = L4_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  A0_2.layout = "ui/islands/chest_info.layout"
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.pvp_arena
  L5_2 = L4_2
  L4_2 = L4_2.get_current_league_level
  L6_2 = L3_2
  L4_2, L5_2 = L4_2(L5_2, L6_2)
  A0_2.level = L5_2
  A0_2.league = L4_2
  A0_2.chest_type_name = A1_2
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2
end

L4_1.setup_window = L5_1
return L4_1
