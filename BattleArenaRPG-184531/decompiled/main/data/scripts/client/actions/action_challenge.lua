local L0_83011, L5_83016 = require, "client.context"
L0_83011 = L0_83011(L5_83016)
L5_83016 = require
local L5_83016, L2_83013 = L5_83016("model.constants"), "model.constants"
L2_83013 = require
local L2_83013, L3_83014 = L2_83013("utils.common"), "utils.common"
L3_83014 = require
local L3_83014, L4_83015 = L3_83014("ui.message_box"), "ui.message_box"
L4_83015 = L2_83013.class
local L6_83017 = require("client.actions.action_base")
L4_83015 = L4_83015(L6_83017, require("client.actions.action_base"))
L4_83015.place_area = "right_actions"
L4_83015.main_btn_layout = "ui/main/challenge_icon.layout"
L6_83017 = L2_83013.class
local L7_83018 = require("client.actions.action_btn_challenge")
L6_83017 = L6_83017(L7_83018, require("client.actions.action_btn_challenge"))
L4_83015.btn = L6_83017
L4_83015.priority = 1
L4_83015.line = 1

function L6_83017(A0_83019)
  local L2_83020 = L4_83015.baseclass._init, A0_83019, "challenge"
  L2_83020(A0_83019, "challenge")
  local L3_83021 = A0_83019
end

L4_83015._init = L6_83017

function L6_83017(A0_83022)
  local L1_83023, L2_83024 = A0_83022:get(), A0_83022
  L2_83024 = L1_83023.state
  if L2_83024 ~= L1_83012.challenge_action_state.active then
    L2_83024 = L1_83023.state
    if L2_83024 ~= L1_83012.challenge_action_state.finished then
      goto lbl_60
    end
  end
  L2_83024 = nil
  if L1_83023.type == L1_83012.challenge_type.user then
    L2_83024 = require("window.challenge.top_modal")
    L2_83024():show()
  elseif L1_83023.type == L1_83012.challenge_type.guild then
    if L0_83011.instance.guild:is_joined() then
      L2_83024 = require("window.challenge.guild_top_modal")
      L2_83024():show()
    else
      L3_83014.show({
        text = TRSTR["challenge_guild.mb_no_participate"]
      })
    end
  else
    local L3_83025 = log.error, "unknown type of challenge"
    local L4_83026 = "unknown type of challenge", L1_83023.type
    L3_83025(L4_83026, L1_83023.type)
    local L5_83027 = L1_83023.type
  end
  ::lbl_60::
end

L4_83015.on_click = L6_83017

function L6_83017(A0_83028)
  local L1_83029 = L4_83015.baseclass.get, A0_83028
  L1_83029 = L1_83029(A0_83028)
  local L2_83030 = L0_83011.instance:server_time()
  if not L1_83029.state then
    L1_83029.state = L1_83012.challenge_action_state.disabled
  end
  if L1_83029.challenge then
    L1_83029.task_id = L1_83029.challenge.task_id
    L1_83029.is_champion = L1_83029.challenge.is_champion
  end
  L1_83029.icon = "quests_icons/challenge_icon.nxi"
  local L3_83031, L4_83032 = L0_83011.instance.model.actions.challenge.need_red_dot, L0_83011.instance.model.actions.challenge, L2_83030
  local L3_83031, L5_83033 = L3_83031(L4_83032, L2_83030), L2_83030
  L1_83029.need_notification = L3_83031
  return L1_83029
end

L4_83015.get = L6_83017

function L6_83017(A0_83034)
  local L1_83035 = A0_83034:get()
  if L1_83035.type == L1_83012.challenge_type.guild then
    local L2_83036, L3_83037 = L0_83011.instance.guild:is_joined(), L0_83011.instance.guild
    if not L2_83036 then
      L2_83036 = false
      return L2_83036
    end
  end
  L2_83036 = L1_83035.state
  L3_83037 = L1_83012.challenge_action_state
  L3_83037 = L3_83037.active
  L2_83036 = L2_83036 == L3_83037
  return L2_83036
end

L4_83015.need_show_btn = L6_83017

function L6_83017(A0_83038, A1_83039)
  local L2_83040 = A0_83038:get()
  local L4_83041 = A0_83038.additional_gui_update, A0_83038, A1_83039
  local L5_83042 = A0_83038, A1_83039, L2_83040
  L4_83041(L5_83042, A1_83039, L2_83040)
  local L6_83043 = A1_83039
end

L4_83015.additional_gui_setup = L6_83017

function L6_83017(A0_83044, A1_83045)
  local L2_83046 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_83044.main_btn_layout
  L2_83046 = L2_83046(MyGUI.LayoutManager.getInstancePtr(), A0_83044.main_btn_layout, "", A1_83045)
  L2_83046 = L2_83046[1]
  local L3_83047 = L2_83046.findWidget, L2_83046, "image"
  L3_83047 = L3_83047(L2_83046, "image")
  local L4_83048, L5_83049 = A0_83044:get(), A0_83044
  L5_83049 = L4_83048.icon
  local L9_83053 = L3_83047:findSkinWidget("icon"), application.resources:GetDelayedImage("gamedata/art/" .. L5_83049)
  L9_83053.image = application.resources:GetDelayedImage("gamedata/art/" .. L5_83049)
  L9_83053 = L2_83046.eventMouseButtonClick
  L9_83053(L2_83046, function()
    A0_83044:on_click()
    local L1_83056 = A0_83044.on_click
  end)
  L9_83053 = L4_83015.btn
  local L7_83051 = A0_83044, L2_83046
  local L9_83053, L8_83052 = L9_83053(L7_83051, L2_83046), L2_83046
  L8_83052 = L9_83053
  L7_83051 = L9_83053.update
  local L10_83054, L11_83055 = L4_83048, L0_83011.instance:server_time()
  L7_83051(L8_83052, L10_83054, L11_83055, L0_83011.instance:server_time())
  return L9_83053
end

L4_83015.create_gui_btn = L6_83017

function L6_83017(A0_83057, A1_83058, A2_83059)
  local L3_83060
  L3_83060 = A2_83059.active
  if not L3_83060 then
    L3_83060 = A0_83057._progress_label
    L3_83060.caption = TRSTR["challenge.finished"]
  end
end

L4_83015.additional_gui_update = L6_83017
return L4_83015
