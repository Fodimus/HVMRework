local L0_139889, L6_139895 = require, "utils.common"
L0_139889 = L0_139889(L6_139895)
L6_139895 = require
local L6_139895, L2_139891 = L6_139895("model.commands.base"), "model.commands.base"
L2_139891 = require
local L2_139891, L3_139892 = L2_139891("model.defs"), "model.defs"
L3_139892 = require
L3_139892 = L3_139892("model.hero")
local L4_139893 = L0_139889.class, L6_139895
local L4_139893, L5_139894 = L4_139893(L6_139895), L6_139895
L5_139894 = {}
L5_139894.hero_id = {type = "id", table = "units"}
L5_139894.slot_id = {type = "number"}
L5_139894.core_id = {type = "id", table = "items"}
L4_139893.arguments_def = L5_139894

function L5_139894(A0_139896, A1_139897)
  local L3_139898 = L4_139893.baseclass._init, A0_139896, "unlock_relic_slot"
  local L4_139899 = A0_139896, "unlock_relic_slot", A1_139897
  L3_139898(L4_139899, "unlock_relic_slot", A1_139897)
  local L5_139900 = "unlock_relic_slot"
end

L4_139893._init = L5_139894

function L5_139894(A0_139901, A1_139902)
  local L2_139903
  L2_139903 = A0_139901.args
  local L2_139903, L3_139904 = L2_139903.hero_id, nil
  L3_139904 = L3_139892.check_hero_exist
  L3_139904(A1_139902, L2_139903)
  L3_139904 = L2_139891.relic_chain_slots
  L3_139904 = L3_139904.by_id
  L3_139904 = L3_139904[A0_139901.args.slot_id]
  if not L3_139904 then
    local L4_139905 = A0_139901.throw, "wrong slot"
    L4_139905("wrong slot")
  end
  L4_139905 = L2_139891.items
  L4_139905 = L4_139905.by_id
  L4_139905 = L4_139905[A0_139901.args.core_id]
  if not L4_139905 then
    local L5_139906 = A0_139901.throw, "wrong core"
    L5_139906("wrong core")
    local L6_139907 = "wrong core"
  end
  L5_139906 = L4_139905.quality
  L6_139907 = L3_139904.slot
  L6_139907 = L6_139907.by_quality
  L6_139907 = L6_139907[L5_139906]
  if not L6_139907 then
    local L7_139908 = A0_139901.throw, "wrong quality"
    L7_139908("wrong quality")
  end
  L7_139908 = A1_139902.ds
  L7_139908 = L7_139908.heroes
  L7_139908 = L7_139908[L2_139903]
  local L10_139911 = L7_139908:can_open_relic_slot(A0_139901.args.slot_id)
  if not L10_139911 then
    L10_139911 = A0_139901.throw
    L10_139911("need unlock prev slots")
    local L9_139910 = "need unlock prev slots"
  end
  L10_139911 = A1_139902.ds
  L10_139911 = L10_139911.user
  L9_139910 = L6_139907.unlock_price
  if L9_139910 > L10_139911.resources.relic_socket_coins then
  end
  if A1_139902.ds.inventory:get_items_count(A0_139901.args.core_id) < 1 then
  end
  A0_139901.dnt_show_spent = {relic_socket_coins = true}
  local L11_139912, L12_139913 = A1_139902.ds.inventory:get_items_count(A0_139901.args.core_id), L7_139908.unlock_relic_slot, L7_139908, A0_139901.args
  local L13_139914 = L7_139908, A0_139901.args.slot_id, L5_139906
  L12_139913(L13_139914, A0_139901.args.slot_id, L5_139906)
  local L14_139915 = A0_139901.args.slot_id
end

L4_139893.execute_impl = L5_139894
return L4_139893
