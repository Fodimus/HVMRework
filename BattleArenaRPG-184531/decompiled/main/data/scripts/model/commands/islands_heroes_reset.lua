local L0_132553 = require, "utils.common"
local L0_132553, L1_132554 = L0_132553("utils.common"), "utils.common"
L1_132554 = require
local L1_132554, L2_132555 = L1_132554("model.commands.base"), "model.commands.base"
L2_132555 = require
local L2_132555, L3_132556 = L2_132555("model.defs"), "model.defs"
L3_132556 = require
L3_132556 = L3_132556("model.constants")
local L4_132557 = L0_132553.class, L1_132554
local L4_132557, L5_132558 = L4_132557(L1_132554), L1_132554
L5_132558 = {}
L4_132557.arguments_def = L5_132558

function L5_132558(A0_132559, A1_132560)
  local L3_132561 = L4_132557.baseclass._init, A0_132559, "islands_heroes_reset"
  local L4_132562 = A0_132559, "islands_heroes_reset", A1_132560
  L3_132561(L4_132562, "islands_heroes_reset", A1_132560)
  local L5_132563 = "islands_heroes_reset"
end

L4_132557._init = L5_132558

function L5_132558(A0_132564, A1_132565)
  local L2_132566
  L2_132566 = L2_132555.islands_settings
  L2_132566 = L2_132566.heroes_reset_cost
  local L5_132569 = A1_132565.ds.user.spend_gems, A1_132565.ds.user, L2_132566, A0_132564
  L5_132569(A1_132565.ds.user, L2_132566, A0_132564)
  local L6_132570 = A1_132565.ds.user
  L5_132569 = L3_132556.currency
  L5_132569 = L5_132569.gems
  A0_132564.currency = L5_132569
  A0_132564.spent_currency = L2_132566
  L5_132569 = A1_132565.ds
  L5_132569 = L5_132569.islands_heroes
  L6_132570 = L5_132569
  L5_132569 = L5_132569.clear_units
  L5_132569(L6_132570)
end

L4_132557.execute_impl = L5_132558
return L4_132557
