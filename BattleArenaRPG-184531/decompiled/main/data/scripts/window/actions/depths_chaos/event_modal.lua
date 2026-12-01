local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "utils.animation"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "ui.modal_base"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "client.context"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "client.utils"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "model.commands"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "model.defs"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "utils.time"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "ui.string"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "ui.player_cell"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "ui.notification_popup"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "ui.resource_drop_label"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "window.guild.guild_modal"
L12_1 = L12_1(L13_1)
L13_1 = require
L14_1 = "window.actions.depths_chaos.general_modal"
L13_1 = L13_1(L14_1)
L14_1 = L0_1.class
L15_1 = L2_1
L14_1 = L14_1(L15_1)
L14_1.name = "depths_chaos_event_modal"
L15_1 = L13_1.update_quests_panel
L14_1.update_quests_panel = L15_1
L15_1 = 5
L16_1 = 0.3
L17_1 = {}
L17_1[13] = 0.22
L17_1[14] = 0.22
L17_1[15] = 0.22
L17_1[16] = 0.22
L18_1 = {}
L19_1 = "#ffdc73"
L20_1 = "#c0c0c0"
L21_1 = "#cd7f32"
L18_1[1] = L19_1
L18_1[2] = L20_1
L18_1[3] = L21_1
L19_1 = 0.7667
L20_1 = 2.3333
L21_1 = {}
L21_1[13] = 1
L21_1[14] = 1.3
L21_1[15] = 1
L21_1[16] = 1.3
L22_1 = {}
L23_1 = "snd_blow_sword_1"
L24_1 = "snd_blow_sword_2"
L25_1 = "snd_blow_sword_3"
L22_1[1] = L23_1
L22_1[2] = L24_1
L22_1[3] = L25_1
L23_1 = {}
L24_1 = "snd_nibbler_death"
L25_1 = "snd_voron_death"
L26_1 = "snd_shaman_bear_death"
L23_1[1] = L24_1
L23_1[2] = L25_1
L23_1[3] = L26_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L1_2(L2_2)
  A0_2.layout = "ui/actions/depths_chaos/event_window.layout"
  A0_2._time = 0
  L1_2 = L3_1.instance
  L1_2 = L1_2.depths_chaos_event_controller
  A0_2._controller = L1_2
  A0_2._guild_modal = nil
  A0_2._guild_info_controller = nil
  A0_2._multi_attack = false
end

L14_1._init = L24_1

function L24_1(A0_2)
  local L1_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.model
  L1_2 = L1_2.depths_chaos_event
  return L1_2
end

L14_1.get_model = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L2_2 = L1_2.id
      L3_2 = A0_2._guild_id
      if L2_2 == L3_2 then
        goto lbl_17
      end
    end
  end
  L3_2 = A0_2
  L2_2 = A0_2.close
  L2_2(L3_2)
  L2_2 = false
  do return L2_2 end
  ::lbl_17::
  L2_2 = true
  return L2_2
end

L14_1.check_guild = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show
  L2_2 = A0_2
  L1_2(L2_2)
  L1_2 = A0_2.souls_label
  if not L1_2 then
    L1_2 = L11_1
    L2_2 = A0_2.root
    L3_2 = L2_2
    L2_2 = L2_2.findWidget
    L4_2 = "souls"
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = A0_2
    L1_2 = L1_2(L2_2, L3_2)
    A0_2.souls_label = L1_2
  end
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "members"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._members_scroll_bound
  if not L2_2 then
    L3_2 = L1_2
    L2_2 = L1_2.scrollBegin
    
    function L4_2()
      local L0_3, L1_3, L2_3
      L0_3 = A0_2._members_scroll_thread
      if L0_3 then
        return
      end
      A0_2._members_scroll_thread = true
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.start_thread
      
      function L2_3()
        local L0_4, L1_4
        while true do
          L0_4 = A0_2._members_scroll_thread
          if not L0_4 then
            break
          end
          L0_4 = L1_2.scrollActive
          if not L0_4 then
            break
          end
          L0_4 = A0_2
          L1_4 = L0_4
          L0_4 = L0_4.update_pinned_member
          L0_4(L1_4)
          L0_4 = coroutine
          L0_4 = L0_4.yield
          L0_4()
        end
        A0_2._members_scroll_thread = nil
        L0_4 = A0_2
        L1_4 = L0_4
        L0_4 = L0_4.update_pinned_member
        L0_4(L1_4)
      end
      
      L0_3(L1_3, L2_3)
    end
    
    L2_2(L3_2, L4_2)
    L3_2 = L1_2
    L2_2 = L1_2.scrollComplete
    
    function L4_2()
      local L0_3, L1_3
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.update_pinned_member
      L0_3(L1_3)
    end
    
    L2_2(L3_2, L4_2)
    A0_2._members_scroll_bound = true
  end
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L4_2 = L3_1.instance
  L5_2 = L4_2
  L4_2 = L4_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
  L3_2 = L2_2.active
  if not L3_2 then
    L4_2 = A0_2
    L3_2 = A0_2.close
    L3_2(L4_2)
    return
  end
  L3_2 = A0_2._controller
  L4_2 = L3_2
  L3_2 = L3_2.load_info
  L3_2(L4_2)
  L3_2 = L2_2.current_season
  L3_2 = L3_2.id
  A0_2._season_id = L3_2
  L3_2 = L2_2.def
  L3_2 = L3_2.reskin
  A0_2._reskin = L3_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "description"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = TRSTR
  L4_2 = L4_2["depths_chaos_event.description"]
  L3_2.caption = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "background"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.background_file
  L5_2 = "shared/gamedata/art/actions/depths_chaos_event/"
  L6_2 = A0_2._reskin
  L7_2 = "/window_back"
  L5_2 = L5_2 .. L6_2 .. L7_2
  L4_2 = L4_2(L5_2)
  L3_2.background = L4_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "guild_chest_icon"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = application
  L4_2 = L4_2.resources
  L5_2 = L4_2
  L4_2 = L4_2.GetDelayedImage
  L6_2 = "gamedata/art/depths_chaos_event/"
  L7_2 = A0_2._reskin
  L8_2 = "/guild_chest.nxi"
  L6_2 = L6_2 .. L7_2 .. L8_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.image = L4_2
  L3_2 = L3_1.instance
  L3_2 = L3_2.guild
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_joined
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L3_2.id
      if L4_2 then
        goto lbl_96
      end
    end
  end
  L4_2 = nil
  ::lbl_96::
  A0_2._guild_id = L4_2
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_joined
    L4_2 = L4_2(L5_2)
    if L4_2 then
      L4_2 = L12_1
      L4_2 = L4_2()
      A0_2._guild_modal = L4_2
      L4_2 = A0_2._guild_modal
      L5_2 = L4_2
      L4_2 = L4_2.get_guild_info_controller
      L4_2 = L4_2(L5_2)
      A0_2._guild_info_controller = L4_2
      L4_2 = A0_2._guild_info_controller
      L5_2 = L4_2
      L4_2 = L4_2.load_cached
      L4_2(L5_2)
    end
  end
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "platform"
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = application
  L5_2 = L5_2.resources
  L6_2 = L5_2
  L5_2 = L5_2.GetDelayedImage
  L7_2 = "gamedata/art/season_battle/season_battle_platform.nxi"
  L5_2 = L5_2(L6_2, L7_2)
  L4_2.image = L5_2
  L5_2 = shaders
  L5_2 = L5_2.grayscaled_s
  L4_2.shader = L5_2
  A0_2._closed = false
  L5_2 = require
  L6_2 = "window.actions.depths_chaos.event_road"
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  A0_2._road = L5_2
  L6_2 = A0_2
  L5_2 = A0_2.refresh_guild_info
  L5_2(L6_2)
end

L14_1.on_show = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = "demons/"
  L3_2 = A1_2 or L3_2
  if not A1_2 then
    L3_2 = 1
  end
  L2_2 = L2_2 .. L3_2
  L3_2 = A0_2._main_object_asset
  if L3_2 == L2_2 then
    return
  end
  L3_2 = A0_2._main_object
  if L3_2 then
    L3_2 = A0_2._main_object
    L4_2 = L3_2
    L3_2 = L3_2.release
    L3_2(L4_2)
  end
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "object_scene"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = A0_2._main_object_container
  if not L4_2 then
    L4_2 = Sandbox
    L4_2 = L4_2.Container
    L4_2 = L4_2()
    A0_2._main_object_container = L4_2
    L4_2 = A0_2._main_object_container
    L5_2 = L4_2
    L4_2 = L4_2.GetTransformModificator
    L4_2 = L4_2(L5_2)
    L5_2 = Sandbox
    L5_2 = L5_2.Vector2f
    L6_2 = L3_2.width
    L6_2 = L6_2 * 0.5
    L7_2 = L3_2.height
    L7_2 = L7_2 * 0.85
    L5_2 = L5_2(L6_2, L7_2)
    L4_2.Translate = L5_2
    L5_2 = A0_2._main_object_container
    L3_2.object = L5_2
  end
  L4_2 = L17_1[A1_2]
  if not L4_2 then
    L4_2 = L16_1
  end
  L5_2 = L1_1.load_skeleton_animation
  L6_2 = {}
  L6_2.scale = L4_2
  L6_2.mix = 0.15
  L7_2 = "/gamedata/art/depths_chaos_event/"
  L8_2 = L2_2
  L9_2 = ".nxa"
  L7_2 = L7_2 .. L8_2 .. L9_2
  L6_2.skelet = L7_2
  L7_2 = A0_2.thread
  L6_2.thread = L7_2
  L6_2.shared = true
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._main_object_container
  L7_2 = L6_2
  L6_2 = L6_2.AddObject
  L8_2 = L5_2.container
  L6_2(L7_2, L8_2)
  L6_2 = A0_2.thread
  L7_2 = L6_2
  L6_2 = L6_2.AddThread
  L8_2 = L5_2.controller
  L6_2(L7_2, L8_2)
  A0_2._main_object = L5_2
  A0_2._main_object_asset = L2_2
  A0_2._main_object_started = false
end

L14_1.load_animation = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = A0_2._demon
  if L1_2 then
    L1_2 = A0_2._main_object
    if L1_2 then
      L1_2 = A0_2._main_object_started
      if not L1_2 then
        goto lbl_11
      end
    end
  end
  do return end
  ::lbl_11::
  A0_2._main_object_started = true
  L1_2 = A0_2._demon
  if L1_2 then
    L2_2 = L1_2.max_hp
    if L2_2 == 0 then
      L2_2 = A0_2._main_object
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.StartAnimation
      L4_2 = "Death"
      L5_2 = 1
      L2_2(L3_2, L4_2, L5_2)
  end
  else
    L2_2 = A0_2._main_object
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.StartAnimation
    L4_2 = "Appear"
    L5_2 = 1
    L2_2(L3_2, L4_2, L5_2)
    L2_2 = A0_2._main_object
    L2_2 = L2_2.controller
    L3_2 = L2_2
    L2_2 = L2_2.AddAnimation
    L4_2 = "Idle"
    L5_2 = 0
    L2_2(L3_2, L4_2, L5_2)
  end
end

L14_1.update_main_object = L24_1

function L24_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L6_2 = A1_2
  L5_2 = A1_2.findWidget
  L7_2 = "place"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = tostring
  L7_2 = A2_2.place
  L6_2 = L6_2(L7_2)
  L5_2.caption = L6_2
  L6_2 = A2_2.place
  L6_2 = L18_1[L6_2]
  if not L6_2 then
    L6_2 = "#ffffff"
  end
  L5_2.textColour = L6_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "player_name"
  L6_2 = L6_2(L7_2, L8_2)
  if A3_2 then
    L7_2 = TRSTR
    L7_2 = L7_2.YOU
    if L7_2 then
      goto lbl_24
    end
  end
  L7_2 = A2_2.name
  ::lbl_24::
  L6_2.caption = L7_2
  L7_2 = A1_2
  L6_2 = A1_2.findWidget
  L8_2 = "contribution"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L8_1.int_to_string
  L8_2 = A2_2.scores
  L7_2 = L7_2(L8_2)
  L6_2.caption = L7_2
  L8_2 = A1_2
  L7_2 = A1_2.findWidget
  L9_2 = "contribution_icon"
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MyGUI
  L8_2 = L8_2.IntPoint
  L9_2 = L6_2.left
  L10_2 = L6_2.textSize
  L10_2 = L10_2.width
  L9_2 = L9_2 + L10_2
  L9_2 = L9_2 + 3
  L10_2 = L6_2.top
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.position = L8_2
  L8_2 = L9_1.fill_player_cell
  L10_2 = A1_2
  L9_2 = A1_2.findWidget
  L11_2 = "avatar"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A2_2
  L8_2(L9_2, L10_2)
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "member_background"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = not A3_2 and L9_2
  L8_2.visible = L9_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "first_member_background"
  L8_2 = L8_2(L9_2, L10_2)
  L9_2 = A4_2 or L9_2
  if A4_2 then
    L9_2 = not A3_2
  end
  L8_2.visible = L9_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "self_member_background"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = A3_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "self_member_frame"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = A3_2
  L9_2 = A1_2
  L8_2 = A1_2.findWidget
  L10_2 = "selected"
  L8_2 = L8_2(L9_2, L10_2)
  L8_2.visible = false
  L9_2 = A1_2
  L8_2 = A1_2.eventMouseButtonClick
  
  function L10_2()
    local L0_3, L1_3, L2_3
    L0_3 = A0_2._locked
    if L0_3 then
      return
    end
    L0_3 = require
    L1_3 = "window.player_info_modal"
    L0_3 = L0_3(L1_3)
    L0_3 = L0_3.load_and_show
    L1_3 = A2_2.uid
    L2_3 = {}
    L2_3.edit_guild = true
    L2_3.skip_guild_info = true
    L0_3(L1_3, L2_3)
  end
  
  L8_2(L9_2, L10_2)
end

L14_1.fill_member = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "members"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "members_overlay"
  L2_2 = L2_2(L3_2, L4_2)
  L4_2 = L1_2
  L3_2 = L1_2.destroyAllChilds
  L3_2(L4_2)
  L4_2 = L2_2
  L3_2 = L2_2.destroyAllChilds
  L3_2(L4_2)
  A0_2._my_member_cell = nil
  A0_2._my_member_data = nil
  A0_2._pinned_member_cell = nil
  L3_2 = L3_1.instance
  L3_2 = L3_2.guild
  if L3_2 then
    L5_2 = L3_2
    L4_2 = L3_2.is_joined
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_25
    end
  end
  do return end
  ::lbl_25::
  L4_2 = {}
  L5_2 = ipairs
  L6_2 = A0_2._controller
  L6_2 = L6_2.members_top
  if not L6_2 then
    L6_2 = {}
  end
  L5_2, L6_2, L7_2 = L5_2(L6_2)
  for L8_2, L9_2 in L5_2, L6_2, L7_2 do
    L10_2 = L9_2.uid
    L4_2[L10_2] = L9_2
  end
  L5_2 = {}
  L6_2 = A0_2._guild_info_controller
  if L6_2 then
    L6_2 = A0_2._guild_info_controller
    L6_2 = L6_2.guild
  end
  L7_2 = ipairs
  if L6_2 then
    L8_2 = L6_2.members
    if L8_2 then
      goto lbl_51
    end
  end
  L8_2 = {}
  ::lbl_51::
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.uid
    L12_2 = L4_2[L12_2]
    L13_2 = table
    L13_2 = L13_2.insert
    L14_2 = L5_2
    L15_2 = {}
    L16_2 = L11_2.uid
    L15_2.uid = L16_2
    L16_2 = L11_2.name
    L15_2.name = L16_2
    L16_2 = L11_2.avatar
    L15_2.avatar = L16_2
    L16_2 = L11_2.icon
    L15_2.icon = L16_2
    L16_2 = L11_2.user_icon
    L15_2.user_icon = L16_2
    L16_2 = L11_2.vip
    L15_2.vip = L16_2
    L16_2 = L11_2.vip_level
    L15_2.vip_level = L16_2
    L16_2 = L11_2.level
    L15_2.level = L16_2
    L16_2 = L11_2.team_level
    L15_2.team_level = L16_2
    if L12_2 then
      L16_2 = L12_2.scores
      if L16_2 then
        goto lbl_83
      end
    end
    L16_2 = 0
    ::lbl_83::
    L15_2.scores = L16_2
    L13_2(L14_2, L15_2)
    L13_2 = L11_2.uid
    L4_2[L13_2] = nil
  end
  L7_2 = ipairs
  L8_2 = A0_2._controller
  L8_2 = L8_2.members_top
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = L11_2.uid
    L12_2 = L4_2[L12_2]
    if L12_2 then
      L12_2 = table
      L12_2 = L12_2.insert
      L13_2 = L5_2
      L14_2 = L11_2
      L12_2(L13_2, L14_2)
    end
  end
  L7_2 = table
  L7_2 = L7_2.sort
  L8_2 = L5_2
  
  function L9_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.scores
    L3_3 = A1_3.scores
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  
  L7_2(L8_2, L9_2)
  L7_2 = ipairs
  L8_2 = L5_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L11_2.place = L10_2
  end
  L7_2 = 0
  L8_2 = 2
  L9_2 = 6
  L10_2 = ipairs
  L11_2 = L5_2
  L10_2, L11_2, L12_2 = L10_2(L11_2)
  for L13_2, L14_2 in L10_2, L11_2, L12_2 do
    L15_2 = MyGUI
    L15_2 = L15_2.LayoutManager
    L15_2 = L15_2.getInstancePtr
    L15_2 = L15_2()
    L16_2 = L15_2
    L15_2 = L15_2.loadLayout
    L17_2 = "ui/actions/depths_chaos/event_member_cell.layout"
    L18_2 = ""
    L19_2 = L1_2
    L15_2 = L15_2(L16_2, L17_2, L18_2, L19_2)
    L15_2 = L15_2[1]
    L7_2 = L15_2.height
    L16_2 = MyGUI
    L16_2 = L16_2.IntPoint
    L17_2 = 0
    L18_2 = L13_2 - 1
    L19_2 = L7_2 + L8_2
    L18_2 = L18_2 * L19_2
    L18_2 = L9_2 + L18_2
    L16_2 = L16_2(L17_2, L18_2)
    L15_2.position = L16_2
    L16_2 = L14_2.uid
    L17_2 = L3_1.instance
    L17_2 = L17_2.user_id
    L16_2 = L16_2 == L17_2
    L18_2 = A0_2
    L17_2 = A0_2.fill_member
    L19_2 = L15_2
    L20_2 = L14_2
    L21_2 = L16_2
    L22_2 = L13_2 == 1
    L17_2(L18_2, L19_2, L20_2, L21_2, L22_2)
    if L16_2 then
      A0_2._my_member_cell = L15_2
      A0_2._my_member_data = L14_2
    end
  end
  L10_2 = MyGUI
  L10_2 = L10_2.IntSize
  L11_2 = L1_2.width
  L12_2 = #L5_2
  L13_2 = L7_2 + L8_2
  L12_2 = L12_2 * L13_2
  L12_2 = L9_2 + L12_2
  L10_2 = L10_2(L11_2, L12_2)
  L1_2.canvasSize = L10_2
  L10_2 = A0_2._my_member_cell
  if L10_2 then
    L10_2 = MyGUI
    L10_2 = L10_2.LayoutManager
    L10_2 = L10_2.getInstancePtr
    L10_2 = L10_2()
    L11_2 = L10_2
    L10_2 = L10_2.loadLayout
    L12_2 = "ui/actions/depths_chaos/event_member_cell.layout"
    L13_2 = ""
    L14_2 = L2_2
    L10_2 = L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = L10_2[1]
    L11_2 = MyGUI
    L11_2 = L11_2.IntPoint
    L12_2 = 0
    L13_2 = L2_2.height
    L14_2 = L10_2.height
    L13_2 = L13_2 - L14_2
    L11_2 = L11_2(L12_2, L13_2)
    L10_2.position = L11_2
    L12_2 = A0_2
    L11_2 = A0_2.fill_member
    L13_2 = L10_2
    L14_2 = A0_2._my_member_data
    L15_2 = true
    L16_2 = false
    L11_2(L12_2, L13_2, L14_2, L15_2, L16_2)
    A0_2._pinned_member_cell = L10_2
  end
  L11_2 = A0_2
  L10_2 = A0_2.update_pinned_member
  L10_2(L11_2)
end

L14_1.fill_members = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._my_member_cell
  if L1_2 then
    L1_2 = A0_2._pinned_member_cell
    if L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L1_2 = A0_2._pinned_member_cell
  L2_2 = A0_2._my_member_cell
  L2_2 = L2_2.absoluteTop
  L3_2 = A0_2._pinned_member_cell
  L3_2 = L3_2.absoluteTop
  L2_2 = L2_2 > L3_2
  L1_2.visible = L2_2
end

L14_1.update_pinned_member = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._locked
  if not L2_2 then
    L2_2 = A0_2._closed
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L3_2 = A0_2
  L2_2 = A0_2.check_guild
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    return
  end
  L2_2 = A0_2._loading_guild
  if L2_2 then
    L2_2 = A0_2._refresh_guild_again
    if not L2_2 then
      L2_2 = A1_2
    end
    A0_2._refresh_guild_again = L2_2
    return
  end
  A0_2._loading_guild = true
  L3_2 = A0_2
  L2_2 = A0_2.update_view
  L2_2(L3_2)
  L3_2 = A0_2
  L2_2 = A0_2.start_thread
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    repeat
      L0_3 = A0_2._closed
      if not L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.check_guild
        L0_3 = L0_3(L1_3)
        if L0_3 then
          goto lbl_11
        end
      end
      A0_2._loading_guild = false
      do return end
      ::lbl_11::
      A0_2._refresh_guild_again = false
      L0_3 = A1_2
      if not L0_3 then
        L0_3 = A0_2._controller
        L1_3 = L0_3
        L0_3 = L0_3.is_loaded
        L0_3 = L0_3(L1_3)
        if L0_3 then
          goto lbl_23
        end
      end
      L0_3 = A0_2._controller
      L1_3 = L0_3
      L0_3 = L0_3.load_guild_info
      L0_3(L1_3)
      ::lbl_23::
      L0_3 = A0_2._closed
      if not L0_3 then
        L0_3 = A0_2
        L1_3 = L0_3
        L0_3 = L0_3.check_guild
        L0_3 = L0_3(L1_3)
        if L0_3 then
          goto lbl_33
        end
      end
      A0_2._loading_guild = false
      do return end
      ::lbl_33::
      L0_3 = A0_2._guild_info_controller
      if L0_3 then
        L0_3 = A0_2._guild_info_controller
        L1_3 = L0_3
        L0_3 = L0_3.has_memebers_data
        L2_3 = "main"
        L0_3 = L0_3(L1_3, L2_3)
        if not L0_3 then
          L0_3 = A0_2._guild_info_controller
          L1_3 = L0_3
          L0_3 = L0_3.sync_load_info_mode
          L2_3 = "main"
          L3_3 = true
          L0_3(L1_3, L2_3, L3_3)
        end
      end
      L0_3 = A0_2._controller
      L1_3 = L0_3
      L0_3 = L0_3.is_loaded
      L0_3 = L0_3(L1_3)
      if not L0_3 then
        L0_3 = L0_1.pause
        L1_3 = L15_1
        L0_3(L1_3)
        A0_2._refresh_guild_again = true
      end
      L0_3 = A0_2._refresh_guild_again
      A1_2 = L0_3
      L0_3 = A1_2
    until not L0_3
    A0_2._loading_guild = false
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.update_view
    L0_3(L1_3)
  end
  
  L2_2(L3_2, L4_2)
end

L14_1.refresh_guild_info = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L1_2 = A0_2._road
  if L1_2 then
    L1_2 = A0_2._animating_attack
    if not L1_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = A0_2
  L1_2 = A0_2.check_guild
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = L3_1.instance
  L1_2 = L1_2.guild
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.is_joined
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_22
    end
  end
  L2_2 = false
  ::lbl_22::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "members_title"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "members_background"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "members"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "members_overlay"
  L3_2 = L3_2(L4_2, L5_2)
  L3_2.visible = L2_2
  if not L2_2 then
    A0_2._demon = nil
  else
    L3_2 = A0_2._loading_guild
    if not L3_2 then
      L3_2 = A0_2._controller
      L4_2 = L3_2
      L3_2 = L3_2.is_guild_data_ready
      L3_2 = L3_2(L4_2)
      if L3_2 then
        L3_2 = A0_2._controller
        L4_2 = L3_2
        L3_2 = L3_2.get_demon
        L3_2 = L3_2(L4_2)
        A0_2._demon = L3_2
      end
    end
  end
  L3_2 = A0_2._demon
  L3_2 = L3_2 ~= nil
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "object_scene"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L3_2
  L4_2 = A0_2.root
  L5_2 = L4_2
  L4_2 = L4_2.findWidget
  L6_2 = "demon_panel"
  L4_2 = L4_2(L5_2, L6_2)
  L4_2.visible = L3_2
  L4_2 = A0_2._demon
  if L4_2 then
    L5_2 = A0_2
    L4_2 = A0_2.load_animation
    L6_2 = A0_2._demon
    L6_2 = L6_2.animation_index
    L4_2(L5_2, L6_2)
  end
  L5_2 = A0_2
  L4_2 = A0_2.fill_members
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.get_model
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1.depths_chaos_event_settings
  L5_2 = L5_2.multi_attack_count
  L6_2 = A0_2._multi_attack
  L6_2 = L5_2 or L6_2
  if not L6_2 or not L5_2 then
    L6_2 = 1
  end
  L8_2 = L4_2
  L7_2 = L4_2.get_attack_price
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.souls_label
  L9_2 = L8_2
  L8_2 = L8_2.update_value
  L8_2(L9_2)
  L8_2 = A0_2.root
  L9_2 = L8_2
  L8_2 = L8_2.findWidget
  L10_2 = "multi_attack"
  L8_2 = L8_2(L9_2, L10_2)
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "checkbox"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "selector"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = A0_2._multi_attack
  L9_2.visible = L10_2
  L10_2 = L8_2
  L9_2 = L8_2.findWidget
  L11_2 = "count"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = "x"
  L11_2 = L5_2
  L10_2 = L10_2 .. L11_2
  L9_2.caption = L10_2
  L9_2 = A0_2.root
  L10_2 = L9_2
  L9_2 = L9_2.findWidget
  L11_2 = "attack_power"
  L9_2 = L9_2(L10_2, L11_2)
  L10_2 = L0_1.format
  L11_2 = {}
  L12_2 = TRSTR
  L12_2 = L12_2["depths_chaos_event.attack_power"]
  L13_2 = L6_1.depths_chaos_event_settings
  L13_2 = L13_2.damage_per_attack
  L13_2 = L13_2 * L6_2
  L11_2.count = L13_2
  L11_2[1] = L12_2
  L10_2 = L10_2(L11_2)
  L9_2.caption = L10_2
  L10_2 = A0_2.root
  L11_2 = L10_2
  L10_2 = L10_2.findWidget
  L12_2 = "attack_power_icon"
  L10_2 = L10_2(L11_2, L12_2)
  L11_2 = L9_2.textSize
  L11_2 = L11_2.width
  L12_2 = MyGUI
  L12_2 = L12_2.IntSize
  L13_2 = L11_2
  L14_2 = L9_2.height
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.size = L12_2
  L12_2 = MyGUI
  L12_2 = L12_2.IntPoint
  L13_2 = L10_2.left
  L13_2 = L13_2 - L11_2
  L13_2 = L13_2 - 3
  L14_2 = L9_2.top
  L12_2 = L12_2(L13_2, L14_2)
  L9_2.position = L12_2
  L12_2 = A0_2.root
  L13_2 = L12_2
  L12_2 = L12_2.findWidget
  L14_2 = "attack"
  L12_2 = L12_2(L13_2, L14_2)
  L13_2 = A0_2._controller
  L14_2 = L13_2
  L13_2 = L13_2.can_join
  L13_2, L14_2 = L13_2(L14_2)
  L12_2.visible = true
  L15_2 = A0_2._loading_guild
  L15_2 = A0_2._controller
  L16_2 = L15_2
  L15_2 = L15_2.is_guild_data_ready
  L15_2 = not L15_2 and L15_2
  L16_2 = L15_2 or L16_2
  L16_2 = L13_2 and L15_2 or L14_2 == "no_guild"
  L12_2.enabled = L16_2
  L17_2 = L12_2
  L16_2 = L12_2.changeWidgetSkin
  if L14_2 == "no_guild" then
    L18_2 = "nx_common_gray_button"
    if L18_2 then
      goto lbl_185
    end
  end
  L18_2 = "nx_common_green_button"
  ::lbl_185::
  L16_2(L17_2, L18_2)
  L8_2.visible = true
  L16_2 = L13_2 or L16_2
  if L13_2 then
    L16_2 = L15_2
  end
  L8_2.enabled = L16_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "object_info"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2.visible = L13_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "attack_power"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2.visible = L13_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "attack_power_icon"
  L16_2 = L16_2(L17_2, L18_2)
  L16_2.visible = L13_2
  L16_2 = A0_2.root
  L17_2 = L16_2
  L16_2 = L16_2.findWidget
  L18_2 = "join_guild_label"
  L16_2 = L16_2(L17_2, L18_2)
  L17_2 = not L13_2 and L14_2 ~= "no_guild"
  L16_2.visible = L17_2
  L17_2 = L16_2.visible
  if L17_2 then
    L17_2 = TRSTR
    L18_2 = "festive_event.cant_join."
    L19_2 = L14_2
    L18_2 = L18_2 .. L19_2
    L17_2 = L17_2[L18_2]
    L16_2.caption = L17_2
  end
  L18_2 = L12_2
  L17_2 = L12_2.findWidget
  L19_2 = "price_text"
  L17_2 = L17_2(L18_2, L19_2)
  L18_2 = L7_2 or L18_2
  if not L7_2 then
    L18_2 = "\226\128\148"
  end
  if L7_2 then
    L20_2 = L4_2
    L19_2 = L4_2.get_souls
    L19_2 = L19_2(L20_2)
    if L7_2 > L19_2 then
      L19_2 = L4_1.colors
      L19_2 = L19_2.insufficient
      L20_2 = L18_2
      L21_2 = "#ffffff"
      L18_2 = L19_2 .. L20_2 .. L21_2
    end
  end
  L19_2 = L0_1.format
  L20_2 = {}
  L21_2 = TRSTR
  L21_2 = L21_2["depths_chaos_event.attack"]
  L20_2.count = L18_2
  L20_2[1] = L21_2
  L19_2 = L19_2(L20_2)
  L20_2 = TRSTR
  L20_2 = L20_2.icon_depths_chaos_souls
  L19_2 = L19_2 .. L20_2
  L17_2.caption = L19_2
  L19_2 = A0_2.root
  L20_2 = L19_2
  L19_2 = L19_2.findWidget
  L21_2 = "defeated"
  L19_2 = L19_2(L20_2, L21_2)
  L20_2 = L0_1.format
  L21_2 = {}
  L22_2 = TRSTR
  L22_2 = L22_2["depths_chaos_event.defeated"]
  L23_2 = A0_2._demon
  if L23_2 then
    L23_2 = A0_2._demon
    L23_2 = L23_2.defeated
    if L23_2 then
      goto lbl_270
    end
  end
  L23_2 = "\226\128\148"
  ::lbl_270::
  L21_2.count = L23_2
  L21_2[1] = L22_2
  L20_2 = L20_2(L21_2)
  L19_2.caption = L20_2
  L19_2 = A0_2._demon
  if L19_2 then
    L19_2 = A0_2._demon
    L19_2 = L19_2.name_index
    if L19_2 then
      goto lbl_282
    end
  end
  L19_2 = 1
  ::lbl_282::
  L20_2 = "depths_chaos_event.object_name."
  L21_2 = L19_2
  L20_2 = L20_2 .. L21_2
  L21_2 = A0_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "demon_name"
  L21_2 = L21_2(L22_2, L23_2)
  L22_2 = TRSTR
  L22_2 = L22_2[L20_2]
  L21_2.caption = L22_2
  L21_2 = A0_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "guild_reward_title"
  L21_2 = L21_2(L22_2, L23_2)
  L22_2 = L0_1.format
  L23_2 = {}
  L24_2 = TRSTR
  L24_2 = L24_2["depths_chaos_event.guild_reward"]
  L25_2 = A0_2._demon
  if L25_2 then
    L25_2 = A0_2._demon
    L25_2 = L25_2.level
    if L25_2 then
      goto lbl_308
    end
  end
  L25_2 = "\226\128\148"
  ::lbl_308::
  L23_2.level = L25_2
  L23_2[1] = L24_2
  L22_2 = L22_2(L23_2)
  L21_2.caption = L22_2
  L21_2 = A0_2.root
  L22_2 = L21_2
  L21_2 = L21_2.findWidget
  L23_2 = "health"
  L21_2 = L21_2(L22_2, L23_2)
  L22_2 = A0_2._demon
  if L22_2 then
    L22_2 = math
    L22_2 = L22_2.max
    L23_2 = 1
    L24_2 = A0_2._demon
    L24_2 = L24_2.max_hp
    L22_2 = L22_2(L23_2, L24_2)
    if L22_2 then
      goto lbl_328
    end
  end
  L22_2 = 1
  ::lbl_328::
  L21_2.progressRange = L22_2
  L22_2 = A0_2._demon
  if L22_2 then
    L22_2 = A0_2._demon
    L22_2 = L22_2.hp
    if L22_2 then
      goto lbl_337
    end
  end
  L22_2 = 0
  ::lbl_337::
  L21_2.progressPosition = L22_2
  L22_2 = A0_2.root
  L23_2 = L22_2
  L22_2 = L22_2.findWidget
  L24_2 = "health_text"
  L22_2 = L22_2(L23_2, L24_2)
  L23_2 = A0_2._demon
  if L23_2 then
    L23_2 = A0_2._demon
    L23_2 = L23_2.hp
    L24_2 = "/"
    L25_2 = A0_2._demon
    L25_2 = L25_2.max_hp
    L23_2 = L23_2 .. L24_2 .. L25_2
    if L23_2 then
      goto lbl_354
    end
  end
  L23_2 = "\226\128\148"
  ::lbl_354::
  L22_2.caption = L23_2
  L23_2 = A0_2
  L22_2 = A0_2.update_main_object
  L22_2(L23_2)
  L22_2 = A0_2._road
  L23_2 = L22_2
  L22_2 = L22_2.update
  L22_2(L23_2)
  L23_2 = A0_2
  L22_2 = A0_2.update_quests_panel
  L22_2(L23_2)
  L23_2 = A0_2
  L22_2 = A0_2.update_timer
  L22_2(L23_2)
end

L14_1.update_view = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = A0_2
  L1_2 = A0_2.check_guild
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    return
  end
  L1_2 = L3_1.instance
  L3_2 = A0_2
  L2_2 = A0_2.get_model
  L2_2 = L2_2(L3_2)
  L3_2 = L2_2
  L2_2 = L2_2.get_info
  L5_2 = L1_2
  L4_2 = L1_2.server_time
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L4_2(L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2 = L2_2.active
  if L3_2 then
    L3_2 = L2_2.current_season
    L3_2 = L3_2.id
    L4_2 = A0_2._season_id
    if L3_2 == L4_2 then
      goto lbl_24
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.close
  L3_2(L4_2)
  do return end
  ::lbl_24::
  L3_2 = A0_2.root
  L4_2 = L3_2
  L3_2 = L3_2.findWidget
  L5_2 = "timer"
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L7_1.timediff_tostring
  L5_2 = math
  L5_2 = L5_2.max
  L6_2 = 0
  L7_2 = L2_2.end_at
  L9_2 = L1_2
  L8_2 = L1_2.server_time
  L8_2 = L8_2(L9_2)
  L7_2 = L7_2 - L8_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2)
  L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L3_2.caption = L4_2
end

L14_1.update_timer = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.update
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._time
  L2_2 = L2_2 + A1_2
  A0_2._time = L2_2
  L2_2 = A0_2._road
  if L2_2 then
    L2_2 = A0_2._time
    if 1 <= L2_2 then
      A0_2._time = 0
      L3_2 = A0_2
      L2_2 = A0_2.update_timer
      L2_2(L3_2)
    end
  end
end

L14_1.update = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.process_events
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  if A1_2 then
    L2_2 = A1_2.world_change
    if L2_2 then
      L3_2 = A0_2
      L2_2 = A0_2.update_view
      L2_2(L3_2)
      L3_2 = A0_2
      L2_2 = A0_2.refresh_guild_info
      L2_2(L3_2)
    end
  end
end

L14_1.process_events = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_show_modal
  L2_2 = A0_2
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.update_view
  L1_2(L2_2)
  L2_2 = A0_2
  L1_2 = A0_2.refresh_guild_info
  L1_2(L2_2)
end

L14_1.on_show_modal = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A0_2._locked
  if not L2_2 then
    L2_2 = A0_2._controller
    L3_2 = L2_2
    L2_2 = L2_2.can_join
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_10
    end
  end
  do return end
  ::lbl_10::
  L2_2 = A0_2._multi_attack
  L2_2 = not L2_2
  A0_2._multi_attack = L2_2
  L3_2 = A0_2
  L2_2 = A0_2.update_view
  L2_2(L3_2)
end

L14_1.on_multi_attack_MouseButtonClick = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = A0_2._locked
  if not L2_2 then
    L2_2 = A0_2._loading_guild
    if not L2_2 then
      goto lbl_8
    end
  end
  do return end
  ::lbl_8::
  L2_2 = A0_2._controller
  L3_2 = L2_2
  L2_2 = L2_2.can_join
  L2_2, L3_2 = L2_2(L3_2)
  if not L2_2 then
    if L3_2 == "no_guild" then
      L5_2 = A0_2
      L4_2 = A0_2.show_popup
      L6_2 = A1_2
      L7_2 = TRSTR
      L7_2 = L7_2["festive_event.cant_join.no_guild"]
      L4_2(L5_2, L6_2, L7_2)
    end
    return
  end
  L4_2 = L3_1.instance
  L5_2 = A0_2._controller
  L6_2 = L5_2
  L5_2 = L5_2.is_guild_data_ready
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    L6_2 = A0_2
    L5_2 = A0_2.refresh_guild_info
    L5_2(L6_2)
    return
  end
  L6_2 = A0_2
  L5_2 = A0_2.get_model
  L5_2 = L5_2(L6_2)
  L6_2 = A0_2._multi_attack
  if L6_2 then
    L6_2 = L6_1.depths_chaos_event_settings
    L6_2 = L6_2.multi_attack_count
    if L6_2 then
      goto lbl_40
    end
  end
  L6_2 = 1
  ::lbl_40::
  L8_2 = L5_2
  L7_2 = L5_2.get_attack_price
  L9_2 = L6_2
  L7_2 = L7_2(L8_2, L9_2)
  L9_2 = L5_2
  L8_2 = L5_2.is_active
  L11_2 = L4_2
  L10_2 = L4_2.server_time
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L10_2(L11_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
  if not L8_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["guild_chest.finished"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  if not L7_2 then
    L9_2 = A0_2
    L8_2 = A0_2.show_popup
    L10_2 = A1_2
    L11_2 = TRSTR
    L11_2 = L11_2["depths_chaos_event.attack_unavailable"]
    L8_2(L9_2, L10_2, L11_2)
    return
  end
  L9_2 = L5_2
  L8_2 = L5_2.get_souls
  L8_2 = L8_2(L9_2)
  if L7_2 > L8_2 then
    L10_2 = A0_2
    L9_2 = A0_2.show_popup
    L11_2 = A1_2
    L12_2 = L0_1.format
    L13_2 = {}
    L14_2 = TRSTR
    L15_2 = "depths_chaos_event."
    L16_2 = A0_2._reskin
    L17_2 = ".not_enough_souls"
    L15_2 = L15_2 .. L16_2 .. L17_2
    L14_2 = L14_2[L15_2]
    L15_2 = L7_2 - L8_2
    L13_2.count = L15_2
    L13_2[1] = L14_2
    L12_2, L13_2, L14_2, L15_2, L16_2, L17_2 = L12_2(L13_2)
    L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
    return
  end
  L9_2 = A0_2.popup
  if L9_2 then
    L9_2 = A0_2.popup
    L10_2 = L9_2
    L9_2 = L9_2.close
    L9_2(L10_2)
  end
  L9_2 = A0_2._demon
  L10_2 = L9_2 or L10_2
  if L9_2 then
    L10_2 = L9_2.level
  end
  L11_2 = A0_2._road
  L11_2 = L11_2.root
  L12_2 = L11_2
  L11_2 = L11_2.findWidget
  L13_2 = "progress"
  L11_2 = L11_2(L12_2, L13_2)
  L11_2 = L11_2.progressPosition
  A0_2._locked = true
  A0_2._animating_attack = true
  L13_2 = A0_2
  L12_2 = A0_2.start_thread
  
  function L14_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L4_2.checkers_queue
    L1_3 = L0_3
    L0_3 = L0_3.lock
    L0_3(L1_3)
    L0_3 = L5_1.depths_chaos_event_attack
    L1_3 = {}
    L2_3 = A0_2._multi_attack
    L1_3.multi_attack = L2_3
    L0_3 = L0_3(L1_3)
    L1_3 = L4_2
    L2_3 = L1_3
    L1_3 = L1_3.execute
    L3_3 = L0_3
    L1_3 = L1_3(L2_3, L3_3)
    if L1_3 then
      L2_3 = L4_2.depths_chaos
      L3_3 = L2_3
      L2_3 = L2_3.get_league_info
      L2_3, L3_3 = L2_3(L3_3)
      L4_3 = {}
      L5_3 = "depths_chaos_quest_complete"
      L4_3.k4 = L2_3
      L4_3.k5 = L3_3
      L4_3[1] = L5_3
      L5_3 = application
      L5_3 = L5_3.stat
      L6_3 = L5_3
      L5_3 = L5_3.spent
      L7_3 = {}
      L8_3 = {}
      L9_3 = "depths_chaos_quest_complete"
      L10_3 = A0_2._controller
      L10_3 = L10_3.league
      L8_3.k4 = L10_3
      L10_3 = A0_2._controller
      L10_3 = L10_3.league
      if L10_3 then
        L10_3 = 1
      end
      L8_3.k5 = L10_3
      L8_3[1] = L9_3
      L7_3.mechanics = L8_3
      L7_3.currency = "depths_chaos_souls"
      L8_3 = L0_3.depths_chaos_souls_spent
      L7_3.amount = L8_3
      L8_3 = L5_2
      L9_3 = L8_3
      L8_3 = L8_3.get_souls
      L8_3 = L8_3(L9_3)
      L7_3.value = L8_3
      L5_3(L6_3, L7_3)
      L5_3 = L4_2.guild
      L6_3 = application
      L6_3 = L6_3.stat
      L7_3 = L6_3
      L6_3 = L6_3.send_event
      L8_3 = "depths_chaos_quest"
      L9_3 = L0_1.merge
      L10_3 = L4_3
      L11_3 = {}
      L12_3 = L5_3 or L12_3
      if L5_3 then
        L12_3 = L5_3.id
      end
      L11_3.n1 = L12_3
      L12_3 = L10_2
      L11_3.k1 = L12_3
      L11_3.type = "depths_chaos_souls"
      L12_3 = L0_3.depths_chaos_souls_spent
      L11_3.count = L12_3
      L12_3 = L5_2
      L13_3 = L12_3
      L12_3 = L12_3.get_souls
      L12_3 = L12_3(L13_3)
      L11_3.value = L12_3
      L9_3, L10_3, L11_3, L12_3, L13_3 = L9_3(L10_3, L11_3)
      L6_3(L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3)
      L6_3 = A0_2
      L7_3 = L6_3
      L6_3 = L6_3.animate_attack
      L8_3 = L0_3.depths_chaos_event_damage
      L9_3 = L9_2
      L10_3 = L11_2
      L6_3(L7_3, L8_3, L9_3, L10_3)
    end
    L2_3 = L4_2.checkers_queue
    L3_3 = L2_3
    L2_3 = L2_3.unlock
    L2_3(L3_3)
    A0_2._animating_attack = false
    A0_2._locked = false
    L2_3 = A0_2
    L3_3 = L2_3
    L2_3 = L2_3.update_view
    L2_3(L3_3)
  end
  
  L12_2(L13_2, L14_2)
end

L14_1.on_attack_MouseButtonClick = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = A0_2.root
  L2_2 = L1_2
  L1_2 = L1_2.findWidget
  L3_2 = "object_scene"
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = A0_2._slash_animation
  if not L2_2 then
    L2_2 = L1_1.load_skeleton_animation
    L3_2 = {}
    L3_2.skelet = "/gamedata/art/depths_chaos_event/slash.nxa"
    L4_2 = A0_2.thread
    L3_2.thread = L4_2
    L5_2 = A0_2
    L4_2 = A0_2.get_effects_scene
    L4_2 = L4_2(L5_2)
    L3_2.scene = L4_2
    L3_2.shared = true
    L3_2.scale = 0.1
    L2_2 = L2_2(L3_2)
    A0_2._slash_animation = L2_2
  end
  L2_2 = A0_2._slash_animation
  L2_2 = L2_2.transform
  L3_2 = Sandbox
  L3_2 = L3_2.Vector2f
  L4_2 = L1_2.absoluteLeft
  L5_2 = L1_2.width
  L6_2 = math
  L6_2 = L6_2.random
  L6_2 = L6_2()
  L6_2 = L6_2 - 0.5
  L6_2 = L6_2 * 0.1
  L6_2 = 0.5 + L6_2
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 + L5_2
  L5_2 = L1_2.absoluteTop
  L6_2 = L1_2.height
  L7_2 = math
  L7_2 = L7_2.random
  L7_2 = L7_2()
  L7_2 = L7_2 - 0.5
  L7_2 = L7_2 * 0.08
  L7_2 = 0.8 + L7_2
  L6_2 = L6_2 * L7_2
  L5_2 = L5_2 + L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L2_2.Translate = L3_2
  L2_2 = A0_2._slash_animation
  L2_2 = L2_2.transform
  L3_2 = math
  L3_2 = L3_2.rad
  L4_2 = math
  L4_2 = L4_2.random
  L5_2 = -20
  L6_2 = 20
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  L2_2.Angle = L3_2
  L2_2 = A0_2._slash_animation
  L2_2 = L2_2.transform
  L3_2 = math
  L3_2 = L3_2.random
  L3_2 = L3_2()
  L3_2 = L3_2 * 0.2
  L3_2 = 0.8 + L3_2
  L3_2 = 0.1 * L3_2
  L2_2.Scale = L3_2
  L2_2 = A0_2._slash_animation
  L4_2 = L2_2
  L3_2 = L2_2.play
  L5_2 = "Start"
  
  function L6_2()
    local L0_3, L1_3
    L0_3 = L2_2
    L1_3 = L0_3
    L0_3 = L0_3.stop
    L0_3(L1_3)
  end
  
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_attack_slash = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2
  L2_2 = A0_2.root
  L3_2 = L2_2
  L2_2 = L2_2.findWidget
  L4_2 = "object_scene"
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2.absoluteLeft
  L4_2 = L2_2.width
  L5_2 = math
  L5_2 = L5_2.random
  L5_2 = L5_2()
  L5_2 = L5_2 * 0.5
  L5_2 = 0.25 + L5_2
  L4_2 = L4_2 * L5_2
  L3_2 = L3_2 + L4_2
  L4_2 = L2_2.absoluteTop
  L5_2 = L2_2.height
  L6_2 = math
  L6_2 = L6_2.random
  L6_2 = L6_2()
  L6_2 = L6_2 * 0.5
  L6_2 = 0.25 + L6_2
  L5_2 = L5_2 * L6_2
  L4_2 = L4_2 + L5_2
  L5_2 = math
  L5_2 = L5_2.random
  L6_2 = 0
  L7_2 = 1
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 == 0 then
    L5_2 = -1
    if L5_2 then
      goto lbl_34
    end
  end
  L5_2 = 1
  ::lbl_34::
  L6_2 = Sandbox
  L6_2 = L6_2.Vector2f
  L7_2 = L3_2
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = Sandbox
  L7_2 = L7_2.Vector2f
  L8_2 = L5_2 * 5
  L8_2 = L3_2 + L8_2
  L9_2 = L4_2 - 8
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = Sandbox
  L8_2 = L8_2.Vector2f
  L9_2 = L5_2 * 18
  L9_2 = L3_2 + L9_2
  L10_2 = math
  L10_2 = L10_2.max
  L11_2 = L4_2 - 45
  L12_2 = L2_2.absoluteTop
  L12_2 = L12_2 + 5
  L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L10_2(L11_2, L12_2)
  L8_2 = L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L9_2 = Sandbox
  L9_2 = L9_2.TextDrawAttributes
  L9_2 = L9_2()
  L11_2 = L9_2
  L10_2 = L9_2.SetPassColor
  L12_2 = "Outline"
  L13_2 = Sandbox
  L13_2 = L13_2.Color
  L14_2 = 0
  L15_2 = 0
  L16_2 = 0
  L17_2 = 0.8
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L11_2 = L9_2
  L10_2 = L9_2.SetPassColor
  L12_2 = "Main"
  L13_2 = Sandbox
  L13_2 = L13_2.Color
  L14_2 = 1
  L15_2 = 0.55
  L16_2 = 0.25
  L17_2 = 1
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L11_2 = L9_2
  L10_2 = L9_2.SetPassColor
  L12_2 = "Shadow"
  L13_2 = Sandbox
  L13_2 = L13_2.Color
  L14_2 = 0
  L15_2 = 0
  L16_2 = 0
  L17_2 = 0.85
  L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2 = L13_2(L14_2, L15_2, L16_2, L17_2)
  L10_2(L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2)
  L10_2 = fonts
  L10_2 = L10_2.ng_main_20_ol_sh
  L11_2 = L0_1.new
  L12_2 = {}
  L13_2 = Sandbox
  L13_2 = L13_2.TextBox
  L13_2 = L13_2()
  L12_2.Font = L10_2
  L14_2 = "-"
  L15_2 = L8_1.int_to_string
  L16_2 = A1_2
  L15_2 = L15_2(L16_2)
  L14_2 = L14_2 .. L15_2
  L12_2.Text = L14_2
  L12_2.DrawAttributes = L9_2
  L14_2 = Sandbox
  L14_2 = L14_2.FontAlign
  L14_2 = L14_2.ALIGN_CENTER
  L12_2.Align = L14_2
  L14_2 = {}
  L15_2 = 0
  L16_2 = L10_2.Height
  L16_2 = L16_2 / 2
  L17_2 = L10_2.Baseline
  L16_2 = L16_2 - L17_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L12_2.Pos = L14_2
  L12_2[1] = L13_2
  L11_2 = L11_2(L12_2)
  L12_2 = Sandbox
  L12_2 = L12_2.Container
  L12_2 = L12_2()
  L14_2 = L12_2
  L13_2 = L12_2.AddObject
  L15_2 = L11_2
  L13_2(L14_2, L15_2)
  L12_2.Translate = L6_2
  L14_2 = A0_2
  L13_2 = A0_2.get_effects_scene
  L13_2 = L13_2(L14_2)
  L14_2 = L13_2
  L13_2 = L13_2.AddObject
  L15_2 = L12_2
  L13_2(L14_2, L15_2)
  L14_2 = L12_2
  L13_2 = L12_2.GetTransformModificator
  L13_2 = L13_2(L14_2)
  L15_2 = L12_2
  L14_2 = L12_2.GetColorModificator
  L14_2 = L14_2(L15_2)
  L15_2 = L1_1.build_sequency
  L16_2 = {}
  L17_2 = {}
  L18_2 = {}
  L19_2 = {}
  L20_2 = Sandbox
  L20_2 = L20_2.ControllerTranslate
  L21_2 = L13_2
  L20_2 = L20_2(L21_2)
  L19_2.Begin = L6_2
  L19_2.End = L7_2
  L19_2[1] = L20_2
  L20_2 = {}
  L21_2 = Sandbox
  L21_2 = L21_2.ControllerScale
  L22_2 = L13_2
  L21_2 = L21_2(L22_2)
  L20_2.Begin = 0.7
  L20_2.End = 1.15
  L20_2[1] = L21_2
  L21_2 = {}
  L22_2 = Sandbox
  L22_2 = L22_2.ControllerAlpha
  L23_2 = L14_2
  L22_2 = L22_2(L23_2)
  L21_2.Begin = 0.4
  L21_2.End = 1
  L21_2[1] = L22_2
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L18_2[3] = L21_2
  L17_2.time = 0.2
  L17_2[1] = L18_2
  L18_2 = {}
  L19_2 = {}
  L20_2 = {}
  L21_2 = Sandbox
  L21_2 = L21_2.ControllerElastic
  L22_2 = L0_1.new
  L23_2 = {}
  L24_2 = Sandbox
  L24_2 = L24_2.ControllerTranslate
  L25_2 = L13_2
  L24_2 = L24_2(L25_2)
  L23_2.Begin = L7_2
  L23_2.End = L8_2
  L23_2[1] = L24_2
  L22_2, L23_2, L24_2, L25_2 = L22_2(L23_2)
  L21_2 = L21_2(L22_2, L23_2, L24_2, L25_2)
  L20_2.Phases = 0
  L20_2.Hard = 5
  L20_2[1] = L21_2
  L21_2 = {}
  L22_2 = Sandbox
  L22_2 = L22_2.ControllerScale
  L23_2 = L13_2
  L22_2 = L22_2(L23_2)
  L21_2.Begin = 1.15
  L21_2.End = 1
  L21_2[1] = L22_2
  L22_2 = {}
  L23_2 = Sandbox
  L23_2 = L23_2.ControllerAlpha
  L24_2 = L14_2
  L23_2 = L23_2(L24_2)
  L22_2.Begin = 1
  L22_2.End = 0
  L22_2[1] = L23_2
  L19_2[1] = L20_2
  L19_2[2] = L21_2
  L19_2[3] = L22_2
  L18_2.time = 0.8
  
  function L20_2()
    local L0_3, L1_3
    L0_3 = L12_2
    L1_3 = L0_3
    L0_3 = L0_3.RemoveFromScene
    L0_3(L1_3)
  end
  
  L18_2.on_end = L20_2
  L18_2[1] = L19_2
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L15_2 = L15_2(L16_2)
  L17_2 = L15_2
  L16_2 = L15_2.Start
  L16_2(L17_2)
  L16_2 = A0_2.thread
  L17_2 = L16_2
  L16_2 = L16_2.AddThread
  L18_2 = L15_2
  L16_2(L17_2, L18_2)
end

L14_1.show_damage_number = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2._main_object
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.StartAnimation
  L3_2 = "Hit"
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2._main_object
  L1_2 = L1_2.controller
  L2_2 = L1_2
  L1_2 = L1_2.AddAnimation
  L3_2 = "Idle"
  L4_2 = 0
  L1_2(L2_2, L3_2, L4_2)
end

L14_1.play_demon_hit = L24_1

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L4_2 = ui_event_sound
  L5_2 = L23_1[A3_2]
  if not L5_2 then
    L5_2 = L23_1[1]
  end
  L4_2(L5_2)
  L4_2 = A0_2._main_object
  L4_2 = L4_2.controller
  L5_2 = L4_2
  L4_2 = L4_2.StartAnimation
  L6_2 = "Death"
  L7_2 = 1
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = L0_1.pause
  L5_2 = L21_1[A3_2]
  if not L5_2 then
    L5_2 = L20_1
  end
  L4_2(L5_2)
  if A1_2 then
    L5_2 = A0_2
    L4_2 = A0_2.load_animation
    L6_2 = A2_2
    L4_2(L5_2, L6_2)
    L4_2 = A0_2._main_object
    L4_2 = L4_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.StartAnimation
    L6_2 = "Appear"
    L7_2 = 1
    L4_2(L5_2, L6_2, L7_2)
    L4_2 = A0_2._main_object
    L4_2 = L4_2.controller
    L5_2 = L4_2
    L4_2 = L4_2.AddAnimation
    L6_2 = "Idle"
    L7_2 = 0
    L4_2(L5_2, L6_2, L7_2)
    A0_2._main_object_started = true
    L4_2 = L0_1.pause
    L5_2 = L19_1
    L4_2(L5_2)
  end
end

L14_1.play_demon_death = L24_1

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L3_2 = A0_2._controller
  L4_2 = L3_2
  L3_2 = L3_2.get_demon
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2._road
  L5_2 = L4_2
  L4_2 = L4_2.get_progress_position
  L7_2 = A0_2
  L6_2 = A0_2.get_model
  L6_2 = L6_2(L7_2)
  L6_2 = L6_2.state
  L6_2 = L6_2.damage
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A0_2.root
  L6_2 = L5_2
  L5_2 = L5_2.findWidget
  L7_2 = "health"
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = A0_2.root
  L7_2 = L6_2
  L6_2 = L6_2.findWidget
  L8_2 = "health_text"
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = A1_2 or L7_2
  L7_2 = L3_2 or L7_2
  if A1_2 and L3_2 then
    L7_2 = A1_2.level
    L8_2 = L3_2.level
    L7_2 = L7_2 ~= L8_2
  end
  L8_2 = 0
  L9_2 = 0.8
  while L8_2 < L9_2 do
    L10_2 = coroutine
    L10_2 = L10_2.yield
    L10_2 = L10_2()
    L11_2 = math
    L11_2 = L11_2.min
    L12_2 = L9_2
    L13_2 = L8_2 + L10_2
    L11_2 = L11_2(L12_2, L13_2)
    L8_2 = L11_2
    L11_2 = L8_2 / L9_2
    L12_2 = 1 - L11_2
    L13_2 = 1 - L11_2
    L12_2 = L12_2 * L13_2
    L12_2 = 1 - L12_2
    L13_2 = A0_2._road
    L14_2 = L13_2
    L13_2 = L13_2.set_progress_position
    L15_2 = math
    L15_2 = L15_2.floor
    L16_2 = L4_2 - A2_2
    L16_2 = L16_2 * L12_2
    L16_2 = A2_2 + L16_2
    L16_2 = L16_2 + 0.5
    L15_2, L16_2, L17_2 = L15_2(L16_2)
    L13_2(L14_2, L15_2, L16_2, L17_2)
    if A1_2 and L3_2 then
      if L7_2 then
        L13_2 = 0
        if L13_2 then
          goto lbl_67
        end
      end
      L13_2 = L3_2.hp
      ::lbl_67::
      L14_2 = math
      L14_2 = L14_2.floor
      L15_2 = A1_2.hp
      L16_2 = A1_2.hp
      L16_2 = L13_2 - L16_2
      L16_2 = L16_2 * L12_2
      L15_2 = L15_2 + L16_2
      L15_2 = L15_2 + 0.5
      L14_2 = L14_2(L15_2)
      L15_2 = math
      L15_2 = L15_2.max
      L16_2 = 1
      L17_2 = A1_2.max_hp
      L15_2 = L15_2(L16_2, L17_2)
      L5_2.progressRange = L15_2
      L5_2.progressPosition = L14_2
      L15_2 = L14_2
      L16_2 = "/"
      L17_2 = A1_2.max_hp
      L15_2 = L15_2 .. L16_2 .. L17_2
      L6_2.caption = L15_2
    end
  end
  if L7_2 then
    L11_2 = A0_2
    L10_2 = A0_2.play_demon_death
    L12_2 = L3_2.max_hp
    L12_2 = 0 < L12_2
    L13_2 = L3_2.animation_index
    L14_2 = A1_2.animation_index
    L10_2(L11_2, L12_2, L13_2, L14_2)
    L10_2 = math
    L10_2 = L10_2.max
    L11_2 = 1
    L12_2 = L3_2.max_hp
    L10_2 = L10_2(L11_2, L12_2)
    L5_2.progressRange = L10_2
    L10_2 = L3_2.hp
    L5_2.progressPosition = L10_2
    L10_2 = L3_2.hp
    L11_2 = "/"
    L12_2 = L3_2.max_hp
    L10_2 = L10_2 .. L11_2 .. L12_2
    L6_2.caption = L10_2
  end
end

L14_1.animate_attack_progress = L24_1

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2
  L5_2 = A0_2
  L4_2 = A0_2.show_attack_slash
  L4_2(L5_2)
  L4_2 = ui_event_sound
  L5_2 = math
  L5_2 = L5_2.random
  L6_2 = 1
  L7_2 = L22_1
  L7_2 = #L7_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = L22_1[L5_2]
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.show_damage_number
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.play_demon_hit
  L4_2(L5_2)
  L5_2 = A0_2
  L4_2 = A0_2.animate_attack_progress
  L6_2 = A2_2
  L7_2 = A3_2
  L4_2(L5_2, L6_2, L7_2)
end

L14_1.animate_attack = L24_1

function L24_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = A0_2._demon
  if not L1_2 then
    return
  end
  L1_2 = require
  L2_2 = "window.actions.depths_chaos.event_progress_info_modal"
  L1_2 = L1_2(L2_2)
  L2_2 = A0_2._demon
  L2_2 = L2_2.level
  L3_2 = A0_2._reskin
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L14_1.on_object_info_MouseButtonClick = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L3_1.instance
  L2_2 = L2_2.guild
  if L2_2 then
    L4_2 = L2_2
    L3_2 = L2_2.is_joined
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_15
    end
  end
  L4_2 = A0_2
  L3_2 = A0_2.show_popup
  L5_2 = A1_2
  L6_2 = TRSTR
  L6_2 = L6_2["festive_event.cant_join.no_guild"]
  L3_2(L4_2, L5_2, L6_2)
  do return end
  ::lbl_15::
  L3_2 = require
  L4_2 = "window.actions.depths_chaos.event_top_modal"
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2()
  L4_2 = L3_2
  L3_2 = L3_2.show
  L3_2(L4_2)
end

L14_1.on_rating_MouseButtonClick = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.actions.depths_chaos.quests_modal"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L14_1.on_quests_MouseButtonClick = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.show_popup
  L4_2 = A1_2
  L5_2 = TRSTR
  L5_2 = L5_2["depths_chaos_quests.souls_descr"]
  L2_2(L3_2, L4_2, L5_2)
end

L14_1.on_souls_MouseButtonClick = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = require
  L2_2 = "window.actions.depths_chaos.event_rules"
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2()
  L2_2 = L1_2
  L1_2 = L1_2.show
  L1_2(L2_2)
end

L14_1.on_rules_MouseButtonClick = L24_1

function L24_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = A0_2.popup
  if not L3_2 then
    L3_2 = L10_1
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
    A0_2.popup = L3_2
  end
  L3_2 = A0_2.popup
  L4_2 = L3_2
  L3_2 = L3_2.show_on_widget
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L14_1.show_popup = L24_1

function L24_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L4_2 = {}
  L5_2 = {}
  L6_2 = ipairs
  L7_2 = A3_2.chests
  L6_2, L7_2, L8_2 = L6_2(L7_2)
  for L9_2, L10_2 in L6_2, L7_2, L8_2 do
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L4_2
    L13_2 = {}
    L13_2.scale = 0.18
    L14_2 = {}
    L15_2 = A1_2.absolutePosition
    L15_2 = L15_2.left
    L16_2 = A1_2.absolutePosition
    L16_2 = L16_2.top
    L14_2[1] = L15_2
    L14_2[2] = L16_2
    L13_2.chest_pos = L14_2
    L14_2 = L10_2.type
    L13_2.type = L14_2
    L14_2 = L10_2.level
    L13_2.league = L14_2
    L11_2(L12_2, L13_2)
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L5_2
    L13_2 = L10_2.rewards
    L11_2(L12_2, L13_2)
  end
  L6_2 = require
  L7_2 = "window.offers_shop.multy_chest_opening_modal"
  L6_2 = L6_2(L7_2)
  L7_2 = L4_2
  L8_2 = L5_2
  L9_2 = A2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_2
  L6_2 = L6_2.show
  L6_2(L7_2)
end

L14_1.show_chest_open = L24_1

function L24_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._locked
  if L2_2 then
    return
  end
  L2_2 = L14_1.baseclass
  L2_2 = L2_2.close
  L3_2 = A0_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end

L14_1.close = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2._locked
  if L1_2 then
    L1_2 = true
    return L1_2
  end
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_back_pressed
  L2_2 = A0_2
  return L1_2(L2_2)
end

L14_1.on_back_pressed = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  L2_2 = A0_2
  L1_2 = A0_2.close
  L1_2(L2_2)
end

L14_1.on_close_MouseButtonClick = L24_1

function L24_1(A0_2)
  local L1_2, L2_2
  A0_2._closed = true
  L1_2 = A0_2._slash_animation
  if L1_2 then
    L1_2 = A0_2._slash_animation
    L2_2 = L1_2
    L1_2 = L1_2.release
    L1_2(L2_2)
    A0_2._slash_animation = nil
  end
  L1_2 = A0_2.popup
  if L1_2 then
    L1_2 = A0_2.popup
    L2_2 = L1_2
    L1_2 = L1_2.close
    L1_2(L2_2)
  end
  L1_2 = A0_2.souls_label
  if L1_2 then
    L1_2 = A0_2.souls_label
    L2_2 = L1_2
    L1_2 = L1_2.discard
    L1_2(L2_2)
    A0_2.souls_label = nil
  end
  L1_2 = A0_2._guild_info_controller
  if L1_2 then
    L1_2 = A0_2._guild_info_controller
    L2_2 = L1_2
    L1_2 = L1_2.on_close
    L1_2(L2_2)
  end
  A0_2._loading_guild = false
  L1_2 = L14_1.baseclass
  L1_2 = L1_2.on_close
  L2_2 = A0_2
  L1_2(L2_2)
end

L14_1.on_close = L24_1
return L14_1
