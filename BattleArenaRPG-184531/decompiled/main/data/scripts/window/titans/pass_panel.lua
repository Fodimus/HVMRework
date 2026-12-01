local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.utils"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.story_event.pass_panel"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L4_1
L5_1 = L5_1(L6_1)

function L6_1(A0_2, A1_2)
  local L2_2, L3_2
  A0_2.layout = "ui/titans/pass_info_panel.layout"
  A0_2._window = A1_2
  A0_2.pass = nil
  L3_2 = A0_2
  L2_2 = A0_2.load
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.hide
  L2_2(L3_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.root
  L2_2.position = A1_2
end

L5_1.set_root_position = L6_1

function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "common_back"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L1_1.instance
  L4_2 = L4_2.model
  L4_2 = L4_2.titans_pve
  L5_2 = L2_1.titans_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = L2_1.titans_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L2_1.titans_settings
  L7_2 = L7_2.legend_pass_donate_id
  L9_2 = L4_2
  L8_2 = L4_2.get_pass
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "title"
  L9_2 = L9_2(L10_2, L11_2)
  L9_2.caption = "title"
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "pass_icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = nil
  if L8_2 ~= L7_2 then
    L12_2 = L2_1.titans_settings
    L12_2 = L12_2.all_pass_donate_id_full
    if L8_2 ~= L12_2 then
      L12_2 = L2_1.titans_settings
      L12_2 = L12_2.all_pass_donate_id_mid
      if L8_2 ~= L12_2 then
        L12_2 = L2_1.titans_settings
        L12_2 = L12_2.all_pass_donate_id_cheap
        if L8_2 ~= L12_2 then
          goto lbl_87
        end
      end
    end
  end
  L11_2 = L7_2
  L12_2 = "#ffea70"
  L13_2 = TRSTR
  L13_2 = L13_2["titans.pass_name_legend"]
  L12_2 = L12_2 .. L13_2
  L9_2.caption = L12_2
  L13_2 = L1_2
  L12_2 = L1_2.changeWidgetSkin
  L14_2 = "nx_pass_legend_back_small"
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "common_light"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = L12_2
  L12_2 = L12_2.changeWidgetSkin
  L14_2 = "nx_pass_light_legend"
  L12_2(L13_2, L14_2)
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "common_light"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = MyGUI
  L13_2 = L13_2.IntSize
  L14_2 = 150
  L15_2 = 240
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.size = L13_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "common_light"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = MyGUI
  L13_2 = L13_2.IntPoint
  L14_2 = -20
  L15_2 = 20
  L13_2 = L13_2(L14_2, L15_2)
  L12_2.position = L13_2
  L12_2 = application
  L12_2 = L12_2.resources
  L13_2 = L12_2
  L12_2 = L12_2.GetDelayedImage
  L14_2 = "gamedata/art/titans/icon_pass_legend.nxi"
  L12_2 = L12_2(L13_2, L14_2)
  L10_2.image = L12_2
  goto lbl_146
  ::lbl_87::
  if L8_2 == L6_2 then
    L11_2 = L6_2
    L12_2 = "#ffea70"
    L13_2 = TRSTR
    L13_2 = L13_2["titans.pass_name_advanced"]
    L12_2 = L12_2 .. L13_2
    L9_2.caption = L12_2
    L13_2 = L1_2
    L12_2 = L1_2.changeWidgetSkin
    L14_2 = "nx_pass_advanced_back_small"
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "common_light"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = L12_2
    L12_2 = L12_2.changeWidgetSkin
    L14_2 = "nx_pass_light_back1"
    L12_2(L13_2, L14_2)
    L12_2 = A0_2.root
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "common_light"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = MyGUI
    L13_2 = L13_2.IntPoint
    L14_2 = -2
    L15_2 = 8
    L13_2 = L13_2(L14_2, L15_2)
    L12_2.position = L13_2
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetDelayedImage
    L14_2 = "gamedata/art/titans/icon_pass_advanced.nxi"
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.image = L12_2
  elseif L8_2 == L5_2 then
    L11_2 = L5_2
    L12_2 = "#ffea70"
    L13_2 = TRSTR
    L13_2 = L13_2["titans_arena.pass_name"]
    L12_2 = L12_2 .. L13_2
    L9_2.caption = L12_2
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetDelayedImage
    L14_2 = "gamedata/art/titans/icon_pass.nxi"
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.image = L12_2
  else
    L12_2 = TRSTR
    L12_2 = L12_2["fortune.more_rewards"]
    L9_2.caption = L12_2
    L12_2 = application
    L12_2 = L12_2.resources
    L13_2 = L12_2
    L12_2 = L12_2.GetDelayedImage
    L14_2 = "gamedata/art/titans/icon_pass_silver.nxi"
    L12_2 = L12_2(L13_2, L14_2)
    L10_2.image = L12_2
  end
  ::lbl_146::
  L13_2 = A0_2
  L12_2 = A0_2.show
  L12_2(L13_2)
  L1_2.visible = true
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "common_light"
  L12_2 = L12_2(L13_2, L14_2)
  L12_2.visible = true
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "activate"
  L12_2 = L12_2(L13_2, L14_2)
  if not L11_2 then
    L13_2 = TRSTR
    L13_2 = L13_2["hero_skin.preview_skin"]
    L12_2.caption = L13_2
  else
    L13_2 = TRSTR
    L13_2 = L13_2["collection.rewards"]
    L12_2.caption = L13_2
  end
  L13_2 = L3_1.setup_button_click
  L14_2 = L12_2
  
  function L15_2()
    local L0_3, L1_3
    L0_3 = A0_2._window
    L1_3 = L0_3
    L0_3 = L0_3.show_pass_modal
    L0_3(L1_3)
  end
  
  L13_2(L14_2, L15_2)
end

L5_1.fill = L6_1
return L5_1
