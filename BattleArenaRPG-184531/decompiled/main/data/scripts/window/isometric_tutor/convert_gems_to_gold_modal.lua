local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.vip.convert_gems_to_gold_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "ui.actions"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.context"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.scene_manager"
L5_1 = L5_1(L6_1)
L6_1 = L0_1.class
L7_1 = L2_1
L6_1 = L6_1(L7_1)

function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = A0_2.sell_count
  L3_2 = A0_2.step_gems
  L2_2 = L2_2 * L3_2
  L3_2 = L4_1.instance
  L3_2 = L3_2.model
  L3_2 = L3_2.user
  L3_2 = L3_2.resources
  L3_2 = L3_2.gems
  if L2_2 <= L3_2 then
    L3_2 = L1_1.convert_gems_to_gold
    L4_2 = {}
    L4_2.amount = L2_2
    L3_2 = L3_2(L4_2)
    L4_2 = L4_1.instance
    L5_2 = L4_2
    L4_2 = L4_2.execute_drop
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
    if not L4_2 then
      return
    end
    L5_2 = L4_2.get_locker
    if L5_2 then
      L6_2 = L4_2
      L5_2 = L4_2.get_locker
      L7_2 = "gold"
      L5_2 = L5_2(L6_2, L7_2)
    end
    if L5_2 then
      L6_2 = L5_1.current_scene
      if L6_2 then
        L6_2 = A0_2._callback
        if not L6_2 then
          L7_2 = L4_2
          L6_2 = L4_2.remove_locker
          L8_2 = L5_2
          L6_2(L7_2, L8_2)
          L6_2 = A0_2.root
          L7_2 = L6_2
          L6_2 = L6_2.findWidget
          L8_2 = "icon"
          L6_2 = L6_2(L7_2, L8_2)
          L7_2 = L5_1.current_scene
          L8_2 = L7_2
          L7_2 = L7_2.drop_resource
          L9_2 = {}
          L9_2.locker = L5_2
          L10_2 = {}
          L11_2 = L6_2.absolutePosition
          L11_2 = L11_2.left
          L12_2 = L6_2.absolutePosition
          L12_2 = L12_2.top
          L10_2[1] = L11_2
          L10_2[2] = L12_2
          L9_2.start_pos = L10_2
          L11_2 = L5_2
          L10_2 = L5_2.get_diff
          L10_2 = L10_2(L11_2)
          L9_2.count = L10_2
          L7_2(L8_2, L9_2)
        end
      end
    end
    L7_2 = L4_2
    L6_2 = L4_2.free
    L6_2(L7_2)
    L7_2 = A0_2
    L6_2 = A0_2.close
    L8_2 = {}
    L8_2.sound = "purchase_item"
    L6_2(L7_2, L8_2)
  else
    L3_2 = L3_1.need_more_gems_tutorial
    L4_2 = {}
    L5_2 = L0_1.format
    L6_2 = {}
    L7_2 = TRSTR
    L7_2 = L7_2["actions.need_more_resource_format"]
    L6_2.cost = L2_2
    L6_2.resource = "#{icon_gems}"
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L4_2.text = L5_2
    L3_2(L4_2)
  end
end

L6_1.on_sell_MouseButtonClick = L7_1
return L6_1
