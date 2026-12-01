local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.defs"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "client.context"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.commands"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.newbie_packs_base_modal"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.utils"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "model.constants"
L7_1 = L7_1(L8_1)
L8_1 = L0_1.class
L9_1 = L5_1
L8_1 = L8_1(L9_1)
L8_1.name = "tree_days_packs_window"

function L9_1(A0_2)
  local L1_2, L2_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/tree_days_offer_window.layout"
  A0_2.tabs_layout = "ui/actions/newbie_pack_tab.layout"
  A0_2._action_name = "tree_days_offer"
  L1_2 = {}
  A0_2.loaded_npc = L1_2
end

L8_1._init = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_title"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.tree_days_offer.title"]
  L1_2.caption = L2_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "wnd_description"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = TRSTR
  L2_2 = L2_2["action.tree_days_offer.text"]
  L1_2.caption = L2_2
end

L8_1.on_show = L9_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L2_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.tree_days_packs
  return L1_2
end

L8_1.get_packs_model = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.offers = L1_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "packs_container"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = ipairs
  L3_2 = A0_2.action_info
  L3_2 = L3_2.def
  L3_2 = L3_2.packs_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L1_1.tree_days_packs
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L6_2]
    L9_2 = A0_2
    L8_2 = A0_2.fill_pack_data
    L10_2 = L1_2
    L11_2 = L5_2
    L12_2 = L7_2
    L13_2 = L5_2
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_gui
  L2_2(L3_2)
end

L8_1.fill_data = L9_1

function L9_1(A0_2, A1_2)
  local L2_2
  L2_2 = A0_2.active_pack
  if not L2_2 then
    L2_2 = 1
  end
  return L2_2
end

L8_1.get_panel_multistate = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = {}
  L3_2 = "twiste_pack_big.layout"
  L4_2 = "newbie_pack_left_v1.layout"
  L5_2 = "twiste_pack_right.layout"
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L3_2 = L2_2[A1_2]
  return L3_2
end

L8_1.get_pack_layout = L9_1

function L9_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = L3_1.take_tree_days_offer_rewards
  L3_2 = {}
  L4_2 = A1_2.def
  L4_2 = L4_2.id
  L3_2.offer_id = L4_2
  L2_2 = L2_2(L3_2)
  L3_2 = L2_1.instance
  L4_2 = L3_2
  L3_2 = L3_2.execute_drop
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = {}
    L5_2 = A0_2._action_name
    L4_2.mechanics = L5_2
    L5_2 = A1_2.def
    L5_2 = L5_2.id
    L4_2.k1 = L5_2
    L5_2 = table
    L5_2 = L5_2.concat
    L6_2 = L2_2.days_taken
    L7_2 = ";"
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.k2 = L5_2
    L5_2 = L4_1.stat_rewards
    L6_2 = L2_2.rewards
    L7_2 = L4_2
    L5_2(L6_2, L7_2)
    L6_2 = A0_2
    L5_2 = A0_2.drop_day_rewards
    L7_2 = L3_2
    L8_2 = L2_2.days_taken
    L9_2 = L2_2
    L5_2(L6_2, L7_2, L8_2, L9_2)
    L6_2 = A0_2
    L5_2 = A0_2.update_packs
    L5_2(L6_2)
    L6_2 = A0_2
    L5_2 = A0_2.activate_pack
    L7_2 = A0_2.active_pack
    L5_2(L6_2, L7_2)
  end
end

L8_1.do_take_pack_rewards = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = {}
  A0_2.pack_timers = L1_2
  L1_2 = pairs
  L2_2 = A0_2._widgets
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.visible = false
  end
  L1_2 = A0_2.offers
  L2_2 = A0_2.active_pack
  L1_2 = L1_2[L2_2]
  L2_2 = ipairs
  L3_2 = L1_2.days
  if not L3_2 then
    L3_2 = {}
  end
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2._widgets
    L7_2 = L7_2[L5_2]
    if L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.update_pack_layout
      L10_2 = L7_2
      L11_2 = L6_2
      L12_2 = L1_2
      L13_2 = L5_2
      L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.fill_donate_info
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.load_npc
  L2_2(L3_2)
end

L8_1.update_packs = L9_1

function L9_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2
  L5_2 = L8_1.baseclass
  L5_2 = L5_2.update_pack_layout
  L6_2 = A0_2
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2)
  L5_2 = L2_1.instance
  L7_2 = L5_2
  L6_2 = L5_2.server_time
  L6_2 = L6_2(L7_2)
  L7_2 = A3_2.model
  L8_2 = L7_2
  L7_2 = L7_2.is_solded
  L7_2 = L7_2(L8_2)
  L8_2 = A3_2.model
  L9_2 = L8_2
  L8_2 = L8_2.is_taken
  L10_2 = A4_2
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A3_2.model
  L10_2 = L9_2
  L9_2 = L9_2.day_available
  L11_2 = A4_2
  L12_2 = L6_2
  L9_2 = L9_2(L10_2, L11_2, L12_2)
  L10_2 = A3_2.model
  L11_2 = L10_2
  L10_2 = L10_2.get_unlock_time
  L12_2 = A4_2
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L10_2 - L6_2
  L12_2 = L7_2 or L12_2
  L12_2 = L7_2 and not L8_2 and L11_2 <= 86400
  L13_2 = 1
  L14_2 = nil
  if L7_2 then
    if L8_2 then
      L13_2 = 1
      L14_2 = true
    elseif L9_2 then
      L13_2 = 3
    else
      if not L12_2 then
        goto lbl_75
      end
      if A4_2 == 3 then
        L15_2 = A3_2.model
        L16_2 = L15_2
        L15_2 = L15_2.is_taken
        L17_2 = A4_2 - 1
        L15_2 = L15_2(L16_2, L17_2)
        L14_2 = not L15_2
        if not L15_2 then
          L16_2 = 1
          if L16_2 then
            goto lbl_65
            L13_2 = L16_2 or L13_2
          end
        end
        L13_2 = 2
        ::lbl_65::
      else
        L13_2 = 2
      end
    end
  else
    L14_2 = not L9_2
    if L9_2 then
      L15_2 = 3
      if L15_2 then
        goto lbl_75
        L13_2 = L15_2 or L13_2
      end
    end
    L13_2 = 1
  end
  ::lbl_75::
  L16_2 = A1_2
  L15_2 = A1_2.findWidget
  L17_2 = "rewards_base"
  L15_2 = L15_2(L16_2, L17_2)
  L17_2 = L15_2
  L16_2 = L15_2.findWidget
  L18_2 = "rewards_container"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = {}
  L19_2 = L16_2
  L18_2 = L16_2.destroyAllChilds
  L18_2(L19_2)
  L18_2 = ipairs
  L19_2 = A2_2
  L18_2, L19_2, L20_2 = L18_2(L19_2)
  for L21_2, L22_2 in L18_2, L19_2, L20_2 do
    if A4_2 == 1 and L21_2 == 1 then
      L24_2 = A0_2
      L23_2 = A0_2.fill_scene_anim
      L25_2 = A1_2
      L26_2 = L22_2
      L27_2 = L14_2
      L23_2(L24_2, L25_2, L26_2, L27_2)
    else
      L24_2 = A0_2
      L23_2 = A0_2.fill_reward_widget
      L25_2 = L16_2
      L26_2 = L22_2
      L27_2 = L14_2
      L28_2 = L17_2
      L23_2(L24_2, L25_2, L26_2, L27_2, L28_2)
    end
  end
  L18_2 = L16_2.width
  L19_2 = #L17_2
  L19_2 = 40 * L19_2
  L18_2 = L18_2 - L19_2
  L19_2 = math
  L19_2 = L19_2.floor
  L20_2 = #L17_2
  L20_2 = L20_2 - 1
  L20_2 = L18_2 / L20_2
  L19_2 = L19_2(L20_2)
  L20_2 = L6_1.center_widgets_in_container_h
  L21_2 = L16_2
  L22_2 = L17_2
  L23_2 = math
  L23_2 = L23_2.min
  L24_2 = L19_2
  L25_2 = 6
  L23_2 = L23_2(L24_2, L25_2)
  L24_2 = nil
  L20_2(L21_2, L22_2, L23_2, L24_2)
end

L8_1.update_pack_layout = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.fill_donate_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.offers
  L2_2 = A0_2.active_pack
  L1_2 = L1_2[L2_2]
  if not L1_2 then
    return
  end
  L2_2 = L1_2.model
  L3_2 = L2_2
  L2_2 = L2_2.is_unlocked
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "donate_container"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L3_2
  L4_2 = L3_2.findWidget
  L6_2 = "bought_caption"
  L4_2 = L4_2(L5_2, L6_2)
  if not L2_2 then
    L5_2 = TRSTR
    L5_2 = L5_2["tree_days_packs.wnd.get_previous_pack"]
    L4_2.caption = L5_2
    L4_2.visible = true
  else
    L5_2 = TRSTR
    L5_2 = L5_2["newbie_packs.wnd.all_rewards_taken"]
    L4_2.caption = L5_2
  end
end

L8_1.fill_donate_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L8_1.baseclass
  L1_2 = L1_2.update_action_info
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "test_card"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.action_info
  if L2_2 then
    L2_2 = ipairs
    L3_2 = A0_2.action_info
    L3_2 = L3_2.def
    L3_2 = L3_2.npc_art_ids
    L2_2, L3_2, L4_2 = L2_2(L3_2)
    for L5_2, L6_2 in L2_2, L3_2, L4_2 do
      L7_2 = A0_2.npc_list
      L8_2 = "NPC_"
      L9_2 = L6_2
      L8_2 = L8_2 .. L9_2
      L7_2[L5_2] = L8_2
      L7_2 = application
      L7_2 = L7_2.resources
      L8_2 = L7_2
      L7_2 = L7_2.GetDelayedImage
      L9_2 = "gamedata/art/newbie_packs/"
      L10_2 = A0_2.npc_list
      L10_2 = L10_2[L5_2]
      L11_2 = ".nxi"
      L9_2 = L9_2 .. L10_2 .. L11_2
      L7_2 = L7_2(L8_2, L9_2)
      L1_2.image = L7_2
    end
  end
  L1_2.visible = false
end

L8_1.update_action_info = L9_1

function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = pairs
  L2_2 = A0_2.loaded_npc
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L5_2.Visible = false
  end
  L1_2 = A0_2.active_pack
  if not L1_2 then
    L1_2 = 1
  end
  L2_2 = A0_2.loaded_npc
  L2_2 = L2_2[L1_2]
  if not L2_2 then
    L2_2 = L6_1.create_delayed_container
    L3_2 = {}
    L4_2 = {}
    L5_2 = 0
    L6_2 = 0
    L4_2[1] = L5_2
    L4_2[2] = L6_2
    L3_2.pos = L4_2
    L2_2 = L2_2(L3_2)
    L3_2 = A0_2.npc_container
    L4_2 = L3_2
    L3_2 = L3_2.AddObject
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2.npc_list
    L3_2 = L3_2[L1_2]
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/newbie_packs/"
    L7_2 = L3_2
    L8_2 = ".nxi"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L0_1.new
    L6_2 = {}
    L7_2 = Sandbox
    L7_2 = L7_2.Sprite
    L7_2 = L7_2()
    L6_2.Image = L4_2
    L6_2[1] = L7_2
    L5_2 = L5_2(L6_2)
    L7_2 = L2_2
    L6_2 = L2_2.AddObject
    L8_2 = L5_2
    L6_2(L7_2, L8_2)
    L6_2 = A0_2.loaded_npc
    L6_2[L1_2] = L2_2
  else
    L2_2 = A0_2.loaded_npc
    L2_2 = L2_2[L1_2]
    L2_2.Visible = true
  end
  L2_2 = A0_2.npc_container
  L3_2 = L2_2
  L2_2 = L2_2.GetTransformModificator
  L2_2 = L2_2(L3_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "npc"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2.absolutePosition
  L4_2 = L4_2.top
  L5_2 = L3_2.height
  L4_2 = L4_2 + L5_2
  L5_2 = application
  L5_2 = L5_2.size
  L5_2 = L5_2.height
  if L4_2 < L5_2 then
    L6_2 = L5_2 - L4_2
    L2_2.TranslateY = L6_2
  else
    L2_2.TranslateY = 0
  end
end

L8_1.draw_npc = L9_1
return L8_1
