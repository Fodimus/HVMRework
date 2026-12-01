local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.utils"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "window.unlock_skin_modal"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "window.actions.hero_skin_packs"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "window.actions.fortune.fortune_modal"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "window.actions.legend_packs"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.collection.collection_modal"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "window.guild.battle_pass.guild_battle_pass_modal"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "window.choose_pass.choose_vip_tree_pass_modal"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "client.context"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "model.defs"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.cyber.general_modal"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.treasure.general_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.bastion.bastion_modal"
L13_1 = L13_1(L14_1)
L14_1 = require
L15_1 = "window.guild.guild_modal"
L14_1 = L14_1(L15_1)
L15_1 = require
L16_1 = "window.guild.festive_event.general_modal"
L15_1 = L15_1(L16_1)
L16_1 = require
L17_1 = "ui.scene_manager"
L16_1 = L16_1(L17_1)
L17_1 = {}
L17_1.skin_packs = L3_1
L17_1.fortune_action = L4_1
L17_1.legend_packs = L5_1
L17_1.collection = L6_1
L17_1.guild_battle_pass = L7_1
L17_1.vip_tree = L8_1
L17_1.cyber = L11_1
L17_1.treasure = L12_1
L17_1.bastion = L13_1
L17_1.festive_event = L15_1
L18_1 = require
L19_1 = "window.actions.depths_chaos.event_top_modal"
L18_1 = L18_1(L19_1)
L17_1.depths_chaos_event_top = L18_1
L18_1 = {}
L19_1 = TRSTR
L19_1 = L19_1["hero_skin.special_offer"]
L18_1.skin_packs = L19_1
L19_1 = TRSTR
L19_1 = L19_1["action.hero_event_common.title"]
L18_1.hero_event = L19_1
L19_1 = L0_1.class
L20_1 = L2_1
L19_1 = L19_1(L20_1)
L19_1.name = "unlock_action_skin"
L19_1.parent_visible = false

function L20_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  L4_2 = L19_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L4_2(L5_2)
  A0_2.layout = "ui/hero_info/unlock_epic_skin.layout"
  A0_2.hero = A1_2
  A0_2.skin_id = A2_2
  L4_2 = type
  L5_2 = A3_2
  L4_2 = L4_2(L5_2)
  if L4_2 == "table" then
    L4_2 = A3_2.name
    A0_2._action = L4_2
    L4_2 = A3_2.special_text
    A0_2._special_text = L4_2
    L4_2 = A3_2.wnd_type
    A0_2._wnd_type = L4_2
    L4_2 = A3_2.do_action
    A0_2._do_action = L4_2
    L4_2 = A3_2.wnd_action
    A0_2._wnd_action = L4_2
  else
    A0_2._action = A3_2
  end
  A0_2._time = 0
end

L19_1._init = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "upgrade"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_1.change_button_skin
  L3_2 = L1_2
  L4_2 = "nx_common_green_button"
  L2_2(L3_2, L4_2)
  L2_2 = TRSTR
  L2_2 = L2_2.GET
  L1_2.caption = L2_2
  L2_2 = L1_1.setup_button_click
  L3_2 = L1_2
  
  function L4_2()
    local L0_3, L1_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.go_to_action
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "action_info"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "vip_points"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._action
  L4_2 = L18_1[L4_2]
  if not L4_2 then
    L5_2 = A0_2._action
    L6_2 = A0_2._special_text
    if L6_2 then
      L5_2 = A0_2._special_text
    end
    L6_2 = TRSTR
    L7_2 = "action."
    L8_2 = L5_2
    L9_2 = ".title"
    L7_2 = L7_2 .. L8_2 .. L9_2
    L4_2 = L6_2[L7_2]
    L6_2 = A0_2._action
    L6_2 = L17_1[L6_2]
    if L6_2 then
      L7_2 = L6_2.get_unlock_skin_name
      if L7_2 then
        L7_2 = L6_2.get_unlock_skin_name
        L7_2 = L7_2()
        L4_2 = L7_2
      end
    end
  end
  L5_2 = L0_1.format
  L6_2 = {}
  L7_2 = TRSTR
  L7_2 = L7_2["skin.available_in_action"]
  L8_2 = "#ffea70"
  L9_2 = L4_2
  L10_2 = "#ffffff"
  L8_2 = L8_2 .. L9_2 .. L10_2
  L6_2.action_name = L8_2
  L6_2[1] = L7_2
  L5_2 = L5_2(L6_2)
  L2_2.caption = L5_2
  L2_2.visible = true
  L3_2.visible = false
end

L19_1.setup_buttons = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "inapp_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = false
end

L19_1.animation_started = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "inapp_card"
  L1_2 = L1_2(L2_2, L3_2)
  L1_2.visible = true
end

L19_1.animation_completed = L20_1

function L20_1(A0_2)
  local L1_2
end

L19_1.update_currency = L20_1

function L20_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = nil
  L2_2 = A0_2._action
  if L2_2 == "clanwar" then
    L2_2 = L14_1.check_and_show_window
    L3_2 = "events"
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2._action
  if L2_2 == "hero_event" then
    L2_2 = L16_1.current_scene
    if L2_2 then
      L2_2 = L16_1.current_scene
      L2_2 = L2_2.name
      if L2_2 == "HeroEventScene" then
        L2_2 = L16_1.current_scene
        L3_2 = L2_2
        L2_2 = L2_2.on_trophy_road_panel_MouseButtonClick
        L4_2 = nil
        L2_2(L3_2, L4_2)
      else
        L2_2 = L16_1.current_scene
        L3_2 = L2_2
        L2_2 = L2_2.drop_modals
        L2_2(L3_2)
        L2_2 = L16_1
        L3_2 = L2_2
        L2_2 = L2_2.present
        L4_2 = "HeroEventScene"
        L5_2 = {}
        L5_2.preload = true
        L5_2.show_trophy_road = true
        L2_2(L3_2, L4_2, L5_2)
      end
    end
    return
  end
  L2_2 = A0_2._action
  if L2_2 == "guild_battle_pass" then
    L2_2 = A0_2._action
    L2_2 = L17_1[L2_2]
    L3_2 = "rewards"
    L4_2 = A0_2.skin_id
    L2_2 = L2_2(L3_2, L4_2)
    L1_2 = L2_2
  else
    L2_2 = A0_2._action
    if L2_2 == "bastion" then
      L2_2 = A0_2._action
      L2_2 = L17_1[L2_2]
      L3_2 = "bastion"
      L4_2 = A0_2.skin_id
      L2_2 = L2_2(L3_2, L4_2)
      L1_2 = L2_2
    else
      L2_2 = A0_2._action
      if L2_2 == "fortune_action" then
        L2_2 = A0_2._action
        L2_2 = L17_1[L2_2]
        L3_2 = "fortune"
        L2_2 = L2_2(L3_2)
        L1_2 = L2_2
      else
        L2_2 = A0_2._wnd_type
        if L2_2 then
          L2_2 = type
          L3_2 = A0_2._wnd_type
          L2_2 = L2_2(L3_2)
          if L2_2 == "string" then
            L2_2 = string
            L2_2 = L2_2.find
            L3_2 = A0_2._wnd_type
            L4_2 = "festive_event"
            L2_2 = L2_2(L3_2, L4_2)
            if L2_2 then
              L2_2 = A0_2._wnd_type
              if L2_2 == "festive_event_road" then
                L2_2 = "quests"
                if L2_2 then
                  goto lbl_86
                end
              end
              L2_2 = "top"
              ::lbl_86::
              L3_2 = A0_2._action
              L3_2 = L17_1[L3_2]
              L4_2 = L2_2
              L3_2 = L3_2(L4_2)
              L1_2 = L3_2
          end
        end
        else
          L2_2 = A0_2._wnd_type
          if not L2_2 then
            L2_2 = A0_2._action
          end
          L3_2 = L17_1[L2_2]
          L4_2 = A0_2.skin_id
          L3_2 = L3_2(L4_2)
          L1_2 = L3_2
        end
      end
    end
  end
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.show
    L2_2(L3_2)
    L2_2 = A0_2._do_action
    if L2_2 then
      L2_2 = load
      L3_2 = A0_2._do_action
      L2_2 = L2_2(L3_2)
      L2_2()
    end
    L2_2 = A0_2._wnd_action
    if L2_2 then
      L2_2 = A0_2._wnd_action
      L2_2 = L1_2[L2_2]
      if L2_2 then
        L2_2 = A0_2._wnd_action
        L2_2 = L1_2[L2_2]
        L3_2 = L1_2
        L2_2(L3_2)
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L19_1.go_to_action = L20_1

function L20_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 <= 0 then
    A0_2._time = 1
    L2_2 = L9_1.instance
    L3_2 = L2_2
    L2_2 = L2_2.server_time
    L2_2 = L2_2(L3_2)
    L3_2 = L9_1.instance
    L3_2 = L3_2.model
    L3_2 = L3_2.actions
    L4_2 = L3_2
    L3_2 = L3_2.get
    L5_2 = A0_2._action
    L6_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    L4_2 = L3_2.active
    if not L4_2 then
      L4_2 = A0_2.locked
      if not L4_2 then
        L5_2 = A0_2
        L4_2 = A0_2.close
        L4_2(L5_2)
      end
    end
  end
end

L19_1.update_skin_donate_timer = L20_1
return L19_1
