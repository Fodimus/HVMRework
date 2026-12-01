local L0_82784, L3_82787 = require, "utils.common"
L0_82784 = L0_82784(L3_82787)
L3_82787 = require
local L3_82787, L2_82786 = L3_82787("client.context"), "client.context"
L2_82786 = L0_82784.class
local L4_82788 = require("client.actions.action_with_btn")
L2_82786 = L2_82786(L4_82788, require("client.actions.action_with_btn"))
L2_82786.place_area = "right_actions"
L2_82786.main_btn_layout = "ui/main/challenge_icon.layout"
L2_82786.priority = 1.5

function L4_82788(A0_82789)
  local L2_82790 = L2_82786.baseclass._init, A0_82789, "bingo_titans"
  L2_82790(A0_82789, "bingo_titans")
  local L3_82791 = A0_82789
end

L2_82786._init = L4_82788

function L4_82788(A0_82792)
  local L11_82803 = L2_82786.baseclass.get
  local L11_82803, L2_82794 = L11_82803(A0_82792), A0_82792
  L2_82794 = L11_82803.active
  if not L2_82794 then
    return L11_82803
  end
  L2_82794 = L1_82785.instance
  local L3_82795, L4_82796 = L2_82794:server_time(), L2_82794
  L4_82796 = L2_82794.model
  L4_82796 = L4_82796.actions
  L4_82796 = L4_82796.bingo_titans
  if L4_82796:has_advance_donate_pass(L3_82795) then
    L11_82803.icon = "bingo_titans/" .. L11_82803.reskin .. "/icon_advanced.nxi"
  elseif L4_82796:has_donate_pass(L3_82795) then
    L11_82803.icon = "bingo_titans/" .. L11_82803.reskin .. "/icon_gold.nxi"
  else
    L11_82803.icon = "bingo_titans/" .. L11_82803.reskin .. "/icon_common.nxi"
  end
  local L5_82797 = L4_82796.has_avail_trophy_reward, L4_82796, L3_82795
  L5_82797 = L5_82797(L4_82796, L3_82795)
  local L6_82798 = L2_82794.model.bingo_titans_quests:has_complete()
  local L7_82799 = L4_82796.endless_bank_ready, L4_82796, L3_82795
  L7_82799 = L7_82799(L4_82796, L3_82795)
  local L8_82800, L9_82801 = L4_82796.check_for_bingo, L4_82796, L2_82794
  local L8_82800, L9_82801, L10_82802 = L8_82800(L9_82801, L2_82794)
  L10_82802 = #L8_82800
  L10_82802 = 0 < L10_82802
  L11_82803.need_notification = L5_82797 or L6_82798 or L7_82799 or L10_82802
  return L11_82803
end

L2_82786.get = L4_82788

function L4_82788(A0_82804)
  local L1_82805 = A0_82804:get()
  if L1_82805.active then
    local L2_82806 = require("window.actions.bingo_titans.bingo_titans_modal")()
    L2_82806:show()
    local L3_82807, L4_82808 = L2_82806.show, L2_82806
  end
end

L2_82786.on_click = L4_82788

function L4_82788(A0_82809)
  local L1_82810, L2_82811 = A0_82809:get(), A0_82809
  L2_82811 = L1_82810.active
  return L2_82811
end

L2_82786.need_show_btn = L4_82788
return L2_82786
