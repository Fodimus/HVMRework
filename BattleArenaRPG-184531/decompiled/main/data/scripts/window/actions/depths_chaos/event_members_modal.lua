local L0_200216 = require, "utils.common"
local L0_200216, L1_200217 = L0_200216("utils.common"), "utils.common"
L1_200217 = require
local L1_200217, L2_200218 = L1_200217("window.guild.guild_list_members_modal"), "window.guild.guild_list_members_modal"
L2_200218 = require
local L2_200218, L3_200219 = L2_200218("client.context"), "client.context"
L3_200219 = require
local L3_200219, L4_200220 = L3_200219("model.constants"), "model.constants"
L4_200220 = require
L4_200220 = L4_200220("window.actions.depths_chaos.event_members_delegate")
local L5_200221 = L0_200216.class, L1_200217
local L5_200221, L6_200222 = L5_200221(L1_200217), L1_200217
L5_200221.name = "depths_chaos_event_members_modal"

function L6_200222(A0_200224, A1_200225, A2_200226)
  local L3_200227 = L5_200221.baseclass._init, A0_200224
  local L4_200228 = A0_200224, A1_200225
  L3_200227(L4_200228, A1_200225)
  local L5_200229 = A1_200225
  L3_200227 = L2_200218.instance
  L3_200227 = L3_200227.depths_chaos_event_controller
  A0_200224._controller = L3_200227
  L3_200227 = A2_200226.id
  A0_200224._season_id = L3_200227
  A0_200224._season = A2_200226
  L3_200227 = A2_200226.event_type
  A0_200224.event_type = L3_200227
  A0_200224.layout = "ui/guild/festive_event/members_window_common.layout"
  A0_200224.cell_layout = "ui/guild/festive_event/memeber_item_common.layout"
end

L5_200221._init = L6_200222

function L6_200222(A0_200230)
  L5_200221.baseclass.on_show(A0_200230)
  A0_200230.root.caption = TRSTR["depths_chaos_event.event_title"]
  A0_200230:fill_data()
  local L1_200231, L2_200232 = A0_200230.fill_data, A0_200230
end

L5_200221.on_show = L6_200222

function L6_200222(A0_200233, A1_200234)
  A1_200234.multistate = 0
  local L5_200238, L6_200239, L7_200240 = A0_200233.user_data, nil, nil
  L5_200238 = L5_200238.leave_event
  if L5_200238 then
    L6_200239 = A1_200234
    L5_200238 = A1_200234.findWidget
    L7_200240 = "user_role"
    L5_200238 = L5_200238(L6_200239, L7_200240)
    L6_200239 = TRSTR
    L6_200239 = L6_200239["guild.user_left_guild"]
    L5_200238.caption = L6_200239
  else
    L5_200238 = A0_200233.user_data
    L5_200238 = L5_200238.event_active
    if not L5_200238 then
      L6_200239 = A1_200234
      L5_200238 = A1_200234.findWidget
      L7_200240 = "user_role"
      L5_200238 = L5_200238(L6_200239, L7_200240)
      L6_200239 = TRSTR
      L6_200239 = L6_200239["challenge.league.0.name"]
      L5_200238.caption = L6_200239
    end
  end
  L6_200239 = A1_200234
  L5_200238 = A1_200234.findWidget
  L7_200240 = "rating_text"
  L5_200238 = L5_200238(L6_200239, L7_200240)
  L6_200239 = TRSTR
  L6_200239 = L6_200239["guild_expedition.zone_stat.damage"]
  L5_200238.caption = L6_200239
  L6_200239 = A1_200234
  L5_200238 = A1_200234.findWidget
  L7_200240 = "user_rating"
  L5_200238 = L5_200238(L6_200239, L7_200240)
  L6_200239 = A0_200233.user_data
  if L6_200239 then
    L6_200239 = A0_200233.user_data
    L6_200239 = L6_200239.scores
    if L6_200239 then
      goto lbl_40
    end
  end
  L6_200239 = 0
  ::lbl_40::
  L7_200240 = L2_200218.instance
  L7_200240 = L7_200240.model
  L7_200240 = L7_200240.depths_chaos_event
  if A0_200233._controller._current_action and A0_200233._controller._current_action.state == L3_200219.challenge_action_state.finished then
  end
  L5_200238.caption = 0 < L6_200239 and (L7_200240.state.participation_id == A0_200233._season_id or false) and L6_200239 or "-"
  local L8_200241 = L7_200240.state.participation_id == A0_200233._season_id or false
  local L9_200242 = A0_200233._controller._current_action, 0 < L6_200239 and (L7_200240.state.participation_id == A0_200233._season_id or false), MyGUI.Align.parse(0 < L6_200239 and (L7_200240.state.participation_id == A0_200233._season_id or false) and "Left VCenter" or "Center")
  L5_200238.textAlign = MyGUI.Align.parse(0 < L6_200239 and (L7_200240.state.participation_id == A0_200233._season_id or false) and "Left VCenter" or "Center")
end

L5_200221.setup_sp_params = L6_200222

function L6_200222(A0_200243)
  local L4_200247 = L4_200220(A0_200243, A0_200243.guild_controller, A0_200243.cell_layout)
  A0_200243.members_delegate = L4_200247
  L4_200247 = A0_200243.root
  L4_200247 = L4_200247.findWidget
  L4_200247 = L4_200247(L4_200247, "member_list")
  L4_200247.delegate = A0_200243.members_delegate
  L4_200247 = A0_200243.setup_user_panel
  L4_200247(A0_200243)
  local L2_200245 = A0_200243
end

L5_200221.update_data = L6_200222
L6_200222 = require
local L6_200222, L7_200223 = L6_200222("window.guild.festive_event.members_modal"), "window.guild.festive_event.members_modal"
L6_200222 = L6_200222.fill_data
L5_200221.fill_data = L6_200222
return L5_200221
