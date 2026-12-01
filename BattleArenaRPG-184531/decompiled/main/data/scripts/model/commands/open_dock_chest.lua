local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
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
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.chest_drop"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "open_dock_chest"
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.chest_id = L7_1
L7_1 = {}
L7_1.type = "boolean"
L6_1.multi = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = L2_1.dock_chests
  L2_2 = L2_2.by_id
  L3_2 = A0_2.args
  L3_2 = L3_2.chest_id
  L2_2 = L2_2[L3_2]
  if not L2_2 then
    L2_2 = A0_2.throw
    L3_2 = "wrong chest_id"
    L2_2(L3_2)
  end
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L2_2 = L2_2.pvp_arena
  L3_2 = L2_2
  L2_2 = L2_2.get_current_league
  L4_2 = A1_2.exec_time
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = 1
  L4_2 = L2_1.pvp_arena_leagues
  L4_2 = L4_2.by_id
  L4_2 = L4_2[L2_2]
  if L4_2 then
    L5_2 = L4_2.chest_level
    L3_2 = L5_2 or L3_2
    if not L5_2 then
    end
  end
  L5_2 = false
  L6_2 = 0
  L7_2 = 1
  L8_2 = A1_2.ds
  L8_2 = L8_2.dock_chests
  L9_2 = A0_2.args
  L9_2 = L9_2.chest_id
  L8_2 = L8_2[L9_2]
  L9_2 = L8_2.def
  L10_2 = A0_2.args
  L10_2 = L10_2.multi
  if L10_2 then
    L10_2 = L9_2.level_pack_price
    L10_2 = L10_2[L3_2]
    L6_2 = L10_2 or L6_2
    if not L10_2 then
      L10_2 = L9_2.level_pack_price
      L6_2 = L10_2[1]
    end
    L7_2 = L9_2.pack_size
    if not L7_2 or L7_2 == 0 then
      L10_2 = A0_2.throw
      L11_2 = "no pack available"
      L10_2(L11_2)
    end
  else
    L11_2 = L8_2
    L10_2 = L8_2.free_available
    L12_2 = A1_2.exec_time
    L10_2 = L10_2(L11_2, L12_2)
    L5_2 = L10_2
    if not L5_2 then
      L10_2 = L9_2.level_price
      L10_2 = L10_2[L3_2]
      L6_2 = L10_2 or L6_2
      if not L10_2 then
        L10_2 = L9_2.level_price
        L6_2 = L10_2[1]
      end
    end
  end
  L10_2 = L3_1.currency
  L10_2 = L10_2._tostring
  L11_2 = L9_2.currency
  L10_2 = L10_2[L11_2]
  L11_2 = A1_2.data_storage
  L12_2 = L11_2
  L11_2 = L11_2.get
  L13_2 = "user"
  L14_2 = "resources"
  L15_2 = L10_2
  L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2)
  if L6_2 > L11_2 then
    L12_2 = A0_2.throw
    L13_2 = "not enough gold/gems"
    L12_2(L13_2)
  end
  L12_2 = L9_2.chest_type_name
  L13_2 = {}
  L13_2.type = L12_2
  L13_2.level = L3_2
  L13_2.mechanics = "arsenal"
  if L6_2 ~= 0 then
    L14_2 = A1_2.ds
    L14_2 = L14_2.user
    L15_2 = L14_2
    L14_2 = L14_2.spend_currency
    L16_2 = L9_2.currency
    L17_2 = L6_2
    L18_2 = A0_2
    L14_2(L15_2, L16_2, L17_2, L18_2)
  end
  if L5_2 then
    L15_2 = L8_2
    L14_2 = L8_2.on_free_opened
    L16_2 = A1_2.exec_time
    L14_2(L15_2, L16_2)
  end
  L14_2 = L9_2.currency
  A0_2.currency = L14_2
  A0_2.spent_currency = L6_2
  L14_2 = {}
  L14_2.type = L12_2
  L14_2.level = L3_2
  L14_2.count = L7_2
  A0_2.chest = L14_2
  L14_2 = 1
  L15_2 = L7_2
  L16_2 = 1
  for L17_2 = L14_2, L15_2, L16_2 do
    L18_2 = L4_1.generate
    L19_2 = A1_2
    L20_2 = L13_2
    L21_2 = A0_2
    L18_2 = L18_2(L19_2, L20_2, L21_2)
    L19_2 = table
    L19_2 = L19_2.insert
    L20_2 = A0_2.rewards
    L21_2 = L18_2
    L19_2(L20_2, L21_2)
    L19_2 = ipairs
    L20_2 = L18_2
    L19_2, L20_2, L21_2 = L19_2(L20_2)
    for L22_2, L23_2 in L19_2, L20_2, L21_2 do
      L25_2 = A0_2
      L24_2 = A0_2.add_item
      L26_2 = A1_2
      L27_2 = L23_2
      L28_2 = {}
      L24_2(L25_2, L26_2, L27_2, L28_2)
    end
    L20_2 = A0_2
    L19_2 = A0_2.emmit_quest_event
    L21_2 = "event_arsenal_chest_open"
    L19_2(L20_2, L21_2)
  end
  L15_2 = A1_2
  L14_2 = A1_2.emmit_event
  L16_2 = {}
  L16_2.name = "arsenal_chest_open"
  L16_2.type = L12_2
  L16_2.price = L6_2
  L14_2(L15_2, L16_2)
end

L5_1.execute_impl = L6_1
return L5_1
