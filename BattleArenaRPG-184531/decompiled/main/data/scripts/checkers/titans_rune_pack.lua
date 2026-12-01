local L0_82152 = require, "checkers.base"
local L0_82152, L1_82153 = L0_82152("checkers.base"), "checkers.base"
L1_82153 = require
local L1_82153, L2_82154 = L1_82153("utils.common"), "utils.common"
L2_82154 = require
local L2_82154, L3_82155 = L2_82154("client.context"), "client.context"
L3_82155 = require
local L3_82155, L4_82156 = L3_82155("ui.scene_manager"), "ui.scene_manager"
L4_82156 = require
local L4_82156, L5_82157 = L4_82156("model.constants"), "model.constants"
L5_82157 = require
local L5_82157, L6_82158 = L5_82157("model.defs"), "model.defs"
L6_82158 = require
L6_82158 = L6_82158("client.iap")
local L7_82159 = L1_82153.class, L0_82152
local L7_82159, L8_82160 = L7_82159(L0_82152), L0_82152
L7_82159.name = "titans_rune_pack"

function L8_82160(A0_82161)
  L7_82159.baseclass._init(A0_82161)
  local L2_82162 = L7_82159.baseclass._init
  A0_82161.last_show = nil
end

L7_82159._init = L8_82160

function L8_82160(A0_82163, A1_82164, A2_82165)
  L7_82159.baseclass.process(A0_82163, A1_82164, A2_82165)
  local L3_82166 = A1_82164.instance:is_payments_available()
  if not L3_82166 then
    return
  end
  L3_82166 = A1_82164.model
  L3_82166 = L3_82166.actions
  L3_82166 = L3_82166.titans_rune_pack
  local L4_82167 = A1_82164:server_time()
  local L5_82168 = L3_82166.get_info, L3_82166, L4_82167
  L5_82168 = L5_82168(L3_82166, L4_82167)
  if not L5_82168.active then
    return
  end
  if A0_82163.last_show and A0_82163.last_show == L5_82168.def.id then
    return
  end
  local L6_82169 = A1_82164.get_user_profile_data, A1_82164, "titans_rune_pack_view"
  L6_82169 = L6_82169(A1_82164, "titans_rune_pack_view")
  L6_82169 = L6_82169 or 0
  if L6_82169 < L5_82168.def.id then
    local L7_82170 = log.info, "[checkers] titans_rune_pack triggered"
    L7_82170("[checkers] titans_rune_pack triggered")
    local L8_82171 = "[checkers] titans_rune_pack triggered"
    repeat
      L7_82170 = L5_82168.def
      L7_82170 = L7_82170.id
      A0_82163.last_show = L7_82170
      A0_82163.triggered = true
      do break end -- pseudo-goto
      A0_82163.triggered = false
    until true
  end
end

L7_82159.process = L8_82160

function L8_82160(A0_82172)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L3_82155.current_scene or L3_82155.current_scene.name ~= "MainScene" then
    return
  end
  if not L6_82158:is_localized_price_loaded(L5_82157.donate.by_type[L4_82156.donate_type.titans_rune_pack]) then
    return
  end
  local L1_82173 = L2_82154.instance.get_user_profile_data, L2_82154.instance, "titans_rune_pack_view"
  L1_82173 = L1_82173(L2_82154.instance, "titans_rune_pack_view")
  if L1_82173 and 0 < L1_82173 then
    L7_82159.baseclass.present(A0_82172)
    return
  end
  local L2_82174 = L7_82159.baseclass.present, A0_82172
  L2_82174(A0_82172)
  L2_82174 = require
  local L2_82174, L3_82175 = L2_82174("client.actions.special_actions"), "client.actions.special_actions"
  L3_82175 = L2_82174.titans_rune_pack
  L3_82175:on_click()
  local L4_82176, L5_82177 = L2_82154.instance.set_user_profile_data, L2_82154.instance, "titans_rune_pack_view"
  local L6_82178 = "titans_rune_pack_view", A0_82172.last_show
  L4_82176(L5_82177, L6_82178, A0_82172.last_show)
  local L7_82179 = A0_82172.last_show
end

L7_82159.present = L8_82160
return L7_82159
