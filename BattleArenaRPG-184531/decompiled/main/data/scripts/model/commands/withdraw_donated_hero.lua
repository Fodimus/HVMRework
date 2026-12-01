local L0_140641, L6_140647 = require, "utils.common"
L0_140641 = L0_140641(L6_140647)
L6_140647 = require
local L6_140647, L2_140643 = L6_140647("model.commands.base"), "model.commands.base"
L2_140643 = require
local L2_140643, L3_140644 = L2_140643("model.constants"), "model.constants"
L3_140644 = require
L3_140644 = L3_140644("model.donated_hero")
local L4_140645 = L0_140641.class, L6_140647
local L4_140645, L5_140646 = L4_140645(L6_140647), L6_140647
L5_140646 = {}
L5_140646.hero_id = {type = "number"}
L4_140645.arguments_def = L5_140646

function L5_140646(A0_140648, A1_140649)
  local L3_140650 = L4_140645.baseclass._init, A0_140648, "withdraw_donated_hero"
  local L4_140651 = A0_140648, "withdraw_donated_hero", A1_140649
  L3_140650(L4_140651, "withdraw_donated_hero", A1_140649)
  local L5_140652 = "withdraw_donated_hero"
end

L4_140645._init = L5_140646

function L5_140646(A0_140653, A1_140654)
  local L2_140655
  L2_140655 = A0_140653.args
  L2_140655 = L2_140655.hero_id
  if not L3_140644.is_exist(A1_140654, L2_140655) then
    local L3_140656 = A0_140653.throw, "hero not in donated_heroes"
    L3_140656("hero not in donated_heroes")
  end
  L3_140656 = A1_140654.exec_time
  if not A1_140654.ds.donated_heroes[L2_140655]:can_leave_camp(L3_140656) then
    A0_140653.throw("hero can not be returned now")
  end
  local L4_140657 = A1_140654.ds.donated_heroes[L2_140655]:get_received_gold()
  A0_140653.hire = L4_140657
  local L5_140658 = A1_140654.ds.donated_heroes[L2_140655].get_protect_gold, A1_140654.ds.donated_heroes[L2_140655], L3_140656
  L5_140658 = L5_140658(A1_140654.ds.donated_heroes[L2_140655], L3_140656)
  A0_140653.protect = L5_140658
  A0_140653.currency = L2_140643.currency.gold
  A0_140653.receive_currency = L4_140657 + L5_140658
  A1_140654.ds.user:add_gold(L4_140657 + L5_140658, A0_140653)
  local L10_140663 = A0_140653.emmit_quest_event
  L10_140663(A0_140653, "event_add_gold_mercenary", {
    count = A0_140653.receive_currency
  })
  L10_140663 = A1_140654.data_storage
  L10_140663 = L10_140663.remove_key
  local L7_140660 = L10_140663, "donated_heroes"
  local L8_140661 = "donated_heroes", L2_140655
  L10_140663(L7_140660, L8_140661, L2_140655)
  local L9_140662 = L2_140655
end

L4_140645.execute_impl = L5_140646
return L4_140645
