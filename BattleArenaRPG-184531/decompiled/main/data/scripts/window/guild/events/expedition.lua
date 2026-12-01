local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.time"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "ui.item_cell"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "ui.scene_manager"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "ui.message_box"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.anim.chest"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "model.commands"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "window.guild.expedition_members_modal"
L11_1 = L11_1(L12_1)
L12_1 = L0_1.class
L13_1 = require
L14_1 = "window.guild.events.base"
L13_1, L14_1 = L13_1(L14_1)
L12_1 = L12_1(L13_1, L14_1)
L12_1.name = "expedition_active"

function L13_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  A0_2._layout = "ui/guild/expedition_active_event.layout"
  L4_2 = L12_1.baseclass
  L4_2 = L4_2._init
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  A0_2._time = 0
end

L12_1._init = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L4_2 = A1_2
  L3_2 = A1_2.has_cell
  L5_2 = L12_1.name
  L3_2 = L3_2(L4_2, L5_2)
  L3_2 = A2_2.model
  L3_2 = L3_2.expedition
  L4_2 = L3_2
  L3_2 = L3_2.is_active
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L3_1.instance
    L3_2 = L3_2.guild
    L4_2 = L3_2
    L3_2 = L3_2.is_my_guild
    L5_2 = A2_2.id
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L3_2 = A2_2.model
      L3_2 = L3_2.expedition
      L4_2 = L3_2
      L3_2 = L3_2.chest_available_for_user
      L5_2 = L3_1.instance
      L6_2 = L5_2
      L5_2 = L5_2.server_time
      L5_2 = L5_2(L6_2)
      L6_2 = L3_1.instance
      L6_2 = L6_2.user_id
      L3_2 = not L3_2 and L3_2
    end
  end
  return L3_2
end

L12_1.need_create = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  A0_2._container = A1_2
  L3_2 = L12_1.baseclass
  L3_2 = L3_2.load_ui
  L4_2 = A0_2
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = L3_1.instance
  L3_2 = L3_2.guild
  L4_2 = L3_2
  L3_2 = L3_2.is_my_guild
  L5_2 = A2_2.id
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "button"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "button_top"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = false
    L3_2 = A0_2._layout
    L4_2 = L3_2
    L3_2 = L3_2.findWidget
    L5_2 = "raids"
    L3_2 = L3_2(L4_2, L5_2)
    L3_2.visible = true
    L5_2 = L3_2
    L4_2 = L3_2.eventMouseButtonClick
    
    function L6_2()
      local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
      L0_3 = A0_2._window
      L1_3 = L0_3
      L0_3 = L0_3.get_guild_info_controller
      L0_3 = L0_3(L1_3)
      L1_3 = L0_3.guild
      L2_3 = L1_3.model
      L2_3 = L2_3.expedition
      L3_3 = L2_3
      L2_3 = L2_3.is_unlocked
      L2_3 = L2_3(L3_3)
      if L2_3 then
        L3_3 = require
        L4_3 = "window.guild.expedition_select_level_modal"
        L3_3 = L3_3(L4_3)
        L4_3 = L3_3
        L5_3 = L0_3.guild
        L4_3 = L4_3(L5_3)
        L6_3 = L4_3
        L5_3 = L4_3.show
        L5_3(L6_3)
      end
    end
    
    L4_2(L5_2, L6_2)
    return
  end
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "button_top"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3, L2_3
    L0_3 = L11_1
    L1_3 = A0_2._window
    L2_3 = L1_3
    L1_3 = L1_3.get_guild_info_controller
    L1_3, L2_3 = L1_3(L2_3)
    L0_3 = L0_3(L1_3, L2_3)
    L2_3 = L0_3
    L1_3 = L0_3.show
    L1_3(L2_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "button"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L3_1.instance
    L0_3 = L0_3.model
    L0_3 = L0_3.user
    L1_3 = L0_3
    L0_3 = L0_3.check_area_unlock
    L2_3 = "guild_expedition"
    L0_3, L1_3, L2_3 = L0_3(L1_3, L2_3)
    if not L0_3 then
      L3_3 = L7_1.show
      L4_3 = {}
      L5_3 = L0_1.format
      L6_3 = {}
      L7_3 = TRSTR
      L7_3 = L7_3["guild_expedition.raid_not_available.level"]
      L6_3.level = L2_3
      L6_3[1] = L7_3
      L5_3 = L5_3(L6_3)
      L4_3.text = L5_3
      L3_3(L4_3)
      return
    end
    L3_3 = L4_1.check_can_play_expedition
    L4_3 = A2_2
    L3_3 = L3_3(L4_3)
    if not L3_3 then
      return
    end
    L3_3 = L6_1
    L4_3 = L3_3
    L3_3 = L3_3.present
    L5_3 = "GuildExpeditionScene"
    L3_3(L4_3, L5_3)
  end
  
  L3_2(L4_2, L5_2)
  L3_2 = A0_2._layout
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "get"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2
  L3_2 = L3_2.eventMouseButtonClick
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = A2_2.model
    L0_3 = L0_3.expedition
    L1_3 = L0_3
    L0_3 = L0_3.get_active
    L0_3, L1_3 = L0_3(L1_3)
    L2_3 = L9_1.open_guild_expedition_bonus_chest
    L3_3 = {}
    L3_3.level_id = L1_3
    L4_3 = A2_2.model
    L4_3 = L4_3.expedition
    L4_3 = L4_3.info
    L4_3 = L4_3.last_id
    L3_3.expedition_id = L4_3
    L3_3.line_id = L0_3
    L2_3 = L2_3(L3_3)
    L3_3 = L10_1.show
    L4_3 = {}
    L5_3 = TRSTR
    L5_3 = L5_3.WAIT
    L4_3.text = L5_3
    L3_3 = L3_3(L4_3)
    L4_3 = A0_2._window
    L5_3 = L4_3
    L4_3 = L4_3.start_thread
    
    function L6_3()
      local L0_4, L1_4, L2_4, L3_4, L4_4
      L0_4 = L3_1.instance
      L1_4 = L0_4
      L0_4 = L0_4.exec_sync_command
      L2_4 = L2_3
      L3_4 = true
      L0_4, L1_4 = L0_4(L1_4, L2_4, L3_4)
      L2_4 = L3_3
      L3_4 = L2_4
      L2_4 = L2_4.close
      L2_4(L3_4)
      if L0_4 then
        L2_4 = L2_3.force_checker
        if L2_4 then
          L2_4 = L3_1.instance
          L3_4 = L2_4
          L2_4 = L2_4.force_checker
          L4_4 = L2_3.force_checker
          L2_4(L3_4, L4_4)
        end
      else
        L2_4 = log
        L2_4 = L2_4.info
        L3_4 = "[expedition]"
        L4_4 = "bonus chest open failed"
        L2_4(L3_4, L4_4)
      end
    end
    
    L4_3(L5_3, L6_3)
  end
  
  L3_2(L4_2, L5_2)
end

L12_1.load_ui = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2
  L2_2 = A1_2.model
  L2_2 = L2_2.expedition
  L4_2 = L2_2
  L3_2 = L2_2.is_active
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    L3_2 = L3_1.instance
    L3_2 = L3_2.guild
    L4_2 = L3_2
    L3_2 = L3_2.is_my_guild
    L5_2 = A1_2.id
    L3_2 = L3_2(L4_2, L5_2)
    if L3_2 then
      L4_2 = L2_2
      L3_2 = L2_2.chest_available_for_user
      L5_2 = L3_1.instance
      L6_2 = L5_2
      L5_2 = L5_2.server_time
      L5_2 = L5_2(L6_2)
      L6_2 = L3_1.instance
      L6_2 = L6_2.user_id
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if L3_2 then
        goto lbl_25
      end
    end
    L3_2 = false
    return L3_2
  end
  ::lbl_25::
  L4_2 = L2_2
  L3_2 = L2_2.get_active
  L3_2, L4_2 = L3_2(L4_2)
  L5_2 = L2_1.expedition_stage_lines
  L5_2 = L5_2.by_id
  L5_2 = L5_2[L3_2]
  L6_2 = A0_2._layout
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "header"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L0_1.format
  L8_2 = {}
  L9_2 = TRSTR
  L9_2 = L9_2["guild_expedition.event.level_text"]
  L8_2.level = L4_2
  L8_2[1] = L9_2
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L6_2 = L3_1.instance
  L6_2 = L6_2.guild
  L7_2 = L6_2
  L6_2 = L6_2.is_my_guild
  L8_2 = A1_2.id
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = L3_1.instance
    L7_2 = L7_2.guild
    L8_2 = L7_2
    L7_2 = L7_2.get_attacks_count
    L9_2 = L3_1.instance
    L9_2 = L9_2.user_id
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "content_text"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["guild_expedition.attacks.my"]
    L10_2.count = L7_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2.caption = L9_2
  end
  if L6_2 then
    L8_2 = L2_2
    L7_2 = L2_2.chest_available_for_user
    L9_2 = L3_1.instance
    L10_2 = L9_2
    L9_2 = L9_2.server_time
    L9_2 = L9_2(L10_2)
    L10_2 = L3_1.instance
    L10_2 = L10_2.user_id
    L7_2 = L7_2(L8_2, L9_2, L10_2)
    if L7_2 then
      L7_2 = A0_2._layout
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "background"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = false
      L7_2 = A0_2._layout
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "get"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = true
      L7_2 = A0_2._layout
      L8_2 = L7_2
      L7_2 = L7_2.findWidget
      L9_2 = "scene"
      L7_2 = L7_2(L8_2, L9_2)
      L7_2.visible = true
      L8_2 = L8_1
      L8_2 = L8_2()
      L10_2 = L8_2
      L9_2 = L8_2.load
      L11_2 = {}
      L11_2.animation_name = "/images/chests.nxa#pairs"
      L11_2.shadow = true
      L11_2.scale = 0.3
      L11_2.widget = L7_2
      L12_2 = {}
      L13_2 = L7_2.width
      L13_2 = L13_2 / 2
      L14_2 = L7_2.height
      L14_2 = L14_2 - 4.5
      L12_2[1] = L13_2
      L12_2[2] = L14_2
      L11_2.pos = L12_2
      L9_2(L10_2, L11_2)
      L10_2 = L8_2
      L9_2 = L8_2.play
      L11_2 = "jamp"
      L12_2 = true
      L9_2(L10_2, L11_2, L12_2)
  end
  else
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "background"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = true
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "get"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "scene"
    L7_2 = L7_2(L8_2, L9_2)
    L7_2.visible = false
    L7_2 = L5_1.fill_layout
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "item_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = L5_2.items_list
    L9_2 = L9_2[L4_2]
    L7_2(L8_2, L9_2)
    L7_2 = L3_1.instance
    L9_2 = L7_2
    L8_2 = L7_2.server_time
    L8_2 = L8_2(L9_2)
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "progress"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = A1_2.model
    L10_2 = L10_2.expedition_map
    L11_2 = L10_2
    L10_2 = L10_2.get_conquered_count
    L10_2, L11_2 = L10_2(L11_2)
    L9_2.progressRange = L11_2
    L9_2.progressPosition = L10_2
    L13_2 = L9_2
    L12_2 = L9_2.findWidget
    L14_2 = "label"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = tostring
    L14_2 = L10_2
    L13_2 = L13_2(L14_2)
    L14_2 = "/"
    L15_2 = tostring
    L16_2 = L11_2
    L15_2 = L15_2(L16_2)
    L13_2 = L13_2 .. L14_2 .. L15_2
    L12_2.caption = L13_2
    L12_2 = A0_2._layout
    L13_2 = L12_2
    L12_2 = L12_2.findWidget
    L14_2 = "progress_text_compact"
    L12_2 = L12_2(L13_2, L14_2)
    L13_2 = TRSTR
    L13_2 = L13_2.progress
    L14_2 = ": #0fe7ff"
    L15_2 = tostring
    L16_2 = L10_2
    L15_2 = L15_2(L16_2)
    L16_2 = "/"
    L17_2 = tostring
    L18_2 = L11_2
    L17_2 = L17_2(L18_2)
    L13_2 = L13_2 .. L14_2 .. L15_2 .. L16_2 .. L17_2
    L12_2.caption = L13_2
    L13_2 = L2_2
    L12_2 = L2_2.get_bonus_chest_state
    L14_2 = L8_2
    L12_2, L13_2 = L12_2(L13_2, L14_2)
    if L12_2 == "active" then
      L14_2 = A0_2._layout
      L15_2 = L14_2
      L14_2 = L14_2.findWidget
      L16_2 = "bonus_status"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = "#ffffff"
      L16_2 = L0_1.format
      L17_2 = {}
      L18_2 = TRSTR
      L18_2 = L18_2["guild_expedition.event.bonus_active"]
      L19_2 = L1_1.timediff_tostring
      L20_2 = L13_2
      L19_2 = L19_2(L20_2)
      L17_2.time_left = L19_2
      L17_2[1] = L18_2
      L16_2 = L16_2(L17_2)
      L15_2 = L15_2 .. L16_2
      L14_2.caption = L15_2
    else
      L14_2 = A0_2._layout
      L15_2 = L14_2
      L14_2 = L14_2.findWidget
      L16_2 = "bonus_status"
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = TRSTR
      L15_2 = L15_2["guild_expedition.event.bonus_inactive"]
      L14_2.caption = L15_2
    end
    if not L6_2 then
      L14_2 = A0_2._layout
      L15_2 = L14_2
      L14_2 = L14_2.findWidget
      L16_2 = "raids"
      L14_2 = L14_2(L15_2, L16_2)
      L14_2.visible = true
      L15_2 = A0_2._layout
      L16_2 = L15_2
      L15_2 = L15_2.findWidget
      L17_2 = "progress_block"
      L15_2 = L15_2(L16_2, L17_2)
      L16_2 = {}
      L17_2 = L14_2.position
      L17_2 = L17_2.left
      L18_2 = L15_2.size
      L18_2 = L18_2.width
      L17_2 = L17_2 - L18_2
      L17_2 = L17_2 - 4
      L18_2 = L15_2.position
      L18_2 = L18_2.top
      L16_2[1] = L17_2
      L16_2[2] = L18_2
      L15_2.position = L16_2
    end
  end
  L7_2 = true
  return L7_2
end

L12_1.update_data = L13_1

function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A1_2 or nil
  if not A1_2 then
    L3_2 = A0_2._container
    L3_2 = L3_2.size
  end
  L4_2 = L12_1.baseclass
  L4_2 = L4_2.resize
  L5_2 = A0_2
  L6_2 = L3_2
  L7_2 = A2_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "progress_block"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not A2_2
  L4_2.visible = L5_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "button_top"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = not A2_2
  L4_2.visible = L5_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "progress_text_compact"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = A2_2
  L4_2 = A0_2._layout
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "bonus_status"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = {}
  L6_2 = math
  L6_2 = L6_2.min
  L7_2 = L4_2.size
  L7_2 = L7_2.width
  L8_2 = L3_2.width
  L9_2 = L4_2.coord
  L9_2 = L9_2.left
  L8_2 = L8_2 - L9_2
  L8_2 = L8_2 - 5
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L4_2.size
  L7_2 = L7_2.height
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.size = L5_2
  L5_2 = A0_2._layout
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "button"
  L5_2 = L5_2(L6_2, L7_2)
  if A2_2 then
    L6_2 = A0_2._layout
    L6_2 = L6_2.width
    L6_2 = L6_2 - 80
    L6_2 = L6_2 - 6
    if L6_2 then
      goto lbl_62
    end
  end
  L6_2 = A0_2._layout
  L6_2 = L6_2.width
  L6_2 = L6_2 - 172
  ::lbl_62::
  L7_2 = {}
  L8_2 = L6_2
  if A2_2 then
    L9_2 = 6
    if L9_2 then
      goto lbl_70
    end
  end
  L9_2 = 15
  ::lbl_70::
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2.position = L7_2
  L7_2 = A0_2._layout
  L8_2 = L7_2
  L7_2 = L7_2.findWidget
  L9_2 = "get_lable"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = 15
  L10_2 = L7_2.position
  L10_2 = L10_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L8_2 = MyGUI
  L8_2 = L8_2.IntSize
  L9_2 = 422
  L10_2 = L7_2.size
  L10_2 = L10_2.height
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.size = L8_2
  if A2_2 then
    L8_2 = A0_2._layout
    L9_2 = L8_2
    L8_2 = L8_2.findWidget
    L10_2 = "item_icon"
    L8_2 = L8_2(L9_2, L10_2)
    L9_2 = MyGUI
    L9_2 = L9_2.IntSize
    L10_2 = 38
    L11_2 = 34
    L9_2 = L9_2(L10_2, L11_2)
    L8_2.size = L9_2
    L9_2 = A0_2._layout
    L10_2 = L9_2
    L9_2 = L9_2.findWidget
    L11_2 = "header"
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = MyGUI
    L10_2 = L10_2.IntPoint
    L11_2 = 50
    L12_2 = L9_2.position
    L12_2 = L12_2.top
    L10_2 = L10_2(L11_2, L12_2)
    L9_2.position = L10_2
    L10_2 = A0_2._layout
    L11_2 = L10_2
    L10_2 = L10_2.findWidget
    L12_2 = "content_text"
    L10_2 = L10_2(L11_2, L12_2)
    L11_2 = {}
    L12_2 = 50
    L13_2 = L10_2.position
    L13_2 = L13_2.top
    L11_2[1] = L12_2
    L11_2[2] = L13_2
    L10_2.position = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 6
    L13_2 = L4_2.position
    L13_2 = L13_2.top
    L11_2 = L11_2(L12_2, L13_2)
    L4_2.position = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 6
    L13_2 = L7_2.position
    L13_2 = L13_2.top
    L11_2 = L11_2(L12_2, L13_2)
    L7_2.position = L11_2
    L11_2 = MyGUI
    L11_2 = L11_2.IntSize
    L12_2 = 162
    L13_2 = L7_2.size
    L13_2 = L13_2.height
    L11_2 = L11_2(L12_2, L13_2)
    L7_2.size = L11_2
  end
end

L12_1.resize = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._time
  L2_2 = L2_2 - A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._time
  if L2_2 < 0 then
    A0_2._time = 1
    L3_2 = A0_2
    L2_2 = A0_2.timer_update
    L2_2(L3_2)
  end
end

L12_1.update = L13_1

function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L3_1.instance
  L2_2 = L1_2
  L1_2 = L1_2.server_time
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._window
  L3_2 = L2_2
  L2_2 = L2_2.get_guild_info_controller
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2.guild
  L4_2 = L3_2.model
  L4_2 = L4_2.expedition
  L6_2 = L4_2
  L5_2 = L4_2.is_active
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  L5_2 = L3_1.instance
  L5_2 = L5_2.guild
  L6_2 = L5_2
  L5_2 = L5_2.is_my_guild
  L7_2 = L3_2.id
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = L4_2
    L5_2 = L4_2.chest_available_for_user
    L7_2 = L3_1.instance
    L8_2 = L7_2
    L7_2 = L7_2.server_time
    L7_2 = L7_2(L8_2)
    L8_2 = L3_1.instance
    L8_2 = L8_2.user_id
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    if L5_2 then
      return
    end
  end
  L6_2 = L4_2
  L5_2 = L4_2.get_bonus_chest_state
  L7_2 = L1_2
  L5_2, L6_2 = L5_2(L6_2, L7_2)
  if L5_2 == "active" then
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "bonus_status"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = "#ffffff"
    L9_2 = L0_1.format
    L10_2 = {}
    L11_2 = TRSTR
    L11_2 = L11_2["guild_expedition.event.bonus_active"]
    L12_2 = L1_1.timediff_tostring
    L13_2 = L6_2
    L12_2 = L12_2(L13_2)
    L10_2.time_left = L12_2
    L10_2[1] = L11_2
    L9_2 = L9_2(L10_2)
    L8_2 = L8_2 .. L9_2
    L7_2.caption = L8_2
  else
    L7_2 = A0_2._layout
    L8_2 = L7_2
    L7_2 = L7_2.findWidget
    L9_2 = "bonus_status"
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = TRSTR
    L8_2 = L8_2["guild_expedition.event.bonus_inactive"]
    L7_2.caption = L8_2
  end
end

L12_1.timer_update = L13_1

function L13_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "events_list"
  return L2_2(L3_2, L4_2)
end

L12_1.get_container = L13_1
return L12_1
