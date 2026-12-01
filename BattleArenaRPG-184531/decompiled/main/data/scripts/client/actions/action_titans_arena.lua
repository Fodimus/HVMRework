local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "client.context"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.scene_manager"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = require
L5_1 = "client.actions.action_with_btn"
L4_1, L5_1 = L4_1(L5_1)
L3_1 = L3_1(L4_1, L5_1)
L3_1.main_btn_layout = "ui/main/action_icon.layout"
L3_1.priority = 0.9
L3_1.place_area = "low_actions_place"

function L4_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "titans_arena"
  L1_2(L2_2, L3_2)
end

L3_1._init = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L2_1.current_scene
    if L2_2 then
      L2_2 = L2_1.current_scene
      L2_2 = L2_2.name
      if L2_2 == "TitansHomeScene" then
        L2_2 = require
        L3_2 = "window.choose_pass.choose_titans_arena_pass_modal"
        L2_2 = L2_2(L3_2)
        L3_2 = L2_2
        L3_2 = L3_2()
        L5_2 = L3_2
        L4_2 = L3_2.show
        L4_2(L5_2)
      else
        L2_2 = L2_1
        L3_2 = L2_2
        L2_2 = L2_2.present
        L4_2 = "TitansArenaScene"
        L2_2(L3_2, L4_2)
      end
    end
  end
end

L3_1.on_click = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = L3_1.baseclass
  L2_2 = L2_2.get
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.titans_arena
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L6_2 = L3_2
    L5_2 = L3_2.server_time
    L5_2 = L5_2(L6_2)
  end
  L7_2 = L4_2
  L6_2 = L4_2.has_legend_donate_pass
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L2_2.icon = "titans_arena/icon_legend.nxi"
  else
    L7_2 = L4_2
    L6_2 = L4_2.has_advance_donate_pass
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L2_2.icon = "titans_arena/icon_advance.nxi"
    else
      L7_2 = L4_2
      L6_2 = L4_2.get_pass
      L8_2 = L5_2
      L6_2 = L6_2(L7_2, L8_2)
      if L6_2 then
        L2_2.icon = "titans_arena/icon_gold.nxi"
      else
        L2_2.icon = "titans_arena/icon_common.nxi"
      end
    end
  end
  L6_2 = TRSTR
  L6_2 = L6_2["action.titans_arena.title"]
  L2_2.override_title = L6_2
  L6_2 = TRSTR
  L6_2 = L6_2["action.titans_arena.text"]
  L2_2.override_text = L6_2
  return L2_2
end

L3_1.get = L4_1

function L4_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L2_1.current_scene
    if L2_2 then
      L2_2 = L2_1.current_scene
      L2_2 = L2_2.name
      if L2_2 == "TitansHomeScene" then
        L2_2 = true
        return L2_2
      else
        L2_2 = false
        return L2_2
      end
    end
  end
  L2_2 = false
  return L2_2
end

L3_1.need_show_btn = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "image"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findSkinWidget
  L6_2 = "icon"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2.icon
  L6_2 = application
  L6_2 = L6_2.resources
  L7_2 = L6_2
  L6_2 = L6_2.GetDelayedImage
  L8_2 = "gamedata/art/"
  L9_2 = L5_2
  L8_2 = L8_2 .. L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L4_2.image = L6_2
end

L3_1.additional_gui_update = L4_1
return L3_1
