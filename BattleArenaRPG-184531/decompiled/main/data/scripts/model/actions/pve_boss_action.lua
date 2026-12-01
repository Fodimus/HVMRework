local L0_114615 = require, "utils.common"
local L0_114615, L1_114616 = L0_114615("utils.common"), "utils.common"
L1_114616 = require
local L1_114616, L2_114617 = L1_114616("model.defs"), "model.defs"
L2_114617 = require
local L2_114617, L3_114618 = L2_114617("utils.time"), "utils.time"
L3_114618 = require
L3_114618 = L3_114618("model.actions.simple")
local L4_114619 = L0_114615.class, L3_114618
local L4_114619, L5_114620 = L4_114619(L3_114618), L3_114618
L4_114619.name = "pve_boss"

function L5_114620(A0_114621, A1_114622)
  local L5_114626 = L4_114619.baseclass.get_info
  L5_114626 = L5_114626(A0_114621, A1_114622)
  if not L5_114626.active then
    local L3_114624, L4_114625 = A0_114621:get_def(), A0_114621
    L4_114625 = L3_114624.global
    if L4_114625 then
      L4_114625 = 0
      if L4_114625 then
        goto lbl_21
      end
    end
    L4_114625 = A0_114621.root
    L4_114625 = L4_114625.user
    L4_114625 = L4_114625.stats
    L4_114625 = L4_114625.tz
    ::lbl_21::
    local L6_114627 = A1_114622 + L4_114625, A0_114621.root:get_context()
    local L7_114628, L8_114629 = A0_114621.root:get_context(), A0_114621.root.bonus_cards.garanted_boss.is_active, A0_114621.root.bonus_cards.garanted_boss, A1_114622
    local L8_114629, L9_114630 = L8_114629(A0_114621.root.bonus_cards.garanted_boss, A1_114622), A0_114621.root.bonus_cards.garanted_boss
    L9_114630 = A0_114621.root
    L9_114630 = L9_114630.bonus_cards
    L9_114630 = L9_114630.garanted_boss
    L9_114630 = L9_114630.expire_at
    if L8_114629 then
      local L10_114631 = L2_114617.day_start_time(L6_114627 - L3_114624.day_reset_time) + L3_114624.day_reset_time, math.min, L3_114624.length
      local L11_114632 = math.min, L10_114631 + L3_114624.length, L9_114630 + L4_114625
      local L11_114632, L12_114633 = L11_114632(L10_114631 + L3_114624.length, L9_114630 + L4_114625), L10_114631 + L3_114624.length
      L12_114633 = L10_114631 - L4_114625
      L5_114626.start_at = L12_114633
      L12_114633 = L11_114632 - L4_114625
      L5_114626.end_at = L12_114633
      L5_114626.active = true
    end
  end
  return L5_114626
end

L4_114619.get_info = L5_114620
return L4_114619
