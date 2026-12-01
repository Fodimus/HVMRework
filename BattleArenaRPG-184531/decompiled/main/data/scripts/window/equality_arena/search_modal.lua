local L0_243192 = require, "utils.common"
local L0_243192, L1_243193 = L0_243192("utils.common"), "utils.common"
L1_243193 = require
local L1_243193, L2_243194 = L1_243193("client.context"), "client.context"
L2_243194 = require
L2_243194 = L2_243194("window.pvp_arena.new_search_modal")
local L3_243195 = L0_243192.class, L2_243194
local L3_243195, L4_243196 = L3_243195(L2_243194), L2_243194
L3_243195.name = "eq_arenasearch_modal"

function L4_243196(A0_243197)
  L3_243195.baseclass.on_show(A0_243197)
  local L1_243198 = L1_243193.instance.model.equality_arena:in_hight_league()
  if not L1_243198 then
    A0_243197:hide_rating()
    local L2_243199, L3_243200 = A0_243197.hide_rating, A0_243197
  end
end

L3_243195.on_show = L4_243196

function L4_243196(A0_243201)
  if A0_243201.player_panel and A0_243201.player_panel._widget then
    A0_243201.player_panel._widget:findWidget("flag").visible = false
  end
  if A0_243201.opp_panel and A0_243201.opp_panel._widget then
    local L1_243202, L2_243203 = A0_243201.opp_panel._widget.findWidget, A0_243201.opp_panel._widget, "flag"
    local L1_243202, L3_243204 = L1_243202(L2_243203, "flag"), "flag"
    L1_243202.visible = false
  end
end

L3_243195.hide_rating = L4_243196
return L3_243195
