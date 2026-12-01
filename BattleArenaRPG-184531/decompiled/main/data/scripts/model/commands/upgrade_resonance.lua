local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.hero"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = L1_1
L4_1 = L4_1(L5_1)
L5_1 = {}
L6_1 = {}
L6_1.type = "id"
L6_1.table = "units"
L5_1.hero_id = L6_1
L4_1.arguments_def = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L4_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "upgrade_resonance"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = L2_1.units
  L3_2 = L3_2.by_id
  L3_2 = L3_2[L2_2]
  L4_2 = L3_1.check_hero_exist
  L5_2 = A1_2
  L6_2 = L2_2
  L4_2(L5_2, L6_2)
  L4_2 = A0_2.assert
  L5_2 = L3_2.resonance_effect
  L6_2 = "resonance is not assigned to hero"
  L4_2(L5_2, L6_2)
  L4_2 = A1_2.ds
  L4_2 = L4_2.heroes
  L4_2 = L4_2[L2_2]
  L5_2 = L4_2.resonance_level
  if not L5_2 then
    L5_2 = 0
  end
  L6_2 = L5_2 + 1
  L7_2 = A0_2.assert
  L8_2 = L2_1.resonance_levels
  L8_2 = L8_2.by_level
  L8_2 = L8_2[L6_2]
  L9_2 = "resonance is at maximum level"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.assert
  L9_2 = L4_2.stars
  L10_2 = L7_2.level
  L9_2 = L9_2 >= L10_2
  L10_2 = "hero evolution is too low for resonance level"
  L8_2(L9_2, L10_2)
  L8_2 = A0_2.assert
  L9_2 = A1_2.ds
  L9_2 = L9_2.user
  L9_2 = L9_2.resources
  L9_2 = L9_2.relic_socket_coins
  L10_2 = L7_2.catalyst_cost
  L9_2 = L9_2 >= L10_2
  L10_2 = "need more relic_socket_coins"
  L8_2(L9_2, L10_2)
  L8_2 = A1_2.ds
  L8_2 = L8_2.user
  L9_2 = L8_2
  L8_2 = L8_2.spend_relic_socket_coins
  L10_2 = L7_2.catalyst_cost
  L11_2 = A0_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = A1_2.data_storage
  L9_2 = L8_2
  L8_2 = L8_2.set
  L10_2 = "heroes"
  L11_2 = L2_2
  L12_2 = "resonance_level"
  L13_2 = L6_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  L8_2 = {}
  L8_2.relic_socket_coins = true
  A0_2.dnt_show_spent = L8_2
  L9_2 = A0_2
  L8_2 = A0_2.emmit_stat_event
  L10_2 = "hero_upgrade"
  L11_2 = {}
  L12_2 = "upgrade_resonance"
  L11_2.item = L2_2
  L11_2.count = L6_2
  L13_2 = L7_2.catalyst_cost
  L11_2.value = L13_2
  L11_2[1] = L12_2
  L8_2(L9_2, L10_2, L11_2)
end

L4_1.execute_impl = L5_1
return L4_1
