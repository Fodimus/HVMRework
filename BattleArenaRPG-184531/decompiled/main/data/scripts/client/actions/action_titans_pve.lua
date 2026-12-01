local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.scene_manager"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L0_1.class
L5_1 = require
L6_1 = "client.actions.action_with_btn"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L4_1.main_btn_layout = "ui/main/action_icon.layout"
L4_1.priority = 1
L4_1.place_area = "low_actions_place"

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "titans_pve"
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_1.current_scene
    if L2_2 then
      L2_2 = L1_1.current_scene
      L2_2 = L2_2.name
      if L2_2 ~= "TitansHomeScene" then
        L2_2 = L1_1.current_scene
        L2_2 = L2_2.name
        if L2_2 ~= "TitansPveScene" then
          goto lbl_25
        end
      end
      L2_2 = require
      L3_2 = "window.choose_pass.choose_titans_pass_modal"
      L2_2 = L2_2(L3_2)
      L3_2 = L2_2
      L3_2 = L3_2()
      L5_2 = L3_2
      L4_2 = L3_2.show
      L4_2(L5_2)
      goto lbl_29
      ::lbl_25::
      L2_2 = L1_1
      L3_2 = L2_2
      L2_2 = L2_2.present
      L4_2 = "TitansHomeScene"
      L2_2(L3_2, L4_2)
    end
  end
  ::lbl_29::
end

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = L1_1.current_scene
    if L2_2 then
      L2_2 = L1_1.current_scene
      L2_2 = L2_2.name
      if L2_2 ~= "TitansHomeScene" then
        L2_2 = L1_1.current_scene
        L2_2 = L2_2.name
        if L2_2 ~= "TitansPveScene" then
          goto lbl_21
        end
      end
      L2_2 = A0_2.hide_gui
      L2_2 = not L2_2
      do return L2_2 end
      goto lbl_23
      ::lbl_21::
      L2_2 = false
      return L2_2
    end
  end
  ::lbl_23::
  L2_2 = false
  return L2_2
end

L4_1.need_show_btn = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if not L2_2 then
    return L1_2
  end
  L2_2 = L2_1.instance
  L4_2 = L2_2
  L3_2 = L2_2.server_time
  L3_2 = L3_2(L4_2)
  L4_2 = L2_2.model
  L4_2 = L4_2.titans_pve
  L5_2 = L4_2
  L4_2 = L4_2.get_pass
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = L3_1.titans_settings
    L5_2 = L5_2.legend_pass_donate_id
    if L4_2 ~= L5_2 then
      L5_2 = L3_1.titans_settings
      L5_2 = L5_2.all_pass_donate_id_full
      if L4_2 ~= L5_2 then
        L5_2 = L3_1.titans_settings
        L5_2 = L5_2.all_pass_donate_id_mid
        if L4_2 ~= L5_2 then
          L5_2 = L3_1.titans_settings
          L5_2 = L5_2.all_pass_donate_id_cheap
          if L4_2 ~= L5_2 then
            goto lbl_37
          end
        end
      end
    end
    L1_2.icon = "titans/icon_legend.nxi"
    goto lbl_44
    ::lbl_37::
    L5_2 = L3_1.titans_settings
    L5_2 = L5_2.advanced_pass_donate_id
    if L4_2 == L5_2 then
      L1_2.icon = "titans/icon_advance.nxi"
    else
      L1_2.icon = "titans/icon_gold.nxi"
    end
  end
  ::lbl_44::
  return L1_2
end

L4_1.get = L5_1

function L5_1(A0_2, A1_2, A2_2)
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

L4_1.additional_gui_update = L5_1
return L4_1
