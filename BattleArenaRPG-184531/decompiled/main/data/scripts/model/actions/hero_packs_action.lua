local L0_112767 = require, "utils.common"
local L0_112767, L1_112768 = L0_112767("utils.common"), "utils.common"
L1_112768 = require
local L1_112768, L2_112769 = L1_112768("model.actions.bulks_action"), "model.actions.bulks_action"
L2_112769 = require
L2_112769 = L2_112769("model.defs")
local L3_112770 = L0_112767.class, L1_112768
local L3_112770, L4_112771 = L3_112770(L1_112768), L1_112768
L3_112770.name = "hero_packs"

function L4_112771(A0_112772, A1_112773, A2_112774)
  local L3_112775 = A2_112774.item_id
  if not A2_112774.item_id then
    L3_112775 = L0_112767.wraptable
    local L4_112776 = A2_112774, {
      item_id = A1_112773.item_id
    }
    local L6_112778 = {
      item_id = A1_112773.item_id
    }
    L3_112775 = L3_112775(L4_112776, L6_112778)
    A2_112774 = L3_112775
  end
  return A2_112774
end

L3_112770.patch_sale_def = L4_112771

function L4_112771(A0_112779, A1_112780)
  local L2_112781, L3_112782, L4_112783, L5_112784
  L2_112781 = L2_112769.action_settings
  L2_112781 = L2_112781.hero_packs_is_global_time
  if L2_112781 then
    L3_112782 = 0
    if L3_112782 then
      goto lbl_12
    end
  end
  L3_112782 = A0_112779.root
  L3_112782 = L3_112782.user
  L3_112782 = L3_112782.stats
  L3_112782 = L3_112782.tz
  ::lbl_12::
  L4_112783 = A1_112780 + L3_112782
  L5_112784 = L3_112782
  return L4_112783, L5_112784
end

L3_112770.get_local_time = L4_112771

function L4_112771(A0_112785, A1_112786)
  if A0_112785.root.user.team.level < L2_112769.action_settings.hero_packs_level_start then
    return {
      active = false,
      def = {},
      name = A0_112785.name
    }
  end
  local L2_112787 = L3_112770.baseclass.get_info, A0_112785
  L2_112787 = L2_112787(A0_112785, A1_112786)
  if A0_112785.root.actions.high_hero_packs:get_info(A1_112786).active then
    L2_112787.active = false
    L2_112787.start_at = nil
    L2_112787.end_at = nil
  elseif L2_112787.active then
  else
    local L4_112788, L5_112789 = A0_112785.root.actions.high_hero_packs:get_info(A1_112786), A0_112785.root.actions.high_hero_packs.need_anounce, A0_112785.root.actions.high_hero_packs, A1_112786
    local L5_112789, L6_112790 = L5_112789(A0_112785.root.actions.high_hero_packs, A1_112786), A0_112785.root.actions.high_hero_packs
    if L5_112789 then
      L2_112787.start_at = nil
      L2_112787.end_at = nil
    end
  end
  return L2_112787
end

L3_112770.get_info = L4_112771

function L4_112771(A0_112791, A1_112792)
  return false
end

L3_112770.was_used_recently = L4_112771

function L4_112771(A0_112793, A1_112794)
  local L2_112795
  L2_112795 = A0_112793.bulk_can_be_given_from
  if L2_112795 == 0 then
    return A1_112794
  end
  L2_112795 = A0_112793.bulk_can_be_given_from
  return L2_112795
end

L3_112770.get_bulk_from_time = L4_112771

function L4_112771(A0_112796, A1_112797, A2_112798)
  local L3_112799 = A0_112796.get_info, A0_112796, A1_112797
  L3_112799 = L3_112799(A0_112796, A1_112797)
  local L4_112800, L5_112801 = A0_112796.get_info, A0_112796, A2_112798
  local L4_112800, L6_112802 = L4_112800(L5_112801, A2_112798), A2_112798
  L5_112801 = L3_112799.active
  if L5_112801 then
    L5_112801 = L3_112799.def
    L5_112801 = L5_112801.id
    L6_112802 = L4_112800.def
    L6_112802 = L6_112802.id
    if L5_112801 == L6_112802 then
      L5_112801 = true
      return L5_112801
    end
  end
  L5_112801 = false
  return L5_112801
end

L3_112770.action_with_bulk_still_active = L4_112771
return L3_112770
