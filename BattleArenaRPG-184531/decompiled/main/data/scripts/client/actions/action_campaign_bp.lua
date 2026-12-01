local L0_82969, L4_82973 = require, "utils.common"
L0_82969 = L0_82969(L4_82973)
L4_82973 = require
local L4_82973, L2_82971 = L4_82973("utils.animation"), "utils.animation"
L2_82971 = require
local L2_82971, L3_82972 = L2_82971("client.context"), "client.context"
L3_82972 = L0_82969.class
local L5_82974 = require("client.actions.action_with_btn")
L3_82972 = L3_82972(L5_82974, require("client.actions.action_with_btn"))
L3_82972.main_btn_layout = "ui/main/action_action_campaign_bp_icon.layout"
L3_82972.priority = 0.5

function L5_82974(A0_82975)
  local L2_82976 = L3_82972.baseclass._init, A0_82975, "campaign_bp"
  L2_82976(A0_82975, "campaign_bp")
  local L3_82977 = A0_82975
end

L3_82972._init = L5_82974

function L5_82974(A0_82978)
  local L1_82979, L2_82980, L3_82981 = A0_82978:get(), A0_82978, nil
  L2_82980 = L1_82979.active
  if L2_82980 then
    L2_82980 = L2_82971.instance
    L2_82980 = L2_82980.model
    L2_82980 = L2_82980.campaign_battle_pass
    L3_82981 = nil
    if L2_82980.info.version == 2 then
      L3_82981 = require("window.campaign_bp.campaign_bp_v2_modal")
    elseif L2_82980.info.version == 3 then
      L3_82981 = require("window.campaign_bp.campaign_bp_v3_modal")
    elseif L2_82980.info.version == 4 then
      L3_82981 = require("window.campaign_bp.campaign_bp_v4_modal")
    else
      L3_82981 = require("window.campaign_bp.campaign_bp_modal")
    end
    local L4_82982 = L3_82981()
    L4_82982:show()
    local L5_82983, L6_82984 = L4_82982.show, L4_82982
    return L4_82982
  end
end

L3_82972.on_click = L5_82974

function L5_82974(A0_82985)
  local L1_82986, L2_82987 = A0_82985:get(), A0_82985
  L2_82987 = L1_82986.active
  return L2_82987
end

L3_82972.need_show_btn = L5_82974

function L5_82974(A0_82988)
  local L1_82989 = L3_82972.baseclass.get, A0_82988
  local L1_82989, L2_82990 = L1_82989(A0_82988), A0_82988
  L2_82990 = L1_82989.active
  if not L2_82990 then
    return L1_82989
  end
  L2_82990 = L2_82971.instance
  L2_82990 = L2_82990.model
  L2_82990 = L2_82990.campaign_battle_pass
  local L3_82991 = L2_82971.instance.available:get_user_campaign_stars()
  local L6_82994 = L2_82990:has_reward(L3_82991)
  L1_82989.need_notification = L6_82994
  L6_82994 = L2_82990.all_taken
  local L6_82994, L5_82993 = L6_82994(L2_82990), L2_82990
  if L6_82994 then
    L1_82989.active = false
    L1_82989.start_at = nil
  end
  return L1_82989
end

L3_82972.get = L5_82974

function L5_82974(A0_82995, A1_82996)
  local L2_82997 = MyGUI.LayoutManager.getInstancePtr().loadLayout, MyGUI.LayoutManager.getInstancePtr(), A0_82995.main_btn_layout
  L2_82997 = L2_82997(MyGUI.LayoutManager.getInstancePtr(), A0_82995.main_btn_layout, "", A1_82996)
  L2_82997 = L2_82997[1]
  local L3_82998 = L2_82997.findWidget, L2_82997, "scene"
  L3_82998 = L3_82998(L2_82997, "scene")
  if not L3_82998.object then
    Sandbox.ContainerMask().Mode = Sandbox.MaskMode.MASK_MODE_ALPHA
    Sandbox.ContainerMask().Image = images.campaign_bp.mask
    Sandbox.ContainerMask().Rect = {
      0,
      0,
      L3_82998.width,
      L3_82998.height
    }
    local L8_83003 = L1_82970.load_skeleton_animation({
      skelet = "/images/animations/campaign_bp_scroll.nxa",
      scale = 0.5
    }), Sandbox.Container(), Sandbox.ContainerMask(), Sandbox.ImageBox(), images.campaign_bp.frame, images.campaign_bp.frame.Texture
    Sandbox.ImageBox().Texture = images.campaign_bp.frame.Texture
    local L13_83008 = Sandbox.Container(), Sandbox.ContainerMask(), Sandbox.ImageBox(), images.campaign_bp.frame, L0_82969.new, {
      Sandbox.SpriteBox(),
      Image = Sandbox.ImageBox(),
      Pos = {0, 0},
      Size = {
        L3_82998.width,
        L3_82998.height
      }
    }, Sandbox.SpriteBox(), {
      L3_82998.width,
      L3_82998.height
    }, L3_82998.width, L3_82998.height
    local L14_83009 = Sandbox.ContainerMask()
    local L11_83006 = Sandbox.ImageBox(), images.campaign_bp.frame, L0_82969.new({
      Sandbox.SpriteBox(),
      Image = Sandbox.ImageBox(),
      Pos = {0, 0},
      Size = {
        L3_82998.width,
        L3_82998.height
      }
    }), L13_83008.AddObject, L13_83008, L0_82969.new({
      Sandbox.SpriteBox(),
      Image = Sandbox.ImageBox(),
      Pos = {0, 0},
      Size = {
        L3_82998.width,
        L3_82998.height
      }
    })
    local L12_83007 = images.campaign_bp.frame, L0_82969.new({
      Sandbox.SpriteBox(),
      Image = Sandbox.ImageBox(),
      Pos = {0, 0},
      Size = {
        L3_82998.width,
        L3_82998.height
      }
    }), L13_83008:AddObject((L0_82969.new({
      Sandbox.SpriteBox(),
      Image = Sandbox.ImageBox(),
      Pos = {0, 0},
      Size = {
        L3_82998.width,
        L3_82998.height
      }
    })))
    L3_82998.object = L13_83008
  end
  L13_83008 = L2_82997
  L8_83003 = L2_82997.eventMouseButtonClick
  
  function L14_83009()
    A0_82995:on_click()
    local L1_83010 = A0_82995.on_click
  end
  
  L8_83003(L13_83008, L14_83009)
  L8_83003 = A0_82995.btn
  L13_83008 = A0_82995
  L14_83009 = L2_82997
  return L8_83003(L13_83008, L14_83009)
end

L3_82972.create_gui_btn = L5_82974
return L3_82972
