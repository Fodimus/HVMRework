local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.hero_equip_class"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.hero"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.defs"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.constants"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L1_1
L6_1 = L6_1(L7_1)
L7_1 = {}
L8_1 = {}
L8_1.type = "number"
L7_1.hero_id = L8_1
L6_1.arguments_def = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L6_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "promote_hero"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L6_1._init = L7_1

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  L2_2 = A0_2.args
  L2_2 = L2_2.hero_id
  L3_2 = L3_1.check_hero_exist
  L4_2 = A1_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.heroes
  L3_2 = L3_2[L2_2]
  L4_2 = L3_2.rank
  L5_2 = L5_1.max_promote_level
  if L4_2 >= L5_2 then
    L4_2 = A0_2.throw
    L5_2 = "should not do anything as hero has enhanced to the top level"
    L4_2(L5_2)
  end
  L5_2 = L3_2
  L4_2 = L3_2.all_equip_collected
  L4_2 = L4_2(L5_2)
  if L4_2 == false then
    L5_2 = A0_2.throw
    L6_2 = "should not do anything as hero has empty equipment slots"
    L5_2(L6_2)
  end
  L5_2 = {}
  A0_2.dust = L5_2
  L5_2 = 0
  L6_2 = 0
  L7_2 = 0
  L8_2 = L4_1.items
  L8_2 = L8_2.by_id
  L9_2 = L5_1.primal_essence_id
  L8_2 = L8_2[L9_2]
  L8_2 = L8_2.enhance_value
  L9_2 = L4_1.items
  L9_2 = L9_2.by_id
  L10_2 = L5_1.shimmer_dust_id
  L9_2 = L9_2[L10_2]
  L9_2 = L9_2.enhance_value
  L10_2 = L4_1.items
  L10_2 = L10_2.by_id
  L11_2 = L5_1.void_dust_id
  L10_2 = L10_2[L11_2]
  L10_2 = L10_2.enhance_value
  L11_2 = 1
  L12_2 = 6
  L13_2 = 1
  for L14_2 = L11_2, L12_2, L13_2 do
    L15_2 = L2_1.getEquipLevelExpToReturn
    L16_2 = L14_2
    L17_2 = L3_2
    L15_2 = L15_2(L16_2, L17_2)
    if 0 < L15_2 then
      L16_2 = math
      L16_2 = L16_2.floor
      L17_2 = L15_2 / L8_2
      L16_2 = L16_2(L17_2)
      L5_2 = L5_2 + L16_2
      L16_2 = math
      L16_2 = L16_2.fmod
      L17_2 = L15_2
      L18_2 = L8_2
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = math
      L17_2 = L17_2.floor
      L18_2 = L16_2 / L9_2
      L17_2 = L17_2(L18_2)
      L6_2 = L6_2 + L17_2
      L17_2 = math
      L17_2 = L17_2.fmod
      L18_2 = L16_2
      L19_2 = L9_2
      L17_2 = L17_2(L18_2, L19_2)
      L16_2 = L17_2
      L17_2 = math
      L17_2 = L17_2.floor
      L18_2 = L16_2 / L10_2
      L17_2 = L17_2(L18_2)
      L7_2 = L7_2 + L17_2
    end
  end
  L11_2 = require
  L12_2 = "utils.unit_utils"
  L11_2 = L11_2(L12_2)
  L12_2 = L11_2.get_team_power
  L13_2 = {}
  L15_2 = L3_2
  L14_2 = L3_2.dump
  L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L14_2(L15_2)
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L13_2[4] = L17_2
  L13_2[5] = L18_2
  L13_2[6] = L19_2
  L12_2 = L12_2(L13_2)
  L14_2 = L3_2
  L13_2 = L3_2.clear_all_equip
  L13_2(L14_2)
  L13_2 = A1_2.ds
  L13_2 = L13_2.inventory
  L14_2 = L13_2
  L13_2 = L13_2.add_item
  L15_2 = tostring
  L16_2 = L5_1.void_dust_id
  L15_2 = L15_2(L16_2)
  L16_2 = L7_2
  L17_2 = A0_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
  L13_2 = A1_2.ds
  L13_2 = L13_2.inventory
  L14_2 = L13_2
  L13_2 = L13_2.add_item
  L15_2 = tostring
  L16_2 = L5_1.shimmer_dust_id
  L15_2 = L15_2(L16_2)
  L16_2 = L6_2
  L17_2 = A0_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
  L13_2 = A1_2.ds
  L13_2 = L13_2.inventory
  L14_2 = L13_2
  L13_2 = L13_2.add_item
  L15_2 = tostring
  L16_2 = L5_1.primal_essence_id
  L15_2 = L15_2(L16_2)
  L16_2 = L5_2
  L17_2 = A0_2
  L13_2(L14_2, L15_2, L16_2, L17_2)
  L13_2 = A0_2.dust
  L14_2 = L5_1.void_dust_id
  L13_2[L14_2] = L7_2
  L13_2 = A0_2.dust
  L14_2 = L5_1.shimmer_dust_id
  L13_2[L14_2] = L6_2
  L13_2 = A0_2.dust
  L14_2 = L5_1.primal_essence_id
  L13_2[L14_2] = L5_2
  L13_2 = A1_2.data_storage
  L14_2 = L13_2
  L13_2 = L13_2.add
  L15_2 = "heroes"
  L16_2 = L2_2
  L17_2 = "rank"
  L18_2 = 1
  L13_2(L14_2, L15_2, L16_2, L17_2, L18_2)
  L13_2 = L11_2.get_team_power
  L14_2 = {}
  L16_2 = L3_2
  L15_2 = L3_2.dump
  L15_2, L16_2, L17_2, L18_2, L19_2 = L15_2(L16_2)
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L14_2[3] = L17_2
  L14_2[4] = L18_2
  L14_2[5] = L19_2
  L13_2 = L13_2(L14_2)
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L15_2 = L14_2
  L14_2 = L14_2.update_team_power
  L16_2 = L13_2 - L12_2
  L14_2(L15_2, L16_2)
  L14_2 = A1_2.ds
  L14_2 = L14_2.user
  L14_2 = L14_2.tutorial
  L14_2.evolve_hero = 100
end

L6_1.execute_impl = L7_1
return L6_1
