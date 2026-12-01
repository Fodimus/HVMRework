local L0_81697 = require, "checkers.base"
local L0_81697, L1_81698 = L0_81697("checkers.base"), "checkers.base"
L1_81698 = require
local L1_81698, L2_81699 = L1_81698("utils.common"), "utils.common"
L2_81699 = require
local L2_81699, L3_81700 = L2_81699("ui.scene_manager"), "ui.scene_manager"
L3_81700 = require
local L3_81700, L4_81701 = L3_81700("client.actions.special_actions"), "client.actions.special_actions"
L4_81701 = require
local L4_81701, L5_81702 = L4_81701("model.defs"), "model.defs"
L5_81702 = require
local L5_81702, L6_81703 = L5_81702("client.iap"), "client.iap"
L6_81703 = require
L6_81703 = L6_81703("model.constants")
local L7_81704 = L1_81698.class, L0_81697
local L7_81704, L8_81705 = L7_81704(L0_81697), L0_81697
L7_81704.name = "newbie_packs"

function L8_81705(A0_81706)
  L7_81704.baseclass._init(A0_81706)
  local L2_81707 = L7_81704.baseclass._init
end

L7_81704._init = L8_81705

function L8_81705(A0_81708, A1_81709, A2_81710)
  local L3_81711 = L7_81704.baseclass.process, A0_81708
  L3_81711(A0_81708, A1_81709, A2_81710)
  L3_81711 = A1_81709.model
  L3_81711 = L3_81711.actions
  L3_81711 = L3_81711.newbie_packs
  local L4_81712 = A1_81709:server_time()
  local L5_81713 = L3_81711.get_info, L3_81711, L4_81712
  L5_81713 = L5_81713(L3_81711, L4_81712)
  if not L5_81713.active then
    return
  end
  local L6_81714 = A1_81709.get_user_profile_data, A1_81709, "newbie_packs_view"
  L6_81714 = L6_81714(A1_81709, "newbie_packs_view")
  if not L6_81714 then
    local L7_81715 = log.info, "[checkers] newbie_packs triggered"
    L7_81715("[checkers] newbie_packs triggered")
    local L8_81716 = "[checkers] newbie_packs triggered"
    repeat
      A0_81708.triggered = true
      do break end -- pseudo-goto
      A0_81708.triggered = nil
    until true
  end
end

L7_81704.process = L8_81705

function L8_81705(A0_81717)
  if MyGUI.InputManager.getInstancePtr():getTopModalWidget() then
    return
  end
  if not L2_81699.current_scene or L2_81699.current_scene.name ~= "MainScene" then
    return
  end
  local L4_81721 = L5_81702.is_localized_price_loaded, L5_81702, L4_81701.donate.by_type[L6_81703.donate_type.newbie_packs]
  L4_81721 = L4_81721(L5_81702, L4_81701.donate.by_type[L6_81703.donate_type.newbie_packs])
  if not L4_81721 then
    return
  end
  L4_81721 = L7_81704.baseclass
  L4_81721 = L4_81721.present
  L4_81721(A0_81717)
  L4_81721 = L3_81700.newbie_packs
  L4_81721:on_click()
  local L2_81719, L3_81720 = L4_81721.on_click, L4_81721
end

L7_81704.present = L8_81705
return L7_81704
