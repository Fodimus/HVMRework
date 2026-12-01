local L0_102664 = require, "utils.common"
local L0_102664, L1_102665 = L0_102664("utils.common"), "utils.common"
L1_102665 = require
local L1_102665, L2_102666 = L1_102665("model.constants"), "model.constants"
L2_102666 = require
local L2_102666, L3_102667 = L2_102666("map.game_building"), "map.game_building"
L3_102667 = require
local L3_102667, L4_102668 = L3_102667("client.context"), "client.context"
L4_102668 = require
L4_102668 = L4_102668("utils.animation")
local L5_102669 = L0_102664.class, L2_102666
local L5_102669, L6_102670 = L5_102669(L2_102666), L2_102666

function L6_102670(A0_102671, ...)
  local L4_102675 = L5_102669.baseclass._init
  L4_102675(A0_102671, ...)
  A0_102671._timer = 0
  L4_102675 = Sandbox
  L4_102675 = L4_102675.ContainerBlend
  L4_102675 = L4_102675()
  A0_102671.object_ctr = L4_102675
  L4_102675 = A0_102671._container
  L4_102675 = L4_102675.AddObject
  local L2_102673 = L4_102675, A0_102671.object_ctr
  L4_102675(L2_102673, A0_102671.object_ctr)
  local L3_102674 = A0_102671.object_ctr
  L4_102675 = A0_102671.object_ctr
  L2_102673 = {
    L3_102674,
    A0_102671._def.battle_bage_y or 0
  }
  L3_102674 = A0_102671._def
  L3_102674 = L3_102674.battle_bage_x
  L3_102674 = L3_102674 or 0
  L4_102675.Translate = L2_102673
  L4_102675 = A0_102671.object_ctr
  L4_102675.Order = 5000
end

L5_102669._init = L6_102670

function L6_102670(A0_102676)
  local L1_102677 = L5_102669.baseclass.load_visual, A0_102676
  L1_102677(A0_102676)
  L1_102677 = A0_102676._skeleton
  if L1_102677 then
    L1_102677 = A0_102676._def
    L1_102677 = L1_102677.start_time
    L1_102677 = L1_102677 or 0
    local L2_102678, L3_102679 = A0_102676._skeleton.controller.SetTime, A0_102676._skeleton.controller, L1_102677
    L2_102678(L3_102679, L1_102677)
    local L4_102680 = L1_102677
  end
end

L5_102669.load_visual = L6_102670

function L6_102670(A0_102681)
  local L1_102682, L2_102683 = A0_102681:get_model(), A0_102681
  L2_102683 = A0_102681.state
  A0_102681.state = L1_102682 and L1_102682:get_state() or L1_102665.clanwar_zone_state.defended
  A0_102681.need_change_anim = L2_102683 and L2_102683 ~= A0_102681.state
  L5_102669.baseclass.update_visual(A0_102681)
  A0_102681:check_locked_animstion()
  local L3_102684, L4_102685 = A0_102681.check_locked_animstion, A0_102681
end

L5_102669.update_visual = L6_102670

function L6_102670(A0_102686, A1_102687)
  local L3_102688 = L5_102669.baseclass.update, A0_102686, A1_102687
  L3_102688(A0_102686, A1_102687)
  local L4_102689 = A0_102686
  L3_102688 = A0_102686._timer
  L3_102688 = L3_102688 - A1_102687
  A0_102686._timer = L3_102688
  L3_102688 = A0_102686._timer
  if L3_102688 < 0 then
    L3_102688 = A0_102686._timer
    L3_102688 = L3_102688 + 1
    A0_102686._timer = L3_102688
  end
end

L5_102669.update = L6_102670

function L6_102670(A0_102690, A1_102691)
  local L2_102692
  L2_102692 = TRSTR
  L2_102692 = L2_102692["building.clanwar_point_" .. A0_102690._def.id .. ".name"]
  if A0_102690.state ~= L1_102665.clanwar_zone_state.looted then
    if A0_102690._lbl_color then
      A0_102690._lbl_color.Alpha = 1
    end
    local L3_102693 = A0_102690.map.delegate.get_zone_info_text, A0_102690.map.delegate, A0_102690._def
    L3_102693 = L3_102693(A0_102690.map.delegate, A0_102690._def.id)
    if not L3_102693 then
      goto lbl_37
    end
    local L4_102694 = L2_102692, "\n"
    local L5_102695 = "\n", "#F2DB22"
    local L6_102696 = "#F2DB22", L3_102693
    local L2_102692, L7_102697 = L4_102694 .. L5_102695 .. L6_102696 .. L3_102693, L3_102693
    repeat
      do break end -- pseudo-goto
      L3_102693 = A0_102690._lbl_color
      if L3_102693 then
        L3_102693 = A0_102690._lbl_color
        L3_102693.Alpha = 0.7
      end
    until true
  end
  ::lbl_37::
  return L2_102692
end

L5_102669.get_name = L6_102670

function L6_102670(A0_102698)
  local L2_102699 = A0_102698.map.delegate.on_building_clicked, A0_102698.map.delegate, A0_102698
  L2_102699(A0_102698.map.delegate, A0_102698)
  local L3_102700 = A0_102698.map.delegate
end

L5_102669.on_click = L6_102670

function L6_102670(A0_102701, A1_102702)
  local L2_102703, L3_102704
  L2_102703 = A0_102701._skeleton
  if L2_102703 then
    L2_102703 = A0_102701.need_change_anim
    if L2_102703 then
      A0_102701.need_change_anim = nil
      L2_102703 = "Idle"
      L3_102704 = A0_102701.state
      if L3_102704 == L1_102665.clanwar_zone_state.looted then
        L2_102703 = "Looted"
      end
      L3_102704 = A0_102701._def
      L3_102704 = L3_102704.animation_postf
      L3_102704 = L3_102704 or ""
      local L5_102705 = A0_102701._skeleton.controller.StartAnimation, A0_102701._skeleton.controller, L2_102703
      local L6_102706 = A0_102701._skeleton.controller, L2_102703 .. L3_102704, 0
      L5_102705(L6_102706, L2_102703 .. L3_102704, 0)
      local L7_102707 = L2_102703 .. L3_102704
    end
  end
end

L5_102669.update_animation = L6_102670

function L6_102670(A0_102708)
  local L2_102709 = A0_102708.map.get_zone_model, A0_102708.map, A0_102708._def
  do return L2_102709(A0_102708.map, A0_102708._def.id) end
  local L3_102710 = A0_102708.map
end

L5_102669.get_model = L6_102670

function L6_102670(A0_102711)
  local L1_102712
  L1_102712 = A0_102711._def
  L1_102712 = L1_102712.animation_postf
  L1_102712 = L1_102712 or ""
  local L2_102713 = A0_102711:get_model()
  if not L2_102713 then
    local L5_102716 = {
      "Idle" .. L1_102712
    }, "Idle" .. L1_102712
    return L5_102716
  end
  L5_102716 = L2_102713.get_state
  local L5_102716, L4_102715 = L5_102716(L2_102713), L2_102713
  L4_102715 = "Idle"
  if L5_102716 == L1_102665.clanwar_zone_state.looted then
    L4_102715 = "Looted"
  end
  local L6_102717 = {L7_102718}, L4_102715, L1_102712
  local L7_102718 = L4_102715 .. L1_102712
  return L6_102717
end

L5_102669.get_start_animations = L6_102670

function L6_102670(A0_102719)
  L5_102669.baseclass.add_label(A0_102719)
  A0_102719.lbl_bg.Visible = false
  local L1_102720, L2_102721 = A0_102719._label:GetColorModificator(), A0_102719._label
  A0_102719._lbl_color = L1_102720
end

L5_102669.add_label = L6_102670

function L6_102670(A0_102722)
  local L1_102723, L2_102724 = A0_102722:get_model(), A0_102722
  if not L1_102723 then
    return
  end
  L2_102724 = L3_102667.instance
  local L3_102725 = L2_102724:server_time()
  local L6_102728 = L1_102723:is_locked(L3_102725)
  if L6_102728 then
    L6_102728 = A0_102722.start_locked_animstion
    L6_102728(A0_102722)
  else
    L6_102728 = A0_102722.stop_locked_animstion
    L6_102728(A0_102722)
    local L5_102727 = A0_102722
  end
end

L5_102669.check_locked_animstion = L6_102670

function L6_102670(A0_102729)
  if A0_102729.skeleton then
    return
  end
  A0_102729.object_ctr:Clear()
  local L1_102730 = A0_102729.object_ctr.Clear
  L1_102730 = L4_102668.play_skeleton_animation
  local L3_102732 = {
    skelet = "/images/animations/battle.nxa",
    scale = A0_102729._def.battle_bage_scale or 0.5,
    mix = 0,
    container = A0_102729.object_ctr,
    thread = A0_102729.map.thread,
    dnt_remove = true
  }, {"Loop"}, "Loop"
  local L4_102733 = {"Loop"}
  L3_102732.play = L4_102733
  L1_102730 = L1_102730(L3_102732)
  A0_102729.skeleton = L1_102730
end

L5_102669.start_locked_animstion = L6_102670

function L6_102670(A0_102734)
  if A0_102734.skeleton then
    A0_102734.skeleton:stop()
    A0_102734.skeleton = nil
  end
  A0_102734.object_ctr:Clear()
  local L2_102735 = A0_102734.object_ctr.Clear
end

L5_102669.stop_locked_animstion = L6_102670

function L6_102670(A0_102736)
  return false
end

L5_102669.skip_full_anim = L6_102670
return L5_102669
