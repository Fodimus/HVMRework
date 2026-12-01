local L0_84980, L3_84983 = require, "utils.common"
L0_84980 = L0_84980(L3_84983)
L3_84983 = require
local L3_84983, L2_84982 = L3_84983("client.context"), "client.context"
L2_84982 = L0_84980.class
local L4_84984 = require("client.actions.action_with_btn")
L2_84982 = L2_84982(L4_84984, require("client.actions.action_with_btn"))
L2_84982.main_btn_layout = "ui/main/action_icon.layout"
L2_84982.priority = 0.4

function L4_84984(A0_84985)
  local L2_84986 = L2_84982.baseclass._init, A0_84985, "story_event"
  L2_84986(A0_84985, "story_event")
  local L3_84987 = A0_84985
end

L2_84982._init = L4_84984

function L4_84984(A0_84988)
  local L1_84989 = A0_84988:get()
  local L2_84990 = L1_84989.active
  if L1_84989.active then
    L2_84990 = require
    L2_84990 = L2_84990("window.actions.story_event.story_event_modal")
    local L3_84991 = L2_84990()
    L3_84991:show()
    local L4_84992, L5_84993 = L3_84991.show, L3_84991
  end
end

L2_84982.on_click = L4_84984

function L4_84984(A0_84994)
  local L1_84995, L2_84996, L3_84997, L4_84998 = A0_84994:get(), A0_84994, nil, nil
  L2_84996 = L1_84981.instance
  L3_84997 = L2_84996.model
  L3_84997 = L3_84997.user
  L3_84997 = L3_84997.tutorial
  L3_84997 = L3_84997.story_event
  L3_84997 = 100 <= L3_84997
  L4_84998 = L1_84995.active
  L4_84998 = L4_84998 and L3_84997
  return L4_84998
end

L2_84982.need_show_btn = L4_84984

function L4_84984(A0_84999)
  local L1_85000 = L2_84982.baseclass.get, A0_84999
  local L1_85000, L2_85001 = L1_85000(A0_84999), A0_84999
  L2_85001 = L1_85000.active
  if not L2_85001 then
    return L1_85000
  end
  L2_85001 = L1_84981.instance
  local L3_85002, L4_85003 = L2_85001:server_time(), L2_85001
  L4_85003 = L2_85001.model
  L4_85003 = L4_85003.actions
  L4_85003 = L4_85003.story_event
  if L4_85003:has_advance_donate_pass(L3_85002) then
    L1_85000.icon = "story_event/story_event_icon_pass_advance.nxi"
  else
    local L5_85004, L6_85005 = L4_85003.has_donate_pass, L4_85003, L3_85002
    local L5_85004, L7_85006 = L5_85004(L6_85005, L3_85002), L3_85002
    if L5_85004 then
      L1_85000.icon = "story_event/story_event_icon_pass.nxi"
    end
  end
  L6_85005 = L4_85003
  L5_85004 = L4_85003.has_reward
  L7_85006 = L2_85001
  local L8_85007, L9_85008 = L4_85003:get_stage_stars()
  L5_85004 = L5_85004(L6_85005, L7_85006, L8_85007, L9_85008)
  L1_85000.need_notification = L5_85004
  return L1_85000
end

L2_84982.get = L4_84984

function L4_84984(A0_85009, A1_85010, A2_85011)
  local L3_85012 = A1_85010.findWidget, A1_85010, "image"
  L3_85012 = L3_85012(A1_85010, "image")
  local L4_85013, L5_85014 = L3_85012.findSkinWidget, L3_85012, "icon"
  L4_85013 = L4_85013(L5_85014, "icon")
  L5_85014 = A2_85011.icon
  local L6_85015, L7_85016 = application.resources.GetDelayedImage, application.resources, "gamedata/art/"
  local L9_85018 = "gamedata/art/" .. L5_85014
  L6_85015 = L6_85015(L7_85016, L9_85018)
  L4_85013.image = L6_85015
end

L2_84982.additional_gui_update = L4_84984
return L2_84982
