local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1
L0_1 = require
L1_1 = "client.context"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.common"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.constants"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.defs"
L3_1 = L3_1(L4_1)
L4_1 = L1_1.class
L5_1 = require
L6_1 = "client.actions.action_with_btn"
L5_1, L6_1 = L5_1(L6_1)
L4_1 = L4_1(L5_1, L6_1)
L4_1.main_btn_layout = "ui/main/action_artifact_icon.layout"
L4_1.priority = 13

function L5_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = "skin_artifact"
  L1_2(L2_2, L3_2)
end

L4_1._init = L5_1

function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "artifact_item"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = require
  L4_2 = "ui.item_cell"
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.fill_layout
  L5_2 = L2_2
  L6_2 = 100001
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.get
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.need_notification
  L4_2 = not L4_2
  L2_2.visible = L4_2
end

L4_1.additional_gui_setup = L5_1

function L5_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "artifact_item"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A2_2.need_notification
  L4_2 = not L4_2
  L3_2.visible = L4_2
end

L4_1.additional_gui_update = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if L2_2 then
    L2_2 = require
    L3_2 = "window.actions.skins_artifact_action"
    L2_2 = L2_2(L3_2)
    L3_2 = L2_2
    L3_2 = L3_2()
    L5_2 = L3_2
    L4_2 = L3_2.show
    L4_2(L5_2)
  end
end

L4_1.on_click = L5_1

function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L4_1.baseclass
  L1_2 = L1_2.get
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  if not L2_2 then
    return L1_2
  end
  L2_2 = L0_1.instance
  L2_2 = L2_2.model
  L2_2 = L2_2.actions
  L2_2 = L2_2.skin_artifact
  L4_2 = L2_2
  L3_2 = L2_2.get_donate_skins
  L3_2 = L3_2(L4_2)
  L4_2 = #L3_2
  L5_2 = L1_2.sale_def
  L5_2 = #L5_2
  L4_2 = L4_2 >= L5_2
  L5_2 = ipairs
  L6_2 = L1_2.sale_def
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.type
    L11_2 = L2_1.skin_types
    L11_2 = L11_2.epic
    if L10_2 == L11_2 then
      L10_2 = L3_1.skins
      L10_2 = L10_2.by_id
      L11_2 = L9_2.skin_id
      L10_2 = L10_2[L11_2]
      if L10_2 then
        L11_2 = "avatar/"
        L12_2 = L10_2.icon
        L13_2 = ".jpg"
        L11_2 = L11_2 .. L12_2 .. L13_2
        L1_2.icon = L11_2
        break
      end
    end
  end
  L5_2 = not L4_2
  L1_2.active = L5_2
  return L1_2
end

L4_1.get = L5_1

function L5_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.get
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.active
  return L2_2
end

L4_1.need_show_btn = L5_1
return L4_1
