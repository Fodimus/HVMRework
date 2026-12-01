local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1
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
L6_1 = "ui.message_box"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "window.actions.depths_chaos.stage_start_wnd"
L6_1 = L6_1(L7_1)
L7_1 = L0_1.class
L8_1 = L1_1
L7_1 = L7_1(L8_1)
L7_1.name = "depths_chaos.room_base_wnd"
L7_1.parent_visible = true

function L8_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2
  L5_2 = L7_1.baseclass
  L5_2 = L5_2._init
  L6_2 = A0_2
  L5_2(L6_2)
  A0_2.log = A4_2
  A0_2._reskin = A1_2
  A0_2._point_id = A2_2
  A0_2._room_id = A3_2
  A0_2._battle_buff_type = "none"
end

L7_1._init = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = L3_1.instance
  L2_2 = L1_2.depths_chaos
  L3_2 = L2_2
  L2_2 = L2_2.get_action_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  A0_2._action_info = L2_2
  L2_2 = L1_2.model
  L2_2 = L2_2.depths_chaos_map
  L3_2 = A0_2._point_id
  L3_2 = L2_2[L3_2]
  A0_2._point = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump
  L3_2 = L3_2(L4_2)
  A0_2._point_data = L3_2
  L3_2 = A0_2._point
  L4_2 = L3_2
  L3_2 = L3_2.dump_current_room
  L5_2 = A0_2._room_id
  L3_2 = L3_2(L4_2, L5_2)
  A0_2.room_data = L3_2
  L4_2 = A0_2
  L3_2 = A0_2.load_header
  L3_2(L4_2)
  L4_2 = A0_2
  L3_2 = A0_2.setup_window
  L3_2(L4_2)
end

L7_1.on_show = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "title_back"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L2_2 = application
    L2_2 = L2_2.resources
    L3_2 = L2_2
    L2_2 = L2_2.GetDelayedImage
    L4_2 = "gamedata/art/bingo_titans/back_shadow.nxi"
    L2_2 = L2_2(L3_2, L4_2)
    L1_2.image = L2_2
  end
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "wnd_caption"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = A0_2._point_data
    L3_2 = L3_2.quality
    L4_2 = L6_1.get_quality_text_color
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L6_2 = L2_2
    L5_2 = L2_2.setProperty
    L7_2 = "TextColour"
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
end

L7_1.load_header = L8_1

function L8_1(A0_2)
  local L1_2, L2_2
  L1_2 = L7_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.setup_window
  L1_2(L2_2)
end

L7_1.on_show_modal = L8_1

function L8_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = ipairs
  L2_2 = A0_2.battle_buffs_info
  if not L2_2 then
    L2_2 = {}
  end
  L1_2, L2_2, L3_2 = L1_2(L2_2)
  for L4_2, L5_2 in L1_2, L2_2, L3_2 do
    L6_2 = A0_2.root
    L7_2 = L6_2
    L6_2 = L6_2.findWidget
    L8_2 = "buff_"
    L9_2 = L4_2
    L8_2 = L8_2 .. L9_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L8_2 = A0_2
      L7_2 = A0_2.fill_buff
      L9_2 = L6_2
      L10_2 = L5_2
      L11_2 = L4_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
    end
  end
end

L7_1.setup_ui = L8_1

function L8_1(A0_2, A1_2, A2_2)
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

L7_1.fill_buff = L8_1

function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L2_1.depths_chaos_complete_room
  L3_2 = {}
  L4_2 = A0_2._point_id
  L3_2.point_id = L4_2
  L4_2 = A0_2.room_data
  L4_2 = L4_2.room_id
  L3_2.room_id = L4_2
  L4_2 = A0_2._battle_buff_type
  L3_2.room_type = L4_2
  L3_2.variant_id = A1_2
  L4_2 = A0_2.log
  L3_2.log = L4_2
  return L2_2(L3_2)
end

L7_1.create_choose_cmd = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = A0_2.command_in_progress
  if L3_2 then
    return
  end
  A0_2.command_in_progress = true
  L4_2 = A0_2
  L3_2 = A0_2.create_choose_cmd
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_1.instance
  L6_2 = L4_2
  L5_2 = L4_2.execute_drop
  L7_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L7_2 = A0_2
    L6_2 = A0_2.send_stat_mechanics
    L8_2 = L3_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
    L7_2 = A0_2
    L6_2 = A0_2.drop_rewards
    L8_2 = A1_2
    L9_2 = L5_2
    L10_2 = L3_2
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L7_2 = A0_2
    L6_2 = A0_2.close
    L6_2(L7_2)
    A0_2.accepted = true
  else
    A0_2.command_in_progress = nil
    L6_2 = L5_1.show
    L7_2 = {}
    L8_2 = TRSTR
    L8_2 = L8_2.ERROR
    L7_2.title = L8_2
    L8_2 = L4_2.guild
    L8_2 = L8_2.format_error_message
    L9_2 = nil
    L10_2 = "chat.red_envelope_failed"
    L8_2 = L8_2(L9_2, L10_2)
    L7_2.text = L8_2
    L6_2(L7_2)
  end
end

L7_1.do_choose_buff = L8_1

function L8_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2
  if A2_2 then
    L5_2 = A2_2
    L4_2 = A2_2.free
    L4_2(L5_2)
  end
end

L7_1.drop_rewards = L8_1

function L8_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2
  L3_2 = L3_1.instance
  L4_2 = L3_2.model
  L4_2 = L4_2.depths_chaos_map
end

L7_1.send_stat_mechanics = L8_1
L8_1 = {}
L9_1 = "#43d1ff"
L10_1 = "#ff42ff"
L11_1 = "#ffd700"
L8_1[1] = L9_1
L8_1[2] = L10_1
L8_1[3] = L11_1

function L9_1(A0_2)
  local L1_2
  L1_2 = L8_1[A0_2]
  if not L1_2 then
    L1_2 = L8_1[1]
  end
  return L1_2
end

L7_1.get_quality_color = L9_1
L9_1 = {}
L10_1 = "blue_glow"
L11_1 = "pink_glow"
L12_1 = "yellow_glow"
L9_1[1] = L10_1
L9_1[2] = L11_1
L9_1[3] = L12_1
L10_1 = {}
L11_1 = "blue_spark"
L12_1 = "pink_spark"
L13_1 = "yellow_spark"
L10_1[1] = L11_1
L10_1[2] = L12_1
L10_1[3] = L13_1

function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A1_2
  L2_2 = A1_2.findWidget
  L4_2 = "glow"
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = application
    L3_2 = L3_2.resources
    L4_2 = L3_2
    L3_2 = L3_2.GetDelayedImage
    L5_2 = "gamedata/art/newbie_packs/"
    L6_2 = L9_1[A0_2]
    L7_2 = ".nxi"
    L5_2 = L5_2 .. L6_2 .. L7_2
    L3_2 = L3_2(L4_2, L5_2)
    L2_2.image = L3_2
  end
  L4_2 = A1_2
  L3_2 = A1_2.findWidget
  L5_2 = "spark"
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = application
    L4_2 = L4_2.resources
    L5_2 = L4_2
    L4_2 = L4_2.GetDelayedImage
    L6_2 = "gamedata/art/newbie_packs/"
    L7_2 = L10_1[A0_2]
    L8_2 = ".nxi"
    L6_2 = L6_2 .. L7_2 .. L8_2
    L4_2 = L4_2(L5_2, L6_2)
    L3_2.image = L4_2
  end
end

L7_1.fill_quality_glow = L11_1
return L7_1
