local L0_139523, L6_139529, L7_139530, L8_139531, L9_139532, L10_139533, L11_139534, L12_139535, L13_139536, L14_139537, L15_139538, L16_139539, L17_139540, L18_139541, L19_139542, L20_139543, L21_139544, L22_139545 = require, "utils.common", nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil
L0_139523 = L0_139523(L6_139529)
L6_139529 = require
L7_139530 = "model.commands.base"
L6_139529 = L6_139529(L7_139530)
L7_139530 = require
L8_139531 = "model.defs"
L7_139530 = L7_139530(L8_139531)
L8_139531 = require
L9_139532 = "model.constants"
L8_139531 = L8_139531(L9_139532)
L9_139532 = L0_139523.class
L10_139533 = L6_139529
L9_139532 = L9_139532(L10_139533)
L10_139533 = {
  L11_139534,
  L12_139535,
  L13_139536,
  L14_139537,
  L15_139538,
  L16_139539,
  L17_139540,
  L18_139541,
  L19_139542,
  L20_139543,
  L21_139544,
  L22_139545,
  40000,
  45000,
  50000,
  55000,
  60000
}
L11_139534 = 2000
L12_139535 = 2000
L13_139536 = 3000
L14_139537 = 4000
L15_139538 = 5000
L16_139539 = 7000
L17_139540 = 10000
L18_139541 = 15000
L19_139542 = 20000
L20_139543 = 25000
L21_139544 = 30000
L22_139545 = 35000
L11_139534 = {}
L12_139535 = {}
L12_139535.type = "string"
L11_139534.receiver_id = L12_139535
L12_139535 = {}
L12_139535.type = "int"
L11_139534.request_id = L12_139535
L12_139535 = {}
L12_139535.type = "int"
L11_139534.item_id = L12_139535
L12_139535 = {}
L12_139535.type = "int"
L11_139534.count = L12_139535
L9_139532.arguments_def = L11_139534

function L11_139534(A0_139546, A1_139547)
  local L3_139548 = L4_139527.baseclass._init, A0_139546, "transfer_item"
  local L4_139549 = A0_139546, "transfer_item", A1_139547
  L3_139548(L4_139549, "transfer_item", A1_139547)
  local L5_139550 = "transfer_item"
end

L9_139532._init = L11_139534

function L11_139534(A0_139551, A1_139552)
  local L2_139553 = A1_139552.ds.inventory.get_items_count, A1_139552.ds.inventory, A0_139551.args
  L2_139553 = L2_139553(A1_139552.ds.inventory, A0_139551.args.item_id)
  if L2_139553 < A0_139551.args.count then
    log.error("[transfer_item] can not transfer " .. A0_139551.args.count .. "have now " .. L2_139553)
    return
  end
  A1_139552.ds.inventory:add_item(A0_139551.args.item_id, -A0_139551.args.count, A0_139551)
  local L3_139554, L4_139555 = A1_139552.ds.item_sends.on_transfer, A1_139552.ds.item_sends, A0_139551.args
  L3_139554(L4_139555, A0_139551.args.receiver_id, A0_139551.args.request_id, A0_139551.args.count, A1_139552.exec_time)
  L3_139554 = L3_139526.soul_stone_donate_points
  L4_139555 = A0_139551.args
  L4_139555 = L4_139555.count
  L3_139554 = L3_139554 * L4_139555
  L4_139555 = L3_139526.transfer_item_team_exp
  L4_139555 = L4_139555 * A0_139551.args.count
  local L5_139556, L6_139557 = A1_139552.ds.user.pvp_arena.get_current_league, A1_139552.ds.user.pvp_arena, A1_139552.exec_time
  L5_139556 = L5_139556(L6_139557, A1_139552.exec_time)
  L6_139557 = L5_139556 + 1
  L6_139557 = L5_139528[L6_139557]
  L6_139557 = L6_139557 or 0
  L6_139557 = L6_139557 * A0_139551.args.count
  A1_139552.ds.user:add_team_exp(L4_139555, A0_139551)
  A1_139552.ds.user:add_gold(L6_139557, A0_139551)
  A1_139552.ds.user:add_guild_donate(L3_139554, A1_139552.exec_time)
  A0_139551:emmit_quest_event("event_transfer_item", {
    count = A0_139551.args.count
  })
  local L7_139558, L8_139559 = A0_139551.emmit_stat_event, A0_139551, "spent"
  local L9_139560 = "spent", {L13_139564, type = "items"}
  local L11_139562 = {L13_139564, type = "items"}
  L11_139562.sub_type = "soul_stone"
  L11_139562.item = A0_139551.args.item_id
  L11_139562.count = A0_139551.args.count
  local L13_139564 = "alliance_member_present", A1_139552.ds.inventory.get_items_count, A1_139552.ds.inventory, A0_139551.args
  local L14_139565 = A1_139552.ds.inventory:get_items_count(A0_139551.args.item_id)
  L11_139562.value = L14_139565
  L7_139558(L8_139559, L9_139560, L11_139562)
  L7_139558 = A1_139552.ds
  L7_139558 = L7_139558.user
  L7_139558 = L7_139558.stats
  L8_139559 = A1_139552.ds
  L8_139559 = L8_139559.user
  L8_139559 = L8_139559.stats
  L8_139559 = L8_139559.soul_stone_sent
  L9_139560 = A0_139551.args
  L9_139560 = L9_139560.count
  L8_139559 = L8_139559 + L9_139560
  L7_139558.soul_stone_sent = L8_139559
end

L9_139532.execute_impl = L11_139534
return L9_139532
