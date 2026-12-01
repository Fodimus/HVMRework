local L0_303663, L9_303672 = require, "utils.common"
L0_303663 = L0_303663(L9_303672)
L9_303672 = require
local L9_303672, L2_303665 = L9_303672("model.constants"), "model.constants"
L2_303665 = require
local L2_303665, L3_303666 = L2_303665("client.context"), "client.context"
L3_303666 = require
local L3_303666, L4_303667 = L3_303666("ui.string"), "ui.string"
L4_303667 = require
local L4_303667, L5_303668 = L4_303667("model.defs"), "model.defs"
L5_303668 = require
local L5_303668, L6_303669 = L5_303668("window.season_battle.reward_popup"), "window.season_battle.reward_popup"
L6_303669 = require
L6_303669 = L6_303669("client.utils")
local L7_303670 = L0_303663.class, L5_303668
local L7_303670, L8_303671 = L7_303670(L5_303668), L5_303668
L8_303671 = L5_303668.get_reward_info
L7_303670.get_reward_info_base = L8_303671

function L8_303671(A0_303673, A1_303674)
  local L2_303675 = L7_303670.get_reward_info_base, A0_303673
  L2_303675 = L2_303675(A0_303673, A1_303674)
  if L2_303675 and A0_303673.reward_type == L1_303664.reward_type.item then
    if L4_303667.items.by_id[A0_303673.reward_id].category == L1_303664.item_category_types.parts then
      L2_303675.description = nil
    end
  elseif L2_303675 then
    local L3_303676 = A0_303673.reward_type, L1_303664.reward_type
    if L3_303676 == L1_303664.reward_type.relic then
      L3_303676 = L6_303669.get_relic_usage
      L3_303676 = L3_303676(A0_303673.reward_tag)
      local L4_303677 = L3_303676, "\n"
      L4_303677 = L4_303677 .. "\n" .. L2_303675.description
      L2_303675.description = L4_303677
    end
  end
  if L2_303675 then
    return L2_303675
  end
  L3_303676 = A0_303673.reward_type
  L4_303677 = L1_303664.reward_type
  L4_303677 = L4_303677.arena_coins
  if L3_303676 ~= L4_303677 then
    L3_303676 = A0_303673.reward_type
    L4_303677 = L1_303664.reward_type
    L4_303677 = L4_303677.expedition_coins
    if L3_303676 ~= L4_303677 then
      L3_303676 = A0_303673.reward_type
      L4_303677 = L1_303664.reward_type
      L4_303677 = L4_303677.attackpoints
      if L3_303676 ~= L4_303677 then
        L3_303676 = A0_303673.reward_type
        L4_303677 = L1_303664.reward_type
        L4_303677 = L4_303677.money
        if L3_303676 ~= L4_303677 then
          goto lbl_72
        end
      end
    end
  end
  L3_303676 = {}
  L4_303677 = TRSTR
  L4_303677 = L4_303677[L1_303664.reward_type._tostring[A0_303673.reward_type]]
  L3_303676.title = L4_303677
  L3_303676.color = "#efd955"
  do return L3_303676 end
  goto lbl_102
  ::lbl_72::
  L3_303676 = A0_303673.reward_type
  L4_303677 = L1_303664.extra_reward_type
  L4_303677 = L4_303677.none
  if L3_303676 == L4_303677 then
    L3_303676 = A0_303673.reward_chest
    if L3_303676 ~= "" then
      L3_303676 = {}
      L4_303677 = TRSTR
      local L5_303678 = "chest.", A0_303673.reward_chest
      local L6_303679 = A0_303673.reward_chest, ".name"
      local L5_303678, L7_303680 = L5_303678 .. L6_303679 .. ".name", ".name"
      repeat
        L4_303677 = L4_303677[L5_303678]
        L3_303676.title = L4_303677
        L3_303676.color = "#efd955"
        do return L3_303676 end
        do break end -- pseudo-goto
        L3_303676 = A0_303673.reward_type
        L4_303677 = L1_303664.reward_type
        L4_303677 = L4_303677.gems
        if L3_303676 == L4_303677 then
          L3_303676 = {}
          L4_303677 = TRSTR
          L4_303677 = L4_303677.gems
          L3_303676.title = L4_303677
          L3_303676.color = "#efd955"
          return L3_303676
        end
      until true
    end
  end
  ::lbl_102::
end

function L7_303670._init(A0_303681, A1_303682, A2_303683)
  local L3_303684 = L7_303670.baseclass._init, A0_303681
  L3_303684(A0_303681, A1_303682)
  local L5_303686 = A0_303681
  L3_303684 = assert
  L5_303686 = A2_303683
  L3_303684 = L3_303684(L5_303686)
  A0_303681._window = L3_303684
end

function L7_303670.show(A0_303687, A1_303688, A2_303689, A3_303690)
  A3_303690 = A3_303690 or {}
  local L4_303691 = L8_303671, A2_303689
  L4_303691 = L4_303691(A2_303689, A3_303690.is_taken)
  if not L4_303691 then
    return
  end
  local L5_303692, L6_303693 = A0_303687._window.get_popup_progress, A0_303687._window, A2_303689
  L5_303692, L6_303693 = L5_303692(L6_303693, A2_303689)
  if A3_303690.show_status then
    if A3_303690.is_taken then
      L4_303691.status = "#0fe7ff" .. TRSTR["season_reward.taken"]
    elseif L5_303692 < L6_303693 then
      local L11_303698 = A0_303687._window:get_popup_progress_icon(), "#f2db22", L0_303663.format, {
        TRSTR["season_reward.need_progress"]
      }, TRSTR["season_reward.need_progress"], "#ffffff"
      local L13_303700 = "#f2db22", L0_303663.format, {
        TRSTR["season_reward.need_progress"]
      }, TRSTR["season_reward.need_progress"], "#ffffff", L11_303698, L3_303666.int_to_string
      local L14_303701 = L0_303663.format, {
        TRSTR["season_reward.need_progress"]
      }, TRSTR["season_reward.need_progress"], "#ffffff", L11_303698, L3_303666.int_to_string(L6_303693 - L5_303692), "#ffffff"
      local L15_303702 = {
        TRSTR["season_reward.need_progress"]
      }, TRSTR["season_reward.need_progress"], "#ffffff" .. L11_303698 .. L3_303666.int_to_string(L6_303693 - L5_303692) .. "#ffffff"
      L15_303702.progress_amount = "#ffffff" .. L11_303698 .. L3_303666.int_to_string(L6_303693 - L5_303692) .. "#ffffff"
      L14_303701 = L14_303701(L15_303702)
      L13_303700 = L13_303700 .. L14_303701
      L4_303691.status = L13_303700
    end
  end
  L13_303700 = A0_303687
  L11_303698 = A0_303687.update_info
  L14_303701 = L4_303691
  L11_303698(L13_303700, L14_303701)
  L11_303698 = A0_303687.root
  L13_303700 = L11_303698
  L11_303698 = L11_303698.show_on_widget
  L14_303701 = A1_303688
  L11_303698(L13_303700, L14_303701)
end

function L7_303670.close(A0_303703)
  A0_303703.root:close()
  local L2_303704 = A0_303703.root.close
end

return L7_303670
