local L0_83538, L3_83541 = require, "utils.common"
L0_83538 = L0_83538(L3_83541)
L3_83541 = require
local L3_83541, L2_83540 = L3_83541("client.context"), "client.context"
L2_83540 = L0_83538.class
local L4_83542 = require("client.actions.action_with_btn")
L2_83540 = L2_83540(L4_83542, require("client.actions.action_with_btn"))
L2_83540.place_area = "right_actions"
L2_83540.main_btn_layout = "ui/main/challenge_icon.layout"
L2_83540.priority = 10

function L4_83542(A0_83543)
  local L2_83544 = L2_83540.baseclass._init, A0_83543, "festive_event"
  L2_83544(A0_83543, "festive_event")
  local L3_83545 = A0_83543
end

L2_83540._init = L4_83542

function L4_83542(A0_83546)
  local L5_83551 = L2_83540.baseclass.get
  local L5_83551, L2_83548 = L5_83551(A0_83546), A0_83546
  L2_83548 = L1_83539.instance
  local L3_83549, L4_83550 = L2_83548:server_time(), L2_83548
  L4_83550 = L2_83548.model
  L4_83550 = L4_83550.actions
  L4_83550 = L4_83550.festive_event
  local L6_83552 = L5_83551.def.reskin, L4_83550.get_pass, L4_83550, L3_83549
  if L4_83550:get_pass(L3_83549) == L4_83550:get_legend_pass_donate_id() then
    L5_83551.icon = "festive_event/" .. L6_83552 .. "/icon_legend.nxi"
  elseif L4_83550:get_pass(L3_83549) == L4_83550:get_advanced_pass_donate_id() then
    L5_83551.icon = "festive_event/" .. L6_83552 .. "/icon_advance.nxi"
  elseif L4_83550:get_pass(L3_83549) == L4_83550:get_pass_donate_id() then
    L5_83551.icon = "festive_event/" .. L6_83552 .. "/icon_gold.nxi"
  else
    L5_83551.icon = "festive_event/" .. L6_83552 .. "/icon_common.nxi"
  end
  L5_83551.override_title = TRSTR["action.festive_event_" .. L6_83552 .. ".title"]
  L5_83551.override_text = TRSTR["action.festive_event_" .. L6_83552 .. ".text"]
  if not L5_83551.active then
    return L5_83551
  end
  local L7_83553 = L4_83550:get_pass(L3_83549), L4_83550.has_avail_trophy_reward, L4_83550, L3_83549
  local L8_83554 = L4_83550:has_avail_trophy_reward(L3_83549), L2_83548.model.festive_quests:has_complete()
  local L9_83555, L10_83556 = L2_83548.model.festive_quests:has_complete(), L4_83550:collection_is_ready()
  L5_83551.need_notification = L8_83554 or L9_83555 or L10_83556
  return L5_83551
end

L2_83540.get = L4_83542

function L4_83542(A0_83557)
  local L1_83558 = A0_83557:get()
  if L1_83558.active then
    local L2_83559 = require("window.guild.festive_event.general_modal")()
    L2_83559:show()
    local L3_83560, L4_83561 = L2_83559.show, L2_83559
  end
end

L2_83540.on_click = L4_83542

function L4_83542(A0_83562)
  return false
end

L2_83540.need_show_btn = L4_83542
return L2_83540
