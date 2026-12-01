local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "ui.modal_base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.commands"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "ui.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.notification_popup"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.popup"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "client.utils"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.defs"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.actions"
L10_1 = L10_1(L11_1)
L11_1 = L0_1.class
L12_1 = L1_1
L11_1 = L11_1(L12_1)

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L11_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  A0_2._point_id = A1_2
  A0_2.modifier = 1
  A0_2._drop_sync = true
end

L11_1._init = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2.model
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.get
  L4_2 = "hero_event"
  L6_2 = L1_2
  L5_2 = L1_2.server_time
  L5_2, L6_2 = L5_2(L6_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  L3_2 = L2_2.current_season
  A0_2._action_info = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.setup_window
  L3_2(L4_2)
end

L11_1.on_show = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L11_1.on_show_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L2_2 = A0_2
  L1_2 = A0_2.fill_battle_buffs
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = L1_2[1]
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = L1_2[1]
  A0_2.battle_buffs = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.fill_data
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_ui
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.fill_reroll_panel
  L3_2(L4_2)
end

L11_1.setup_window = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = L3_1.instance
  L2_2 = ipairs
  L3_2 = A0_2.battle_buffs_info
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = A0_2.root
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "buff_"
    L10_2 = L5_2
    L9_2 = L9_2 .. L10_2
    L7_2 = L7_2(L8_2, L9_2)
    if L7_2 then
      L9_2 = A0_2
      L8_2 = A0_2.fill_buff
      L10_2 = L7_2
      L11_2 = L6_2
      L8_2(L9_2, L10_2, L11_2)
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.update_reroll_data
  L2_2(L3_2)
end

L11_1.setup_ui = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L4_1.setup_button_click
  L5_2 = A1_2
  L4_2 = A1_2.findWidget
  L6_2 = "choose"
  L4_2 = L4_2(L5_2, L6_2)
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.do_choose_buff
    L2_3 = A1_2
    L3_3 = A2_2
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L3_2(L4_2, L5_2)
end

L11_1.fill_buff = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "do_reroll"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "do_reroll_by_gems"
  L2_2 = L2_2(L3_2, L4_2)
  if not L1_2 or not L2_2 then
    return
  end
  L1_2.visible = true
  L2_2.visible = false
  L4_2 = L1_2
  L3_2 = L1_2.findSkinWidget
  L5_2 = "reroll_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L5_2 = L1_2
  L4_2 = L1_2.findSkinWidget
  L6_2 = "reroll_label"
  L4_2 = L4_2(L5_2, L6_2)
  L6_2 = L1_2
  L5_2 = L1_2.findSkinWidget
  L7_2 = "pass_icon"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L3_1.instance
  L7_2 = L6_2.model
  L7_2 = L7_2.actions
  L7_2 = L7_2.hero_event
  L8_2 = L7_2
  L7_2 = L7_2.get_rerolls_info
  L10_2 = L6_2
  L9_2 = L6_2.server_time
  L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2 = L9_2(L10_2)
  L7_2 = L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2)
  L8_2 = ""
  L9_2 = 1
  L10_2 = L9_1.hero_event_settings
  L10_2 = L10_2.pass_donate_id
  L11_2 = L7_2.count
  if L11_2 then
    L10_2 = L7_2.next
    L11_2 = L7_2.count
    if L11_2 <= 0 then
      L11_2 = L8_1.colors
      L8_2 = L11_2.insufficient
    end
  else
    L11_2 = L8_1.colors
    L8_2 = L11_2.insufficient
  end
  L11_2 = L0_1.format
  L12_2 = {}
  L13_2 = TRSTR
  L13_2 = L13_2["hero_event.reroll_bnt.caption"]
  L14_2 = L8_2
  L15_2 = L9_2
  L16_2 = "#ffffff"
  L14_2 = L14_2 .. L15_2 .. L16_2
  L12_2.price = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L4_2.caption = L11_2
  A0_2.rerolls_info = L7_2
  L11_2 = L4_1.center_widgets_in_container_h
  L12_2 = L1_2
  L13_2 = {}
  L14_2 = L4_2
  L15_2 = L3_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L14_2 = -2
  L11_2(L12_2, L13_2, L14_2)
  if L10_2 and L5_2 then
    L11_2 = A0_2._action_info
    if L11_2 then
      L11_2 = L5_2.object
      if not L11_2 then
        L11_2 = L4_1.create_delayed_container
        L12_2 = {}
        L13_2 = {}
        L14_2 = 0
        L15_2 = 0
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        L12_2.pos = L13_2
        L11_2 = L11_2(L12_2)
        L12_2 = L9_1.hero_event_settings
        L12_2 = L12_2.advanced_pass_donate_id
        if L10_2 == L12_2 then
          L12_2 = "/icon_pass_advanced.nxi"
          if L12_2 then
            goto lbl_96
          end
        end
        L12_2 = "/icon_pass.nxi"
        ::lbl_96::
        L13_2 = "gamedata/art/hero_event/"
        L14_2 = A0_2._action_info
        L14_2 = L14_2.reskin
        L15_2 = L12_2
        L13_2 = L13_2 .. L14_2 .. L15_2
        L14_2 = application
        L14_2 = L14_2.resources
        L15_2 = L14_2
        L14_2 = L14_2.GetDelayedImage
        L16_2 = L13_2
        L14_2 = L14_2(L15_2, L16_2)
        L16_2 = L14_2
        L15_2 = L14_2.Clone
        L15_2 = L15_2(L16_2)
        L16_2 = L15_2.Texture
        L16_2.Filtered = true
        L17_2 = L15_2
        L16_2 = L15_2.SetSize
        L18_2 = 20
        L19_2 = 20
        L16_2(L17_2, L18_2, L19_2)
        L16_2 = Sandbox
        L16_2 = L16_2.Sprite
        L16_2 = L16_2()
        L16_2.Image = L15_2
        L17_2 = {}
        L18_2 = 0
        L19_2 = 0
        L17_2[1] = L18_2
        L17_2[2] = L19_2
        L16_2.Pos = L17_2
        L18_2 = L11_2
        L17_2 = L11_2.AddObject
        L19_2 = L16_2
        L17_2(L18_2, L19_2)
        L5_2.object = L11_2
      end
    end
  end
  L11_2 = A0_2.rerolls_info
  L11_2 = L11_2.gems_price
  if L11_2 then
    L12_2 = A0_2.rerolls_info
    L12_2 = L12_2.count
    if not L12_2 then
      L12_2 = 0
    end
    L13_2 = 0 < L12_2
    L1_2.visible = L13_2
    L13_2 = L1_2.visible
    L13_2 = not L13_2
    L2_2.visible = L13_2
    L13_2 = L6_2.model
    L13_2 = L13_2.user
    L13_2 = L13_2.resources
    L13_2 = L13_2.gems
    if L11_2 > L13_2 then
      L14_2 = L8_1.colors
      L14_2 = L14_2.insufficient
      if L14_2 then
        goto lbl_155
        L8_2 = L14_2 or L8_2
      end
    end
    L8_2 = ""
    ::lbl_155::
    L14_2 = L0_1.format
    L15_2 = {}
    L16_2 = TRSTR
    L16_2 = L16_2["hero_event.reroll_bnt.caption"]
    L17_2 = L8_2
    L18_2 = L11_2
    L19_2 = "#ffffff"
    L20_2 = TRSTR
    L20_2 = L20_2.icon_gems
    L17_2 = L17_2 .. L18_2 .. L19_2 .. L20_2
    L15_2.price = L17_2
    L15_2[1] = L16_2
    L14_2 = L14_2(L15_2)
    L2_2.caption = L14_2
  end
end

L11_1.update_reroll_data = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = require
  L2_2 = "window.choose_pass.choose_hero_event_pass_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L3_2 = L1_2
  L2_2 = L1_2.show
  L2_2(L3_2)
end

L11_1.show_pass_modal = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L3_1.instance
  L2_2 = L1_2.hero_event
  L3_2 = L2_2
  L2_2 = L2_2.action_is_active
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L2_2 = true
    return L2_2
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
end

L11_1.check_active = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.check_active
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A0_2.command_in_progress
  if L3_2 then
    return
  end
  A0_2.command_in_progress = true
  L3_2 = A0_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3
    L0_3 = L3_1.instance
    L1_3 = A0_2
    L2_3 = L1_3
    L1_3 = L1_3.create_choose_cmd
    L3_3 = A2_2
    L1_3 = L1_3(L2_3, L3_3)
    L2_3 = nil
    L3_3 = A0_2._drop_sync
    if L3_3 then
      L3_3 = L6_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3["guild.applying_command"]
      L4_3.text = L5_3
      L3_3 = L3_3(L4_3)
      L5_3 = L0_3
      L4_3 = L0_3.exec_drop_sync_command
      L6_3 = L1_3
      L4_3 = L4_3(L5_3, L6_3)
      L2_3 = L4_3
      L5_3 = L3_3
      L4_3 = L3_3.close
      L4_3(L5_3)
    else
      L4_3 = L0_3
      L3_3 = L0_3.execute_drop
      L5_3 = L1_3
      L3_3 = L3_3(L4_3, L5_3)
      L2_3 = L3_3
    end
    if L2_3 then
      L3_3 = A0_2
      L4_3 = L3_3
      L3_3 = L3_3.send_stat_mechanics
      L5_3 = L1_3
      L6_3 = A2_2
      L3_3(L4_3, L5_3, L6_3)
      L3_3 = A1_2
      L4_3 = L3_3
      L3_3 = L3_3.findWidget
      L5_3 = "cell"
      L3_3 = L3_3(L4_3, L5_3)
      if L3_3 then
        L3_3.visible = true
        L4_3 = L4_1.drop_rewards_widget
        L5_3 = L3_3
        L6_3 = L2_3
        L4_3(L5_3, L6_3)
      end
      L4_3 = A0_2.scene
      if L4_3 then
        L4_3 = A0_2.scene
        L4_3 = L4_3.on_spend_he_attack
        if L4_3 then
          L4_3 = A1_2
          L5_3 = L4_3
          L4_3 = L4_3.findWidget
          L6_3 = "choose"
          L4_3 = L4_3(L5_3, L6_3)
          L5_3 = L4_1.absolute_center
          L6_3 = L4_3
          L5_3 = L5_3(L6_3)
          L6_3 = A0_2.scene
          L7_3 = L6_3
          L6_3 = L6_3.on_spend_he_attack
          L8_3 = L5_3
          L6_3(L7_3, L8_3)
        end
      end
      L4_3 = A0_2
      L5_3 = L4_3
      L4_3 = L4_3.close
      L4_3(L5_3)
    else
      L3_3 = L7_1.show
      L4_3 = {}
      L5_3 = TRSTR
      L5_3 = L5_3.ERROR
      L4_3.title = L5_3
      L5_3 = L0_3.guild
      L5_3 = L5_3.format_error_message
      L6_3 = nil
      L7_3 = "chat.red_envelope_failed"
      L5_3 = L5_3(L6_3, L7_3)
      L4_3.text = L5_3
      L3_3(L4_3)
    end
    A0_2.command_in_progress = nil
  end
  
  L3_2(L4_2, L5_2)
end

L11_1.do_choose_buff = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2.reloll_in_progress
  if L2_2 then
    return
  end
  L2_2 = A0_2.rerolls_info
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.rerolls_info
  L2_2 = L2_2.count
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_pass_modal
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.rerolls_info
  L2_2 = L2_2.count
  if L2_2 <= 0 then
    return
  end
  A0_2.reloll_in_progress = true
  L3_2 = A0_2
  L2_2 = A0_2.do_reroll_prepear
  L2_2(L3_2)
  L2_2 = L3_1.instance
  L3_2 = L2_1.hero_event_reroll_buff
  L4_2 = {}
  L5_2 = A0_2._battle_buff_type
  L4_2.type = L5_2
  L5_2 = A0_2._point_id
  L4_2.point_id = L5_2
  L3_2 = L3_2(L4_2)
  L5_2 = L2_2
  L4_2 = L2_2.execute
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.setup_window
    L4_2(L5_2)
  end
  A0_2.reloll_in_progress = nil
end

L11_1.on_do_reroll_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.reloll_in_progress
  if L2_2 then
    return
  end
  L2_2 = A0_2.rerolls_info
  if not L2_2 then
    return
  end
  L3_2 = A0_2
  L2_2 = A0_2.check_active
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2.rerolls_info
  L2_2 = L2_2.count
  if not L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.show_pass_modal
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.rerolls_info
  L2_2 = L2_2.count
  if 0 < L2_2 then
    L3_2 = A0_2
    L2_2 = A0_2.update_reroll_data
    L2_2(L3_2)
    return
  end
  L2_2 = A0_2.rerolls_info
  L2_2 = L2_2.gems_price
  if not L2_2 then
    return
  end
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.user
  L4_2 = L4_2.resources
  L4_2 = L4_2.gems
  if L2_2 > L4_2 then
    L5_2 = L10_1.need_more_gems
    L6_2 = {}
    L6_2.cost = L2_2
    L5_2(L6_2)
    return
  end
  A0_2.reloll_in_progress = true
  L6_2 = A0_2
  L5_2 = A0_2.do_reroll_prepear
  L5_2(L6_2)
  L5_2 = L2_1.hero_event_reroll_buff
  L6_2 = {}
  L7_2 = A0_2._battle_buff_type
  L6_2.type = L7_2
  L7_2 = A0_2._point_id
  L6_2.point_id = L7_2
  L5_2 = L5_2(L6_2)
  L7_2 = L3_2
  L6_2 = L3_2.execute
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = A0_2
    L6_2 = A0_2.setup_window
    L6_2(L7_2)
  end
  A0_2.reloll_in_progress = nil
end

L11_1.on_do_reroll_by_gems_MouseButtonClick = L12_1

function L12_1(A0_2)
  local L1_2
end

L11_1.do_reroll_prepear = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L2_2 = log
      L2_2 = L2_2.info
      L3_2 = A0_2.name
      L4_2 = "process_events world_change"
      L2_2(L3_2, L4_2)
      L3_2 = A0_2
      L2_2 = A0_2.setup_window
      L2_2(L3_2)
    end
  end
end

L11_1.process_events = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.notification_popup
  if not L3_2 then
    L3_2 = L5_1
    L4_2 = MyGUI
    L4_2 = L4_2.LayoutManager
    L4_2 = L4_2.getInstancePtr
    L4_2 = L4_2()
    L5_2 = L4_2
    L4_2 = L4_2.loadLayout
    L6_2 = "ui/common/baloon_title.layout"
    L7_2 = ""
    L8_2 = A0_2.root
    L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2)
    L4_2 = L4_2[1]
    L3_2 = L3_2(L4_2)
    A0_2.notification_popup = L3_2
  end
  L3_2 = A0_2.notification_popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L11_1.show_popup = L12_1

function L12_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.notification_popup
  if L1_2 then
    L1_2 = A0_2.notification_popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  A0_2.command_in_progress = nil
  L1_2 = L11_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L11_1.on_close = L12_1

function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "reroll_panel"
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L3_2 = L1_2
  L2_2 = L1_2.findWidget
  L4_2 = "label"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = A0_2.rerolls_info
  L4_2 = 0
  L5_2 = L9_1.hero_event_settings
  L5_2 = L5_2.advanced_pass_rerolls
  if L3_2 then
    L6_2 = L3_2.count
    L4_2 = L6_2 or L4_2
    if not L6_2 then
      L4_2 = 0
    end
  end
  L6_2 = L4_2
  L7_2 = "/"
  L8_2 = L5_2
  L6_2 = L6_2 .. L7_2 .. L8_2
  L2_2.caption = L6_2
end

L11_1.fill_reroll_panel = L12_1

function L12_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["hero_event.reroll_description"]
  L2_2(L3_2, L4_2, L5_2)
end

L11_1.on_reroll_panel_MouseButtonClick = L12_1

function L12_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A1_2.currency_price
  if L3_2 then
    L3_2 = A0_2.point_data
    if L3_2 then
      L3_2 = L3_1.instance
      L4_2 = L3_2.model
      L4_2 = L4_2.hero_event_enemy_map
      L5_2 = L3_2.hero_event
      L6_2 = L5_2
      L5_2 = L5_2.get_league_info
      L5_2, L6_2 = L5_2(L6_2)
      L7_2 = {}
      L9_2 = L4_2
      L8_2 = L4_2.get_current_level
      L8_2 = L8_2(L9_2)
      L7_2.k1 = L8_2
      L7_2.mechanics = "hero_event"
      L8_2 = A0_2.point_data
      L8_2 = L8_2.type
      L7_2.k2 = L8_2
      L8_2 = A0_2.point_data
      L8_2 = L8_2.def
      L8_2 = L8_2.line
      L7_2.k3 = L8_2
      L7_2.k4 = L5_2
      L7_2.k5 = L6_2
      L8_2 = application
      L8_2 = L8_2.stat
      L9_2 = L8_2
      L8_2 = L8_2.spent
      L10_2 = {}
      L10_2.mechanics = L7_2
      L10_2.currency = "he_attack"
      L11_2 = A1_2.currency_price
      L10_2.amount = L11_2
      L11_2 = L8_1.value_by_currency
      L12_2 = "he_attack"
      L11_2 = L11_2(L12_2)
      L10_2.value = L11_2
      L8_2(L9_2, L10_2)
      L9_2 = A0_2
      L8_2 = A0_2.send_gain_stat
      L10_2 = A2_2
      L11_2 = L7_2
      L8_2(L9_2, L10_2, L11_2)
      L8_2 = A1_2.add_he_coins
      if L8_2 then
        L8_2 = L8_1.stat_rewards
        L9_2 = {}
        L10_2 = A1_2.add_he_coins
        L9_2[1] = L10_2
        L10_2 = {}
        L10_2.mechanics = "hero_event"
        L8_2(L9_2, L10_2)
      end
    end
  end
end

L11_1.send_stat_mechanics = L12_1

function L12_1(A0_2, A1_2, A2_2)
end

L11_1.send_gain_stat = L12_1
return L11_1
