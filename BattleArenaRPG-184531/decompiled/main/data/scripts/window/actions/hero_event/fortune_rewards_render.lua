local L0_210716, L7_210723 = require, "utils.common"
L0_210716 = L0_210716(L7_210723)
L7_210723 = require
local L7_210723, L2_210718 = L7_210723("client.context"), "client.context"
L2_210718 = require
local L2_210718, L3_210719 = L2_210718("model.hero"), "model.hero"
L3_210719 = require
local L3_210719, L4_210720 = L3_210719("ui.hero_cell"), "ui.hero_cell"
L4_210720 = require
local L4_210720, L5_210721 = L4_210720("ui.string"), "ui.string"
L5_210721 = require
L5_210721 = L5_210721("client.utils")
local L6_210722 = L0_210716.class()

function L6_210722._init(A0_210724, A1_210725, A2_210726)
  local L3_210727, L4_210728, L5_210729
  L3_210727 = A1_210725.type
  A0_210724.type = L3_210727
  A0_210724.modifier = A2_210726
  L3_210727 = 1.5
  L4_210728 = 2
  L5_210729 = {62, 62}
  A0_210724.icon_size = L5_210729
  L5_210729 = {
    A0_210724.icon_size[1] * L3_210727,
    A0_210724.icon_size[2] * L3_210727
  }
  local L6_210730, L7_210731 = A0_210724.fill_layout, A0_210724, A1_210725
  L6_210730, L7_210731 = L6_210730(L7_210731, A1_210725)
  A0_210724._icon = L6_210730
  A0_210724._real_size = L5_210729
  A0_210724:render()
  if L7_210731 then
    A0_210724._tetx_real_size = {
      62 * L4_210728,
      20 * L4_210728
    }
    L7_210731:render()
    L7_210731.image:SetSize(A0_210724._tetx_real_size[1], A0_210724._tetx_real_size[2])
    L7_210731.image.Hotspot = {
      A0_210724._tetx_real_size[1] * 0.5,
      A0_210724._tetx_real_size[1] * 0.5
    }
    A0_210724._text = L7_210731
  end
  if not A0_210724._icon:findSkinWidget("icon") then
    local L8_210732 = A0_210724._icon.findSkinWidget, A0_210724._icon, "normal_icon"
    L8_210732 = L8_210732(A0_210724._icon, "normal_icon")
  end
  if not L8_210732 then
    local L9_210733, L10_210734 = A0_210724._icon.findSkinWidget, A0_210724._icon, "hero_icon"
    local L9_210733, L11_210735 = L9_210733(L10_210734, "hero_icon"), "hero_icon"
    L8_210732 = L9_210733
  end
  A0_210724._image_w = L8_210732
end

function L6_210722.fill_layout(A0_210736, A1_210737)
  local L2_210738, L3_210739, L4_210740, L5_210741, L6_210742, L7_210743, L8_210744
  L2_210738 = nil
  L3_210739 = nil
  L4_210740 = nil
  L5_210741 = "x"
  L6_210742 = ""
  L7_210743 = nil
  L8_210744 = A1_210737.type
  if L8_210744 == "he_coins" then
    L8_210744 = "ui/actions/hero_event/fortune_render_relic.layout"
    L2_210738 = Sandbox.mygui.RenderManager.getInstancePtr():renderLayout(A0_210736.icon_size, L8_210744)
    L2_210738:findSkinWidget("hero_frame").colour = "#91ff1c"
    L2_210738:findSkinWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/hero_event/recover_buff_5.nxi")
    L3_210739 = A1_210737.buff_def.arg
    if A0_210736.modifier > 1 then
      L3_210739 = L3_210739 * A0_210736.modifier
      L7_210743 = L5_210721.colors.attrib_base
    end
  else
    L8_210744 = A1_210737.type
    if L8_210744 == "relic" then
      L8_210744 = "ui/actions/hero_event/fortune_render_relic.layout"
      L2_210738 = Sandbox.mygui.RenderManager.getInstancePtr():renderLayout(A0_210736.icon_size, L8_210744)
      if A1_210737.buff_id then
      else
        L2_210738:findSkinWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/hero_event/unknown_relic.nxi")
      end
      if A1_210737.slot_type == "positive" then
        L3_210739 = 1
      else
        L3_210739 = -1
        L5_210741 = ""
      end
    else
      L8_210744 = A1_210737.type
      if L8_210744 == "tag" then
        L8_210744 = "ui/actions/hero_event/fortune_render_tag.layout"
        L2_210738 = Sandbox.mygui.RenderManager.getInstancePtr():renderLayout(A0_210736.icon_size, L8_210744)
        if A1_210737.buff_id then
        else
          L2_210738:findSkinWidget("normal_icon").image = images.icons.tags.unknow_2_big
        end
        if A1_210737.slot_type == "positive" then
          L3_210739 = 1
        else
          L3_210739 = -1
          L5_210741 = ""
        end
      else
        L8_210744 = A1_210737.type
        if L8_210744 == "health" then
          L8_210744 = "ui/actions/hero_event/fortune_render_relic.layout"
          L2_210738 = Sandbox.mygui.RenderManager.getInstancePtr():renderLayout(A0_210736.icon_size, L8_210744)
          if A1_210737.slot_type == "positive" then
            L2_210738:findSkinWidget("hero_frame").colour = "#91ff1c"
            L2_210738:findSkinWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/hero_event/recover_buff_3.nxi")
            L3_210739 = A1_210737.buff_def.arg
          else
            L2_210738:findSkinWidget("hero_frame").colour = "#ff2400"
            L2_210738:findSkinWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/hero_event/debuff_health.nxi")
            L3_210739 = -1 * A1_210737.buff_def.arg
          end
          L5_210741 = ""
          L6_210742 = "%"
        else
          L8_210744 = A1_210737.type
          if L8_210744 == "energy" then
            L8_210744 = "ui/actions/hero_event/fortune_render_relic.layout"
            L2_210738 = Sandbox.mygui.RenderManager.getInstancePtr():renderLayout(A0_210736.icon_size, L8_210744)
            if A1_210737.slot_type == "positive" then
              L2_210738:findSkinWidget("hero_frame").colour = "#91ff1c"
              L2_210738:findSkinWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/hero_event/recover_buff_2.nxi")
              L3_210739 = A1_210737.buff_def.arg
            else
              L2_210738:findSkinWidget("hero_frame").colour = "#ff2400"
              L2_210738:findSkinWidget("icon").image = application.resources:GetDelayedImage("gamedata/art/hero_event/debuff_energy.nxi")
              L3_210739 = -1 * A1_210737.buff_def.arg
            end
            L5_210741 = ""
            L6_210742 = "%"
          else
            L8_210744 = A1_210737.type
            if L8_210744 == "hire" then
              L8_210744 = "ui/actions/hero_event/fortune_render_hire.layout"
              L2_210738 = Sandbox.mygui.RenderManager.getInstancePtr():renderLayout(A0_210736.icon_size, L8_210744)
              L3_210739 = 1
            end
          end
        end
      end
    end
  end
  if L3_210739 then
    L8_210744 = "ui/actions/hero_event/fortune_render_text.layout"
    local L9_210745 = Sandbox.mygui.RenderManager.getInstancePtr().renderLayout, Sandbox.mygui.RenderManager.getInstancePtr(), {62, 20}
    L9_210745 = L9_210745(Sandbox.mygui.RenderManager.getInstancePtr(), {62, 20}, L8_210744)
    L4_210740 = L9_210745
    if 0 < L3_210739 then
      L9_210745 = ""
      if L9_210745 then
        goto lbl_275
      end
    end
    L9_210745 = "#ff4c4c"
    ::lbl_275::
    if L7_210743 then
      L9_210745 = L7_210743
    end
    local L10_210746 = L4_210740.findWidget, L4_210740, "value"
    L10_210746 = L10_210746(L4_210740, "value")
    local L11_210747 = L9_210745, L5_210741
    local L12_210748 = L5_210741, L4_210720.int_to_string
    local L13_210749 = L4_210720.int_to_string(L3_210739), L6_210742
    local L11_210747, L14_210750 = L11_210747 .. L12_210748 .. L13_210749 .. L6_210742, L6_210742
    L10_210746.caption = L11_210747
  end
  L8_210744 = L2_210738
  L9_210745 = L4_210740
  return L8_210744, L9_210745
end

function L6_210722.discard(A0_210751)
  local L1_210752
  A0_210751._icon = nil
  L1_210752 = A0_210751._text
  if L1_210752 then
    A0_210751._text = nil
  end
end

function L6_210722.render(A0_210753)
  if not A0_210753._icon then
    return
  end
  A0_210753._icon:render()
  if A0_210753._real_size then
    local L1_210754, L2_210755 = A0_210753._icon.image.SetSize, A0_210753._icon.image, A0_210753._real_size
    local L3_210756 = A0_210753._real_size[1], A0_210753._real_size
    L1_210754(L2_210755, L3_210756, A0_210753._real_size[2])
    local L4_210757 = A0_210753._real_size[2]
    L1_210754 = A0_210753._icon
    L1_210754 = L1_210754.image
    L2_210755 = {L3_210756, L4_210757}
    L3_210756 = A0_210753._real_size
    L3_210756 = L3_210756[1]
    L3_210756 = L3_210756 * 0.5
    L4_210757 = A0_210753._real_size
    L4_210757 = L4_210757[2]
    L4_210757 = L4_210757 * 0.5
    L1_210754.Hotspot = L2_210755
  end
end

function L6_210722.is_ready(A0_210758)
  if not A0_210758._icon then
    return true
  end
  local L3_210761 = A0_210758._image_w:isTypeOf("DelayedMaskImageWidget")
  if L3_210761 then
    L3_210761 = A0_210758._image_w
    L3_210761 = L3_210761.IsBusy
    local L3_210761, L2_210760 = L3_210761(L3_210761), L3_210761
    L3_210761 = not L3_210761
    return L3_210761
  end
  L3_210761 = true
  return L3_210761
end

function L6_210722.start(A0_210762, A1_210763)
  local L4_210766 = A0_210762._icon
  if not A0_210762._icon then
    return
  end
  L4_210766 = A1_210763.AddThread
  local L3_210765 = A1_210763, function()
    local L2_210769 = A0_210762._image_w:isTypeOf("DelayedMaskImageWidget")
    if L2_210769 then
      L2_210769 = log
      L2_210769 = L2_210769.info
      L2_210769("fortune_wheel check DelayedMaskImageWidget")
      while true do
        L2_210769 = A0_210762._icon
        if L2_210769 then
          L2_210769 = A0_210762
          L2_210769 = L2_210769.is_ready
          L2_210769 = L2_210769(L2_210769)
          if L2_210769 then
            break
          end
        end
        L2_210769 = log
        L2_210769 = L2_210769.info
        L2_210769("fortune_wheel wait DelayedMaskImageWidget")
        L2_210769 = L0_210716.pause
        L2_210769(0.1)
        L2_210769 = A0_210762
        L2_210769 = L2_210769.render
        L2_210769(L2_210769)
      end
    end
    L2_210769 = A0_210762
    L2_210769 = L2_210769.render
    L2_210769(L2_210769)
    local L1_210768 = L2_210769
  end
  L4_210766(L3_210765, function()
    local L2_210769 = A0_210762._image_w:isTypeOf("DelayedMaskImageWidget")
    if L2_210769 then
      L2_210769 = log
      L2_210769 = L2_210769.info
      L2_210769("fortune_wheel check DelayedMaskImageWidget")
      while true do
        L2_210769 = A0_210762._icon
        if L2_210769 then
          L2_210769 = A0_210762
          L2_210769 = L2_210769.is_ready
          L2_210769 = L2_210769(L2_210769)
          if L2_210769 then
            break
          end
        end
        L2_210769 = log
        L2_210769 = L2_210769.info
        L2_210769("fortune_wheel wait DelayedMaskImageWidget")
        L2_210769 = L0_210716.pause
        L2_210769(0.1)
        L2_210769 = A0_210762
        L2_210769 = L2_210769.render
        L2_210769(L2_210769)
      end
    end
    L2_210769 = A0_210762
    L2_210769 = L2_210769.render
    L2_210769(L2_210769)
    local L1_210768 = L2_210769
  end)
end

return L6_210722
