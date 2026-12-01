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
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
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
  L4_2 = L4_2.titans_arena
  L5_2 = L2_1.titans_arena_settings
  L5_2 = L5_2.pass_donate_id
  L6_2 = L2_1.titans_arena_settings
  L6_2 = L6_2.advanced_pass_donate_id
  L7_2 = L2_1.titans_arena_settings
  L7_2 = L7_2.legend_pass_donate_id
  L9_2 = L4_2
  L8_2 = L4_2.have_common_pass
  L10_2 = L3_2
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L4_2
  L9_2 = L4_2.has_advance_donate_pass
  L11_2 = L3_2
  L9_2 = L9_2(L10_2, L11_2)
  L11_2 = L4_2
  L10_2 = L4_2.has_legend_donate_pass
  L12_2 = L3_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = A0_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "title"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2.caption = "title"
  L12_2 = nil
  if L10_2 then
    L12_2 = L7_2
    L13_2 = "#ffea70"
    L14_2 = TRSTR
    L14_2 = L14_2["titans_arena.pass_name_legend"]
    L13_2 = L13_2 .. L14_2
    L11_2.caption = L13_2
  elseif L9_2 then
    L12_2 = L6_2
    L13_2 = "#ffea70"
    L14_2 = TRSTR
    L14_2 = L14_2["titans_arena.pass_name_advanced"]
    L13_2 = L13_2 .. L14_2
    L11_2.caption = L13_2
  elseif L8_2 then
    L12_2 = L5_2
    L13_2 = "#ffea70"
    L14_2 = TRSTR
    L14_2 = L14_2["titans_arena.pass_name"]
    L13_2 = L13_2 .. L14_2
    L11_2.caption = L13_2
  else
    L13_2 = TRSTR
    L13_2 = L13_2["fortune.more_rewards"]
    L11_2.caption = L13_2
  end
  L14_2 = A0_2
  L13_2 = A0_2.show
  L13_2(L14_2)
  L1_2.visible = true
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "common_light"
  L13_2 = L13_2(L14_2, L15_2)
  L13_2.visible = true
  L13_2 = A0_2.root
  L14_2 = L13_2
  L13_2 = L13_2.findWidget
  L15_2 = "pass_icon"
  L13_2 = L13_2(L14_2, L15_2)
  L15_2 = A0_2
  L14_2 = A0_2.pass_icon
  L16_2 = L12_2
  L14_2 = L14_2(L15_2, L16_2)
  L13_2.image = L14_2
  L14_2 = A0_2.root
  L15_2 = L14_2
  L14_2 = L14_2.findWidget
  L16_2 = "activate"
  L14_2 = L14_2(L15_2, L16_2)
  if not L12_2 then
    L15_2 = TRSTR
    L15_2 = L15_2["hero_skin.preview_skin"]
    L14_2.caption = L15_2
  else
    L15_2 = TRSTR
    L15_2 = L15_2["collection.rewards"]
    L14_2.caption = L15_2
  end
  L15_2 = L3_1.setup_button_click
  L16_2 = L14_2
  
  function L17_2()
    local L0_3, L1_3
    L0_3 = A0_2._window
    L1_3 = L0_3
    L0_3 = L0_3.show_pass_modal
    L0_3(L1_3)
  end
  
  L15_2(L16_2, L17_2)
end

L5_1.fill = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = nil
  L3_2 = L2_1.titans_arena_settings
  L3_2 = L3_2.pass_donate_id
  if A1_2 == L3_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/titans_arena/icon_pass.nxi"
    L3_2 = L3_2(L4_2, L5_2)
    L2_2 = L3_2
  else
    L3_2 = L2_1.titans_arena_settings
    L3_2 = L3_2.advanced_pass_donate_id
    if A1_2 == L3_2 then
      L3_2 = application
      L3_2 = L3_2.resources
      L4_2 = L3_2
      L3_2 = L3_2.GetDelayedImage
      L5_2 = "gamedata/art/titans_arena/icon_pass_advanced.nxi"
      L3_2 = L3_2(L4_2, L5_2)
      L2_2 = L3_2
    else
      L3_2 = L2_1.titans_arena_settings
      L3_2 = L3_2.legend_pass_donate_id
      if A1_2 == L3_2 then
        L3_2 = application
        L3_2 = L3_2.resources
        L4_2 = L3_2
        L3_2 = L3_2.GetDelayedImage
        L5_2 = "gamedata/art/titans_arena/icon_pass_legend.nxi"
        L3_2 = L3_2(L4_2, L5_2)
        L2_2 = L3_2
      else
        L3_2 = application
        L3_2 = L3_2.resources
        L4_2 = L3_2
        L3_2 = L3_2.GetDelayedImage
        L5_2 = "gamedata/art/titans_arena/icon_pass_silver.nxi"
        L3_2 = L3_2(L4_2, L5_2)
        L2_2 = L3_2
      end
    end
  end
  L3_2 = L2_2
  L4_2 = true
  return L3_2, L4_2
end

L5_1.pass_icon = L6_1
return L5_1
