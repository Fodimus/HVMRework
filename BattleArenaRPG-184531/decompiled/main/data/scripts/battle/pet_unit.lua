local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "battle.unit"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "battle.pet_bar"
L2_1 = L2_1(L3_1)
L3_1 = L0_1.class
L4_1 = L1_1
L3_1 = L3_1(L4_1)
L4_1 = battle
L4_1 = L4_1.HeroContainer
if L4_1 then
  L4_1 = battle
  L4_1 = L4_1.HeroContainer
  L3_1.container_class = L4_1
else
  L4_1 = Sandbox
  L4_1 = L4_1.ContainerShader
  L3_1.container_class = L4_1
end
L4_1 = Sandbox
L4_1 = L4_1.ContainerShader
L3_1.skeleton_container = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = L3_1.baseclass
  L3_2 = L3_2._init
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = A2_2
  L3_2(L4_2, L5_2, L6_2)
end

L3_1._init = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L2_1
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.is_player
  L3_2 = L3_2(L4_2)
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  A0_2.bars = L2_2
  if A1_2 then
    L2_2 = A0_2.bars
    L2_2 = L2_2._transform
    L2_2.ScaleX = -1
  end
  L2_2 = A0_2.bars
  L3_2 = L2_2
  L2_2 = L2_2.update_pos
  L4_2 = A0_2.pos_transform
  L4_2 = L4_2.TranslateX
  L5_2 = A0_2.pos_transform
  L5_2 = L5_2.TranslateX
  L7_2 = A0_2
  L6_2 = A0_2.get_hp_pos
  L6_2, L7_2 = L6_2(L7_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end

L3_1.initialize_bars = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.create_hp_dividers
  L3_2 = A0_2.model
  L4_2 = L3_2
  L3_2 = L3_2.get_mp_info
  L3_2 = L3_2(L4_2)
  L4_2 = 1
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = A0_2.bars
  L2_2 = L1_2
  L1_2 = L1_2.create_hp_info
  L3_2 = A0_2.model
  L1_2(L2_2, L3_2)
end

L3_1.configure_bars = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A0_2.is_dead
  if L2_2 then
    L2_2 = A0_2.bars
    L3_2 = L2_2
    L2_2 = L2_2.update_hp
    L4_2 = 0
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  else
    L2_2 = A0_2.bars
    L3_2 = L2_2
    L2_2 = L2_2.update_hp
    L4_2 = A0_2.model
    L5_2 = L4_2
    L4_2 = L4_2.get_visible_mp
    L4_2 = L4_2(L5_2)
    L4_2 = L4_2 / 100
    L5_2 = A1_2
    L2_2(L3_2, L4_2, L5_2)
  end
end

L3_1.update_hp = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.start_with_delay
  L4_2 = A1_2
  
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = A0_2
    L1_3 = L0_3
    L0_3 = L0_3.do_action
    L2_3 = "Idle"
    L3_3 = true
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L2_2(L3_2, L4_2, L5_2)
end

L3_1.cheer = L4_1

function L4_1(A0_2)
  local L1_2
end

L3_1.update_relic = L4_1

function L4_1(A0_2, A1_2)
end

L3_1.add_popup = L4_1

function L4_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L3_2 = A0_2.bars
  if L3_2 then
    L3_2 = A0_2.bars
    L3_2 = L3_2.skill_icon
    if L3_2 then
      goto lbl_9
    end
  end
  do return end
  ::lbl_9::
  L3_2 = A0_2.bars
  L3_2 = L3_2.skill_icon
  L3_2 = L3_2.ctr
  L4_2 = A0_2.bars
  L4_2 = L4_2.skill_icon
  L4_2 = L4_2.tm
  L4_2 = L4_2.Scale
  L3_2.Begin = L4_2
  L3_2 = A0_2.bars
  L3_2 = L3_2.skill_icon
  L3_2 = L3_2.ctr
  L3_2.End = 1.3
  L3_2 = A0_2.bars
  L3_2 = L3_2.skill_icon
  L3_2 = L3_2.pr
  L3_2.Time = 0.3
  L3_2 = A0_2.bars
  L3_2 = L3_2.skill_icon
  L3_2 = L3_2.pr
  L4_2 = L3_2
  L3_2 = L3_2.Stop
  L3_2(L4_2)
  L3_2 = A0_2.bars
  L3_2 = L3_2.skill_icon
  L3_2 = L3_2.pr
  L4_2 = L3_2
  L3_2 = L3_2.Start
  L3_2(L4_2)
  L3_2 = A0_2.bars
  L3_2 = L3_2.skill_icon
  L3_2 = L3_2.pr
  
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = L0_1.call_delayed
    L1_3 = A0_2.battle
    L1_3 = L1_3.thread
    L2_3 = 0.2
    
    function L3_3()
      local L0_4, L1_4, L2_4
      L0_4 = A0_2.bars
      L0_4 = L0_4.skill_icon
      L0_4 = L0_4.ctr
      L1_4 = A0_2.bars
      L1_4 = L1_4.skill_icon
      L1_4 = L1_4.tm
      L1_4 = L1_4.Scale
      L0_4.Begin = L1_4
      L0_4 = A0_2.bars
      L0_4 = L0_4.skill_icon
      L0_4 = L0_4.ctr
      L0_4.End = 1
      L0_4 = A0_2.bars
      L0_4 = L0_4.skill_icon
      L0_4 = L0_4.pr
      L0_4.Time = 0.3
      L0_4 = A0_2.bars
      L0_4 = L0_4.skill_icon
      L0_4 = L0_4.pr
      L0_4.OnEnd = nil
      L0_4 = A0_2.bars
      L0_4 = L0_4.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Stop
      L0_4(L1_4)
      L0_4 = A0_2.bars
      L0_4 = L0_4.skill_icon
      L0_4 = L0_4.pr
      L1_4 = L0_4
      L0_4 = L0_4.Start
      L0_4(L1_4)
      L0_4 = A0_2.battle
      L0_4 = L0_4.thread
      L1_4 = L0_4
      L0_4 = L0_4.AddThread
      L2_4 = A0_2.bars
      L2_4 = L2_4.skill_icon
      L2_4 = L2_4.pr
      L0_4(L1_4, L2_4)
    end
    
    L0_3(L1_3, L2_3, L3_3)
  end
  
  L3_2.OnEnd = L4_2
  L3_2 = A0_2.battle
  L3_2 = L3_2.thread
  L4_2 = L3_2
  L3_2 = L3_2.AddThread
  L5_2 = A0_2.bars
  L5_2 = L5_2.skill_icon
  L5_2 = L5_2.pr
  L3_2(L4_2, L5_2)
end

L3_1.show_skill = L4_1

function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = A0_2.busy_indicator
  if L2_2 then
    if A1_2 == "Move" or A1_2 == "Death" or A1_2 == "Birth" then
      L2_2 = A0_2.busy_indicator
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.StartAnimation
      L4_2 = A1_2
      L5_2 = L0_1.iif
      L6_2 = A1_2 == "Move"
      L7_2 = 0
      L8_2 = 1
      L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2, L7_2, L8_2)
      L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2)
      A0_2.busy_indicator_action = A1_2
    elseif A1_2 == "atk" then
      L2_2 = A0_2.busy_indicator
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.StartAnimation
      L4_2 = A1_2
      L5_2 = 1
      L2_2(L3_2, L4_2, L5_2)
      L2_2 = A0_2.busy_indicator
      L2_2 = L2_2.controller
      L3_2 = L2_2
      L2_2 = L2_2.AddAnimation
      L4_2 = "Idle"
      L5_2 = 0
      L2_2(L3_2, L4_2, L5_2)
      A0_2.busy_indicator_action = "Idle"
    else
      L2_2 = A0_2.busy_indicator_action
      if L2_2 ~= "Idle" then
        L2_2 = A0_2.busy_indicator
        L2_2 = L2_2.controller
        L3_2 = L2_2
        L2_2 = L2_2.StartAnimation
        L4_2 = "Idle"
        L5_2 = 0
        L2_2(L3_2, L4_2, L5_2)
        A0_2.busy_indicator_action = "Idle"
      end
    end
  end
end

L3_1.animated_busy_indicator = L4_1

function L4_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = require
  L2_2 = "utils.animation"
  L1_2 = L1_2(L2_2)
  L2_2 = L1_2.play_skeleton_animation
  L3_2 = {}
  L3_2.skelet = "/images/animations/pet_loading.nxa"
  L3_2.scale = 0.15
  L4_2 = {}
  L5_2 = "Idle"
  L4_2[1] = L5_2
  L3_2.play = L4_2
  L4_2 = A0_2.thread
  if not L4_2 then
    L4_2 = application
    L4_2 = L4_2.thread
  end
  L3_2.thread = L4_2
  L3_2.dnt_remove = true
  L2_2 = L2_2(L3_2)
  A0_2.busy_indicator = L2_2
  A0_2.busy_indicator_action = "Idle"
  L3_2 = L1_1.attach_load_bar
  L4_2 = L2_2
  L5_2 = A0_2.thread
  L3_2(L4_2, L5_2)
  L3_2 = L2_2.container
  return L3_2
end

L3_1.create_busy = L4_1
return L3_1
