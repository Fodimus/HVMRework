local L0_186927 = require, "utils.common"
local L0_186927, L1_186928 = L0_186927("utils.common"), "utils.common"
L1_186928 = require
local L1_186928, L2_186929 = L1_186928("ui.scene_manager"), "ui.scene_manager"
L2_186929 = require
local L2_186929, L3_186930 = L2_186929("ui.tutorial_fader"), "ui.tutorial_fader"
L3_186930 = require
local L3_186930, L4_186931 = L3_186930("tutorial.base_stage"), "tutorial.base_stage"
L4_186931 = require
local L4_186931, L5_186932 = L4_186931("client.context"), "client.context"
L5_186932 = require
L5_186932 = L5_186932("model.defs")
local L6_186933 = L0_186927.class, L3_186930
local L6_186933, L7_186934 = L6_186933(L3_186930), L3_186930

function L7_186934(A0_186935, A1_186936)
  L6_186933.baseclass._init(A0_186935)
  local L3_186937 = L6_186933.baseclass._init
  A0_186935._params = A1_186936
  A0_186935._scene = "MinigameTowerScene"
end

L6_186933._init = L7_186934

function L7_186934(A0_186938, A1_186939)
  local L4_186942 = L6_186933.baseclass.check_start(A0_186938, A1_186939)
  if L4_186942 then
    L4_186942 = L1_186928.current_scene
    L4_186942 = L4_186942.get_tower_data
    local L4_186942, L3_186941 = L4_186942(L4_186942)
    return A0_186938._params.tower_id == L4_186942 and A0_186938._params.stage == L3_186941
  end
  L4_186942 = false
  return L4_186942
end

L6_186933.check_start = L7_186934

function L7_186934(A0_186943)
  local L5_186948 = L6_186933.baseclass.start
  L5_186948(A0_186943)
  L5_186948 = L1_186928.current_scene
  local L2_186945 = L5_186948:tutorial_room()
  if not L2_186945 then
    A0_186943:complete()
    return
  end
  local L3_186946, L4_186947 = A0_186943.thread.AddThread, A0_186943.thread, function()
    local L0_186949 = L1_186944.lock, L1_186944, true
    L0_186949(L1_186944, true)
    L0_186949 = A0_186943._params
    L0_186949 = L0_186949.tower_id
    L0_186949 = L0_186949 == 1
    local L1_186950 = L1_186944.start_animation_view, L1_186944, L0_186949
    L1_186950 = L1_186950(L1_186944, L0_186949)
    while not L1_186950.Completed do
      coroutine.yield()
    end
    if L0_186949 then
      local L10_186959 = L2_186929({
        thread = A0_186943.thread
      }), L1_186944:get_room_rect(L2_186945), L1_186944:get_room_btn_rect(L2_186945), L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math
      local L11_186960 = L1_186944:get_room_rect(L2_186945), L1_186944:get_room_btn_rect(L2_186945), L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max, L1_186944:get_room_rect(L2_186945).top
      local L12_186961 = L1_186944:get_room_btn_rect(L2_186945), L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max, L1_186944:get_room_rect(L2_186945).top + L11_186960.height, L1_186944:get_room_btn_rect(L2_186945).top
      local L14_186963 = L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max, L1_186944:get_room_rect(L2_186945).top + L11_186960.height, L1_186944:get_room_btn_rect(L2_186945).top + L12_186961.height
      L14_186963(L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect(math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max(L1_186944:get_room_rect(L2_186945).top + L11_186960.height, L1_186944:get_room_btn_rect(L2_186945).top + L12_186961.height)), nil, L12_186961)
      L14_186963 = A0_186943
      L14_186963 = L14_186963.show_battle_dialog
      L14_186963(L14_186963, {
        text = TRSTR["minigame_tower.tutorial.start_hint"]
      })
      L14_186963 = A0_186943.npc_battle_dialog
      L14_186963 = L14_186963.widget
      L14_186963.inheritsPick = true
      L14_186963 = A0_186943.npc_battle_dialog
      L14_186963 = L14_186963.widget
      L14_186963.needMouse = false
      while true do
        L14_186963 = L1_186944
        L14_186963 = L14_186963.attack_started
        L14_186963 = L14_186963(L14_186963)
        if L14_186963 then
          break
        end
        L14_186963 = coroutine
        L14_186963 = L14_186963.yield
        L14_186963()
      end
      L14_186963 = A0_186943.npc_battle_dialog
      L14_186963 = L14_186963.hide
      L14_186963(L14_186963)
      A0_186943.npc_battle_dialog = nil
      L14_186963 = L10_186959.close
      L14_186963(L10_186959)
      L14_186963 = L1_186944
      L14_186963 = L14_186963.reset_allowed_room
      L14_186963(L14_186963)
      L14_186963 = L1_186944
      L14_186963 = L14_186963.show_hint
      L14_186963(L14_186963)
      L14_186963 = L0_186927.pause
      L14_186963(1)
      repeat
        do break end -- pseudo-goto
        L10_186959 = L1_186944
        L11_186960 = L10_186959
        L10_186959 = L10_186959.show_hint
        L10_186959(L11_186960)
      until true
    end
    L10_186959 = L1_186944
    L11_186960 = L10_186959
    L10_186959 = L10_186959.lock
    L12_186961 = false
    L10_186959(L11_186960, L12_186961)
    L10_186959 = A0_186943
    L11_186960 = L10_186959
    L10_186959 = L10_186959.complete
    L10_186959(L11_186960)
  end
  L3_186946(L4_186947, function()
    local L0_186949 = L1_186944.lock, L1_186944, true
    L0_186949(L1_186944, true)
    L0_186949 = A0_186943._params
    L0_186949 = L0_186949.tower_id
    L0_186949 = L0_186949 == 1
    local L1_186950 = L1_186944.start_animation_view, L1_186944, L0_186949
    L1_186950 = L1_186950(L1_186944, L0_186949)
    while not L1_186950.Completed do
      coroutine.yield()
    end
    if L0_186949 then
      local L10_186959 = L2_186929({
        thread = A0_186943.thread
      }), L1_186944:get_room_rect(L2_186945), L1_186944:get_room_btn_rect(L2_186945), L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math
      local L11_186960 = L1_186944:get_room_rect(L2_186945), L1_186944:get_room_btn_rect(L2_186945), L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max, L1_186944:get_room_rect(L2_186945).top
      local L12_186961 = L1_186944:get_room_btn_rect(L2_186945), L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max, L1_186944:get_room_rect(L2_186945).top + L11_186960.height, L1_186944:get_room_btn_rect(L2_186945).top
      local L14_186963 = L2_186929({
        thread = A0_186943.thread
      }).align_hole, L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect, math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max, L1_186944:get_room_rect(L2_186945).top + L11_186960.height, L1_186944:get_room_btn_rect(L2_186945).top + L12_186961.height
      L14_186963(L2_186929({
        thread = A0_186943.thread
      }), MyGUI.IntRect(math.min(L1_186944:get_room_rect(L2_186945).left, L1_186944:get_room_btn_rect(L2_186945).left), math.min(L1_186944:get_room_rect(L2_186945).top, L1_186944:get_room_btn_rect(L2_186945).top), math.max(L1_186944:get_room_rect(L2_186945).left + L1_186944:get_room_rect(L2_186945).width, L1_186944:get_room_btn_rect(L2_186945).left + L1_186944:get_room_btn_rect(L2_186945).width), math.max(L1_186944:get_room_rect(L2_186945).top + L11_186960.height, L1_186944:get_room_btn_rect(L2_186945).top + L12_186961.height)), nil, L12_186961)
      L14_186963 = A0_186943
      L14_186963 = L14_186963.show_battle_dialog
      L14_186963(L14_186963, {
        text = TRSTR["minigame_tower.tutorial.start_hint"]
      })
      L14_186963 = A0_186943.npc_battle_dialog
      L14_186963 = L14_186963.widget
      L14_186963.inheritsPick = true
      L14_186963 = A0_186943.npc_battle_dialog
      L14_186963 = L14_186963.widget
      L14_186963.needMouse = false
      while true do
        L14_186963 = L1_186944
        L14_186963 = L14_186963.attack_started
        L14_186963 = L14_186963(L14_186963)
        if L14_186963 then
          break
        end
        L14_186963 = coroutine
        L14_186963 = L14_186963.yield
        L14_186963()
      end
      L14_186963 = A0_186943.npc_battle_dialog
      L14_186963 = L14_186963.hide
      L14_186963(L14_186963)
      A0_186943.npc_battle_dialog = nil
      L14_186963 = L10_186959.close
      L14_186963(L10_186959)
      L14_186963 = L1_186944
      L14_186963 = L14_186963.reset_allowed_room
      L14_186963(L14_186963)
      L14_186963 = L1_186944
      L14_186963 = L14_186963.show_hint
      L14_186963(L14_186963)
      L14_186963 = L0_186927.pause
      L14_186963(1)
      repeat
        do break end -- pseudo-goto
        L10_186959 = L1_186944
        L11_186960 = L10_186959
        L10_186959 = L10_186959.show_hint
        L10_186959(L11_186960)
      until true
    end
    L10_186959 = L1_186944
    L11_186960 = L10_186959
    L10_186959 = L10_186959.lock
    L12_186961 = false
    L10_186959(L11_186960, L12_186961)
    L10_186959 = A0_186943
    L11_186960 = L10_186959
    L10_186959 = L10_186959.complete
    L10_186959(L11_186960)
  end)
end

L6_186933.start = L7_186934

function L7_186934(A0_186964, A1_186965)
  local L2_186966, L3_186967
  L2_186966 = {}
  local L3_186967, L6_186970 = {}, nil
  L6_186970 = L4_186931.instance
  L6_186970 = L6_186970.model
  L6_186970 = L6_186970.heroes
  L6_186970 = L6_186970[1]
  L6_186970 = L6_186970.dump
  local L6_186970, L5_186969 = L6_186970(L6_186970), L6_186970
  L5_186969 = L6_186970.active_skin
  if L5_186969 then
    L5_186969 = L5_186932.skins
    L5_186969 = L5_186969.by_id
    L5_186969 = L5_186969[L6_186970.active_skin]
    if L5_186969 then
      goto lbl_19
    end
  end
  L5_186969 = nil
  ::lbl_19::
  L3_186967.hero_unit_name = L5_186969 and L5_186969.icon or "HeroThunder"
  L3_186967.text = A1_186965.text
  L3_186967.name = TRSTR["hero.1.name"]
  L3_186967.is_hero = true
  L2_186966[1] = L3_186967
  return L2_186966
end

L6_186933.parse_dialog_data = L7_186934

function L7_186934(A0_186971, A1_186972)
  if not A0_186971.npc_battle_dialog then
    local L6_186977 = require("battle.battle_dialog"), MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], require("battle.battle_dialog"), MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], A0_186971.scene, nil
    local L7_186978 = MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], require("battle.battle_dialog")(MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], A0_186971.scene, nil)
    A0_186971.npc_battle_dialog = require("battle.battle_dialog")(MyGUI.LayoutManager.getInstancePtr():loadLayout("ui/battle/dialog_battle_popup.layout", "", nil)[1], A0_186971.scene, nil)
  end
  L7_186978 = A0_186971
  L6_186977 = A0_186971.parse_dialog_data
  L6_186977 = L6_186977(L7_186978, A1_186972)
  L7_186978 = A0_186971.npc_battle_dialog
  L7_186978 = L7_186978.show
  local L4_186975 = L7_186978, L6_186977
  L7_186978(L4_186975, L6_186977)
  local L5_186976 = L6_186977
end

L6_186933.show_battle_dialog = L7_186934
return L6_186933
