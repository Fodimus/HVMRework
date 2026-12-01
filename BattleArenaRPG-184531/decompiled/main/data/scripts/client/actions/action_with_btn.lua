local L0_85594, L3_85597 = require, "utils.common"
L0_85594 = L0_85594(L3_85597)
L3_85597 = require
local L3_85597, L2_85596 = L3_85597("ui.string"), "ui.string"
L2_85596 = L0_85594.class
local L4_85598 = require("client.actions.action_base")
L2_85596 = L2_85596(L4_85598, require("client.actions.action_base"))
L4_85598 = L0_85594.class
local L5_85599 = require("client.actions.action_btn")
L4_85598 = L4_85598(L5_85599, require("client.actions.action_btn"))
L2_85596.btn = L4_85598

function L4_85598(A0_85600, A1_85601)
  local L2_85602 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_85600.main_btn_layout
  L2_85602 = L2_85602(MyGUI.LayoutManager.getInstancePtr(), A0_85600.main_btn_layout, "", A1_85601)
  L2_85602 = L2_85602[1]
  local L3_85603 = L2_85602.findWidget, L2_85602, "image"
  L3_85603 = L3_85603(L2_85602, "image")
  local L4_85604 = L3_85603.findSkinWidget, L3_85603, "icon"
  L4_85604 = L4_85604(L3_85603, "icon")
  local L5_85605 = L3_85603.findSkinWidget, L3_85603, "add_icon"
  L5_85605 = L5_85605(L3_85603, "add_icon")
  local L6_85606 = A0_85600:get()
  L6_85606 = L6_85606.icon
  if L6_85606 then
    local L11_85611 = L1_85595.split(",", L6_85606), application.resources.GetImage, application.resources, "gamedata/art/" .. L1_85595.split(",", L6_85606)[1]
    L4_85604.image = application.resources:GetImage("gamedata/art/" .. L1_85595.split(",", L6_85606)[1])
    if L11_85611[2] then
      L5_85605.texture = "gamedata/art/" .. L11_85611[2]
    end
  end
  L11_85611 = L2_85602.eventMouseButtonClick
  L11_85611(L2_85602, function()
    A0_85600:on_click()
    local L1_85612 = A0_85600.on_click
  end)
  L11_85611 = A0_85600.additional_gui_setup
  if L11_85611 then
    L11_85611 = A0_85600.additional_gui_setup
    L11_85611(A0_85600, L2_85602)
  end
  L11_85611 = A0_85600.btn
  local L8_85608 = A0_85600, L2_85602
  do return L11_85611(L8_85608, L2_85602) end
  local L9_85609 = L2_85602
end

L2_85596.create_gui_btn = L4_85598
return L2_85596
