local L0_78755, L8_78763 = require, "utils.common"
L0_78755 = L0_78755(L8_78763)
L8_78763 = require
local L8_78763, L2_78757 = L8_78763("model.defs"), "model.defs"
L2_78757 = require
local L2_78757, L3_78758 = L2_78757("battle.entity"), "battle.entity"
L3_78758 = require
local L3_78758, L4_78759 = L3_78758("battle.minigame_tower.minigame_tower_hp_bar"), "battle.minigame_tower.minigame_tower_hp_bar"
L4_78759 = require
local L4_78759, L5_78760 = L4_78759("utils.animation"), "utils.animation"
L5_78760 = require
L5_78760 = L5_78760("battle.unit")
local L6_78761 = L0_78755.class, L2_78757
local L6_78761, L7_78762 = L6_78761(L2_78757), L2_78757
L7_78762 = Sandbox
L7_78762 = L7_78762.Vector2f
if battle.HeroContainer then
  L6_78761.container_class = battle.HeroContainer
else
  L6_78761.container_class = Sandbox.ContainerShader
end

function L6_78761._init(A0_78764, A1_78765, A2_78766)
  local L3_78767 = L6_78761.baseclass._init, A0_78764
  L3_78767(A0_78764)
  L3_78767 = battle
  L3_78767 = L3_78767.HeroContainer
  if L3_78767 then
    L3_78767 = A0_78764.object_container
    L3_78767.ctx = A0_78764
  end
  L3_78767 = L1_78756.units
  L3_78767 = L3_78767.by_id
  L3_78767 = L3_78767[A1_78765.id]
  A0_78764.def = L3_78767
  local L4_78768, L5_78769 = A0_78764.initialize, A0_78764, A2_78766
  L4_78768(L5_78769, A2_78766)
  local L6_78770 = A2_78766
end

function L6_78761.initialize(A0_78771, A1_78772)
  A0_78771.skeleton = {}
  A0_78771.skelet_name = A1_78772.skelet or A0_78771.def.skelet
  log.debug("=====BSUnit:initialize======", A1_78772.skelet, A0_78771.skelet_name)
  A0_78771.skeleton = A0_78771:load_skeleton(A0_78771.skelet_name)
  A0_78771.skeleton.controller:StartAnimation("Idle", true)
  local L2_78773 = A0_78771.skeleton.controller.Update, A0_78771.skeleton.controller, 0
  L2_78773(A0_78771.skeleton.controller, 0)
  L2_78773 = A0_78771.skeleton
  L2_78773.colors_stack = {}
  A0_78771.dir = 0
  L2_78773 = A0_78771.skeleton
  L2_78773.scale = A0_78771:get_skelet_scale()
  L2_78773 = A0_78771.skeleton
  L2_78773 = L2_78773.transform
  L2_78773.Scale = A0_78771.skeleton.scale
  L2_78773 = A1_78772.scale
  A0_78771.scale = L2_78773
  L2_78773 = A0_78771.pos_transform
  L2_78773.Scale = A0_78771.scale
  L2_78773 = A1_78772.pos
  A0_78771:set_pos(L2_78773, A0_78771.height)
  local L6_78777 = A0_78771.set_pos
  L6_78777 = A0_78771.root
  L6_78777.Order = L2_78773[2]
  L6_78777 = {0, 0}
  A0_78771.velocity = L6_78777
  L6_78777 = L3_78758
  local L6_78777, L4_78775 = L6_78777(A1_78772), A1_78772
  A0_78771.hp_bar = L6_78777
  L6_78777 = A1_78772.is_player
  A0_78771._is_player = L6_78777
end

function L6_78761.get_slot_pos(A0_78778, A1_78779)
  local L6_78784 = A0_78778.skeleton
  if A0_78778.skeleton then
    L6_78784 = A0_78778.skeleton
    L6_78784 = L6_78784.object
    if L6_78784 then
      goto lbl_13
    end
  end
  L6_78784 = L7_78762
  do return L6_78784(0, 0) end
  ::lbl_13::
  L6_78784 = A0_78778.skeleton
  L6_78784 = L6_78784.object
  L6_78784 = L6_78784.GetSlot
  L6_78784 = L6_78784(L6_78784, A1_78779)
  if not L6_78784 then
    local L3_78781 = L7_78762, 0
    local L4_78782 = 0, 0
    do return L3_78781(L4_78782, 0) end
    local L5_78783 = 0
  end
  L3_78781 = A0_78778.root
  L4_78782 = L3_78781
  L3_78781 = L3_78781.GlobalToLocal
  L5_78783 = L6_78784.LocalToGlobal
  L5_78783 = L5_78783(L6_78784, L7_78762(0, 0))
  return L3_78781(L4_78782, L5_78783, L5_78783(L6_78784, L7_78762(0, 0)))
end

function L6_78761.get_hp_pos(A0_78785)
  local L1_78786 = A0_78785.get_slot_pos, A0_78785, "effects_top"
  L1_78786 = L1_78786(A0_78785, "effects_top")
  local L2_78787 = A0_78785:get_unit_scale()
  L1_78786.y = (L1_78786.y + 10) * L2_78787
  if not A0_78785._is_player then
    local L3_78788 = math.max, L1_78786.y
    local L4_78789 = L1_78786.y, -106 * L2_78787
    local L3_78788, L5_78790 = L3_78788(L4_78789, -106 * L2_78787), -106 * L2_78787
    L1_78786.y = L3_78788
  end
  L3_78788 = A0_78785.dir
  if 0 <= L3_78788 then
    L3_78788 = -50 * L2_78787
    L1_78786.x = L3_78788
  end
  L3_78788 = L1_78786.x
  L4_78789 = A0_78785.scale
  L3_78788 = L3_78788 * L4_78789
  L4_78789 = A0_78785.pos_transform
  L4_78789 = L4_78789.TranslateX
  L3_78788 = L3_78788 + L4_78789
  L1_78786.x = L3_78788
  L3_78788 = L1_78786.y
  L4_78789 = A0_78785.scale
  L3_78788 = L3_78788 * L4_78789
  L4_78789 = A0_78785.pos_transform
  L4_78789 = L4_78789.TranslateY
  L3_78788 = L3_78788 + L4_78789
  L1_78786.y = L3_78788
  return L1_78786
end

function L6_78761.set_pos(A0_78791, A1_78792, A2_78793)
  local L3_78794, L4_78795, L5_78796, L6_78797
  L3_78794 = A0_78791.position
  L4_78795 = A1_78792[1]
  L3_78794.x = L4_78795
  L3_78794 = A0_78791.position
  L4_78795 = A1_78792[2]
  L3_78794.y = L4_78795
  L3_78794 = A0_78791.pos_transform
  L4_78795 = {L5_78796, L6_78797}
  L5_78796 = A0_78791.position
  L5_78796 = L5_78796.x
  L6_78797 = A0_78791.position
  L6_78797 = L6_78797.y
  L3_78794.Translate = L4_78795
end

function L6_78761.get_skelet_scale(A0_78798)
  local L1_78799
  L1_78799 = A0_78798.scale
  local L2_78800, L3_78801 = L1_78756.get_animations_info, L1_78756, A0_78798.skelet_name
  local L2_78800, L4_78802 = L2_78800(L3_78801, A0_78798.skelet_name), A0_78798.skelet_name
  L2_78800 = L2_78800.scale
  L2_78800 = L2_78800 * L1_78799
  return L2_78800
end

function L6_78761.get_unit_scale(A0_78803)
  local L1_78804
  L1_78804 = A0_78803.def
  L1_78804 = L1_78804.scale
  L1_78804 = L1_78804 or 1
  return L1_78804
end

function L6_78761.put_to_scene(A0_78805, A1_78806)
  A1_78806.root:AddObject(A0_78805.root)
  A0_78805:update(0)
  local L3_78807 = A0_78805.hp_bar.put_to_scene, A0_78805.hp_bar, A1_78806.root
  L3_78807(A0_78805.hp_bar, A1_78806.root)
  local L4_78808 = A0_78805.hp_bar
end

function L6_78761.destroy(A0_78809)
  if A0_78809.skeleton and A0_78809.skeleton.controller then
    A0_78809.skeleton.controller:Clear()
    A0_78809.skeleton.controller = nil
  end
  if A0_78809.skeleton and A0_78809.skeleton.container then
    A0_78809.skeleton.container:Clear()
    local L1_78810, L2_78811 = A0_78809.skeleton.container.Clear, A0_78809.skeleton.container
    L1_78810 = A0_78809.skeleton
    L1_78810.container = nil
  end
  L1_78810 = {}
  A0_78809.skeleton = L1_78810
end

function L6_78761.discard(A0_78812)
  A0_78812:destroy(nil)
  local L3_78813 = A0_78812.destroy
  L3_78813 = A0_78812.object_container
  L3_78813 = L3_78813.Clear
  L3_78813(L3_78813)
  L3_78813 = A0_78812.hp_bar
  L3_78813 = L3_78813.destroy
  L3_78813(L3_78813)
end

function L6_78761.current_animation_length(A0_78814)
  local L1_78815
  L1_78815 = A0_78814.skeleton
  if L1_78815 then
    L1_78815 = A0_78814.skeleton
    L1_78815 = L1_78815.object
    if L1_78815 then
      L1_78815 = A0_78814.skeleton
      L1_78815 = L1_78815.object
      L1_78815 = L1_78815.CurrentAnimationLength
      return L1_78815
    end
  end
  L1_78815 = 0
  return L1_78815
end

function L6_78761.start_animation(A0_78816, A1_78817, A2_78818)
  local L3_78819, L4_78820, L5_78821
  L3_78819 = A0_78816.skeleton
  L3_78819 = L3_78819.controller
  L4_78820 = L3_78819
  L3_78819 = L3_78819.StartAnimation
  L5_78821 = A1_78817
  local L7_78822 = L0_78755.iif, A2_78818, 0
  local L8_78823 = A2_78818, 0, 1
  local L7_78822, L8_78823, L9_78824 = L7_78822(L8_78823, 0, 1)
  L3_78819(L4_78820, L5_78821, L7_78822, L8_78823, L9_78824, L7_78822(L8_78823, 0, 1))
end

function L6_78761.add_animation(A0_78825, A1_78826, A2_78827)
  local L3_78828, L4_78829, L5_78830
  L3_78828 = A0_78825.skeleton
  L3_78828 = L3_78828.controller
  L4_78829 = L3_78828
  L3_78828 = L3_78828.AddAnimation
  L5_78830 = A1_78826
  local L7_78831 = L0_78755.iif, A2_78827, 0
  local L8_78832 = A2_78827, 0, 1
  local L7_78831, L8_78832, L9_78833 = L7_78831(L8_78832, 0, 1)
  L3_78828(L4_78829, L5_78830, L7_78831, L8_78832, L9_78833, L7_78831(L8_78832, 0, 1))
end

function L6_78761.update(A0_78834, A1_78835)
  L6_78761.baseclass.update(A0_78834, A1_78835, A1_78835)
  if A0_78834.velocity and (A0_78834.velocity[1] ~= 0 or A0_78834.velocity[2] ~= 0) then
    A0_78834:update_position(A1_78835)
  end
  if A0_78834.hp_bar then
    if A0_78834._hp_animation then
      if A0_78834._hp_animation.length <= A0_78834._hp_animation.time + A1_78835 then
      end
      A0_78834._hp_animation.time = A0_78834._hp_animation.length, A0_78834._hp_animation
      local L6_78840 = A0_78834._hp_animation.length, A0_78834._hp_animation.length, math.floor(A0_78834._hp_animation.diff * A0_78834._hp_animation.length / A0_78834._hp_animation.length), A0_78834.hp_bar.update_hp_info, A0_78834.hp_bar, A0_78834._hp_animation
      local L7_78841 = A0_78834._hp_animation.length, math.floor(A0_78834._hp_animation.diff * A0_78834._hp_animation.length / A0_78834._hp_animation.length), A0_78834.hp_bar.update_hp_info, A0_78834.hp_bar, A0_78834._hp_animation.start_value + math.floor(A0_78834._hp_animation.diff * A0_78834._hp_animation.length / A0_78834._hp_animation.length), A0_78834._hp_animation
      local L8_78842 = math.floor(A0_78834._hp_animation.diff * A0_78834._hp_animation.length / A0_78834._hp_animation.length), A0_78834.hp_bar:update_hp_info(A0_78834._hp_animation.start_value + math.floor(A0_78834._hp_animation.diff * A0_78834._hp_animation.length / A0_78834._hp_animation.length), A0_78834._hp_animation.with_plus)
      if L6_78840 <= L7_78841 then
        A0_78834._hp_animation = nil
      end
    end
    L6_78840 = A0_78834.hp_bar
    L7_78841 = L6_78840
    L6_78840 = L6_78840.update_pos
    L8_78842 = A0_78834.get_hp_pos
    L8_78842 = L8_78842(A0_78834)
    L6_78840(L7_78841, L8_78842, L8_78842(A0_78834))
    L6_78840 = A0_78834.hp_bar
    L7_78841 = L6_78840
    L6_78840 = L6_78840.update_alpha
    L8_78842 = A0_78834.root
    L8_78842 = L8_78842.Alpha
    L6_78840(L7_78841, L8_78842)
  end
  L6_78840 = battle
  L6_78840 = L6_78840.HeroContainer
  if L6_78840 then
    L6_78840 = A0_78834.object_container
    L7_78841 = L6_78840
    L6_78840 = L6_78840.Update
    L8_78842 = A1_78835
    L6_78840(L7_78841, L8_78842)
    L6_78840 = A0_78834.busy_indicator
    if L6_78840 then
      L6_78840 = A0_78834.object_container
      L6_78840 = L6_78840.IsReady
      if L6_78840 then
        L6_78840 = A0_78834.busy_indicator
        L6_78840 = L6_78840.container
        L7_78841 = L6_78840
        L6_78840 = L6_78840.RemoveFromScene
        L6_78840(L7_78841)
        L6_78840 = A0_78834.busy_indicator
        L6_78840 = L6_78840.controller
        L7_78841 = L6_78840
        L6_78840 = L6_78840.Clear
        L6_78840(L7_78841)
        L6_78840 = A0_78834.busy_indicator
        L7_78841 = L6_78840
        L6_78840 = L6_78840.release
        L6_78840(L7_78841)
        A0_78834.busy_indicator = nil
      end
    end
  end
end

function L6_78761.update_position(A0_78843, A1_78844)
  A0_78843.position.x = A0_78843.position.x + A1_78844 * A0_78843.velocity[1]
  local L4_78847 = A0_78843.position, A0_78843.position.y + A1_78844 * A0_78843.velocity[2]
  L4_78847.y = A0_78843.position.y + A1_78844 * A0_78843.velocity[2]
  L4_78847 = L6_78761.baseclass
  L4_78847 = L4_78847.update_position
  L4_78847(A0_78843)
  local L3_78846 = A0_78843
end

function L6_78761.update_velocity(A0_78848, A1_78849, A2_78850)
  local L3_78851, L4_78852, L5_78853
  L3_78851 = {L4_78852, L5_78853}
  L4_78852 = A1_78849
  L5_78853 = A2_78850
  A0_78848.velocity = L3_78851
end

function L6_78761.move(A0_78854, A1_78855, A2_78856)
  local L3_78857, L4_78858, L9_78863 = A0_78854.start_animation, A0_78854, "Move"
  L3_78857(L4_78858, L9_78863, false)
  L3_78857 = A0_78854.position
  L3_78857.x = A1_78855
  L3_78857 = A0_78854.position
  L3_78857.y = A2_78856
  L3_78857 = A0_78854.pos_transform
  L3_78857 = L3_78857.Translate
  L4_78858 = L4_78759.build_sequency
  L9_78863 = {L11_78865}
  local L11_78865 = {L12_78866}
  local L12_78866 = {L13_78867}, Sandbox.ControllerElastic, L0_78755.new, {
    Sandbox.ControllerTranslate(A0_78854.pos_transform),
    Begin = L3_78857,
    End = {A1_78855, A2_78856}
  }, Sandbox.ControllerTranslate(A0_78854.pos_transform), {A1_78855, A2_78856}, A1_78855
  local L13_78867 = Sandbox.ControllerElastic, L0_78755.new, {
    Sandbox.ControllerTranslate(A0_78854.pos_transform),
    Begin = L3_78857,
    End = {A1_78855, A2_78856}
  }, Sandbox.ControllerTranslate(A0_78854.pos_transform), {A1_78855, A2_78856}, A1_78855, A2_78856
  local L14_78868 = L0_78755.new
  L14_78868 = L14_78868({
    Sandbox.ControllerTranslate(A0_78854.pos_transform),
    Begin = L3_78857,
    End = {A1_78855, A2_78856}
  })
  L13_78867 = L13_78867(L14_78868, L14_78868({
    Sandbox.ControllerTranslate(A0_78854.pos_transform),
    Begin = L3_78857,
    End = {A1_78855, A2_78856}
  }))
  L12_78866.Phases = 0
  L12_78866.Hard = 4
  L11_78865.time = 0.6
  L4_78858 = L4_78858(L9_78863)
  L9_78863 = A0_78854.thread
  L11_78865 = L9_78863
  L9_78863 = L9_78863.AddThread
  L12_78866 = L4_78858
  L9_78863(L11_78865, L12_78866)
  L11_78865 = L4_78858
  L9_78863 = L4_78858.Start
  L9_78863(L11_78865)
end

function L6_78761.attack(A0_78869, A1_78870)
  local L2_78871
  L2_78871 = 1.8
  A0_78869:start_animation("atk", false)
  if A1_78870.win then
    if A0_78869._is_player then
      A0_78869:add_animation("ult", false)
      A0_78869:add_animation("Cheer", false)
    else
      A0_78869:add_animation("atk", false)
      A0_78869:add_animation("Idle", true)
    end
  else
    A0_78869:add_animation("Damaged", false)
    if A0_78869._is_player then
      A0_78869:add_animation("Death", false)
    else
      local L5_78874 = A0_78869.add_animation, A0_78869, "Idle", false
      L5_78874(A0_78869, "Idle", false)
      local L6_78875 = A0_78869
      L5_78874 = A0_78869.thread
      L6_78875 = L5_78874
      L5_78874 = L5_78874.AddThread
      L5_78874(L6_78875, function()
        L0_78755.pause(L2_78871)
        local L1_78876 = A0_78869.start_animation, A0_78869, "Death"
        local L2_78877 = A0_78869, "Death", false
        L1_78876(L2_78877, "Death", false)
        local L3_78878 = "Death"
      end)
    end
  end
  L5_78874 = 3
  L6_78875 = A0_78869.skeleton
  L6_78875 = L6_78875.controller
  
  function L6_78875.OnEnd()
    L3_78872 = L3_78872 - 1
    if A1_78870.on_last_animation and L3_78872 == 1 then
      A1_78870.on_last_animation()
    end
    local L0_78879 = L3_78872
    if 0 < L3_78872 then
      return
    end
    L0_78879 = A1_78870.on_end
    if L0_78879 then
      L0_78879 = A1_78870.on_end
      L0_78879()
    end
    L0_78879 = A0_78869.skeleton
    L0_78879 = L0_78879.controller
    L0_78879.OnEnd = nil
  end
end

function L6_78761.hp_bar_pos(A0_78880)
  local L1_78881, L2_78882, L3_78883, L4_78884
  L1_78881 = A0_78880.hp_bar
  if not L1_78881 then
    L1_78881 = nil
    return L1_78881
  end
  L1_78881 = A0_78880.hp_bar
  L1_78881 = L1_78881._position
  L2_78882 = {L3_78883, L4_78884}
  L3_78883 = L1_78881.x
  L4_78884 = L1_78881.y
  return L2_78882
end

function L6_78761.bonus_animation(A0_78885, A1_78886, A2_78887, A3_78888, A4_78889)
  A0_78885.hp_bar:put_to_scene(A1_78886.root)
  local L5_78890 = A0_78885:hp_bar_pos()
  local L6_78891 = A0_78885.hp_bar.update_pos, A0_78885.hp_bar, {
    x = L5_78890[1] + A2_78887.x,
    y = L5_78890[2] + A2_78887.y
  }
  L6_78891(A0_78885.hp_bar, {
    x = L5_78890[1] + A2_78887.x,
    y = L5_78890[2] + A2_78887.y
  })
  L6_78891 = L4_78759.build_sequency
  local L13_78898 = {L16_78901}
  local L16_78901, L17_78902 = {L17_78902}, {
    {
      Sandbox.ControllerElastic(L0_78755.new({
        Sandbox.ControllerTranslateMove(A0_78885.hp_bar._transform),
        Begin = A0_78885.hp_bar._transform.Translate,
        End = A3_78888,
        Delta = {-20, -30}
      })),
      Phases = 0,
      Hard = 3
    },
    {
      Sandbox.ControllerOffsets(L0_78755.new({
        Sandbox.ControllerAlpha(A0_78885.hp_bar._container:GetColorModificator()),
        Begin = 1,
        End = 0
      })),
      Begin = 0.6
    }
  }
  L16_78901.time = 0.4
  L16_78901.on_end = A4_78889
  L6_78891 = L6_78891(L13_78898)
  L13_78898 = A0_78885.thread
  L16_78901 = L13_78898
  L13_78898 = L13_78898.AddThread
  L17_78902 = L6_78891
  L13_78898(L16_78901, L17_78902)
  L16_78901 = L6_78891
  L13_78898 = L6_78891.Start
  L13_78898(L16_78901)
  A0_78885.hp_bar = nil
end

function L6_78761.update_hp_info(A0_78903, A1_78904)
  local L2_78905, L4_78907 = A0_78903.hp_bar, nil
  if not A0_78903.hp_bar then
    return
  end
  L2_78905 = tonumber
  L4_78907 = A0_78903.hp_bar
  L4_78907 = L4_78907._lable
  L4_78907 = L4_78907.Text
  L2_78905 = L2_78905(L4_78907)
  L4_78907 = A1_78904.hp
  if L4_78907 == L2_78905 then
    return
  end
  L4_78907 = {}
  L4_78907.diff = A1_78904.hp - L2_78905
  L4_78907.time = 0
  L4_78907.length = 0.5
  L4_78907.start_value = L2_78905
  L4_78907.with_plus = A1_78904.with_plus
  A0_78903._hp_animation = L4_78907
end

function L6_78761.appear_animation(A0_78908)
  local L1_78909 = L4_78759.build_sequency, {L11_78919, L12_78920}
  local L10_78918 = {L11_78919, L12_78920}, {L12_78920}, {
    {
      Sandbox.ControllerElastic(L0_78755.new({
        Sandbox.ControllerTranslate(A0_78908.pos_transform),
        Begin = {
          A0_78908.pos_transform.Translate.x,
          A0_78908.pos_transform.Translate.y + 10
        },
        End = {
          A0_78908.pos_transform.Translate.x,
          A0_78908.pos_transform.Translate.y - 10
        }
      })),
      Phases = 0,
      Hard = 5
    }
  }, {
    Sandbox.ControllerElastic(L0_78755.new({
      Sandbox.ControllerTranslate(A0_78908.pos_transform),
      Begin = {
        A0_78908.pos_transform.Translate.x,
        A0_78908.pos_transform.Translate.y + 10
      },
      End = {
        A0_78908.pos_transform.Translate.x,
        A0_78908.pos_transform.Translate.y - 10
      }
    })),
    Phases = 0,
    Hard = 5
  }, Sandbox.ControllerElastic, L0_78755.new, {
    Sandbox.ControllerTranslate(A0_78908.pos_transform),
    Begin = {
      A0_78908.pos_transform.Translate.x,
      A0_78908.pos_transform.Translate.y + 10
    },
    End = {
      A0_78908.pos_transform.Translate.x,
      A0_78908.pos_transform.Translate.y - 10
    }
  }, Sandbox.ControllerTranslate(A0_78908.pos_transform), {
    A0_78908.pos_transform.Translate.x,
    A0_78908.pos_transform.Translate.y - 10
  }, A0_78908.pos_transform
  local L11_78919 = {L12_78920}, {
    {
      Sandbox.ControllerElastic(L0_78755.new({
        Sandbox.ControllerTranslate(A0_78908.pos_transform),
        Begin = {
          A0_78908.pos_transform.Translate.x,
          A0_78908.pos_transform.Translate.y + 10
        },
        End = {
          A0_78908.pos_transform.Translate.x,
          A0_78908.pos_transform.Translate.y - 10
        }
      })),
      Phases = 0,
      Hard = 5
    }
  }, {
    Sandbox.ControllerElastic(L0_78755.new({
      Sandbox.ControllerTranslate(A0_78908.pos_transform),
      Begin = {
        A0_78908.pos_transform.Translate.x,
        A0_78908.pos_transform.Translate.y + 10
      },
      End = {
        A0_78908.pos_transform.Translate.x,
        A0_78908.pos_transform.Translate.y - 10
      }
    })),
    Phases = 0,
    Hard = 5
  }, Sandbox.ControllerElastic, L0_78755.new, {
    Sandbox.ControllerTranslate(A0_78908.pos_transform),
    Begin = {
      A0_78908.pos_transform.Translate.x,
      A0_78908.pos_transform.Translate.y + 10
    },
    End = {
      A0_78908.pos_transform.Translate.x,
      A0_78908.pos_transform.Translate.y - 10
    }
  }, Sandbox.ControllerTranslate(A0_78908.pos_transform), {
    A0_78908.pos_transform.Translate.x,
    A0_78908.pos_transform.Translate.y - 10
  }, A0_78908.pos_transform.Translate.x, A0_78908.pos_transform
  local L12_78920 = {
    {
      Sandbox.ControllerElastic(L0_78755.new({
        Sandbox.ControllerTranslate(A0_78908.pos_transform),
        Begin = {
          A0_78908.pos_transform.Translate.x,
          A0_78908.pos_transform.Translate.y + 10
        },
        End = {
          A0_78908.pos_transform.Translate.x,
          A0_78908.pos_transform.Translate.y - 10
        }
      })),
      Phases = 0,
      Hard = 5
    }
  }
  L11_78919.time = 0.3
  L12_78920 = {
    {
      Sandbox.ControllerTranslate(A0_78908.pos_transform),
      Begin = {
        A0_78908.pos_transform.Translate.x,
        A0_78908.pos_transform.Translate.y - 10
      },
      End = A0_78908.pos_transform.Translate
    }
  }
  L12_78920.time = 0.1
  L1_78909 = L1_78909(L10_78918)
  L10_78918 = A0_78908.thread
  L11_78919 = L10_78918
  L10_78918 = L10_78918.AddThread
  L12_78920 = L1_78909
  L10_78918(L11_78919, L12_78920)
  L11_78919 = L1_78909
  L10_78918 = L1_78909.Start
  L10_78918(L11_78919)
  L11_78919 = A0_78908
  L10_78918 = A0_78908.set_visible
  L12_78920 = true
  L10_78918(L11_78919, L12_78920)
end

function L6_78761.fade(A0_78921, A1_78922, A2_78923, A3_78924, A4_78925)
  local L5_78926
  L5_78926 = {
    {
      {
        Sandbox.ControllerAlpha(A1_78922:GetColorModificator()),
        Begin = A2_78923 and 0 or 1,
        End = A2_78923 and 1 or 0
      },
      time = 0.3,
      on_end = A3_78924
    }
  }
  if A4_78925 and 0 < A4_78925 then
    local L6_78927 = table.insert, L5_78926
    local L10_78931 = L5_78926, 1, {
      {
        Sandbox.ControllerSplit()
      },
      time = A4_78925
    }, {
      Sandbox.ControllerSplit()
    }, Sandbox
    local L11_78932 = 1
    L6_78927(L10_78931, L11_78932, {
      {
        Sandbox.ControllerSplit()
      },
      time = A4_78925
    })
  end
  L6_78927 = L4_78759.build_sequency
  L10_78931 = L5_78926
  L6_78927 = L6_78927(L10_78931)
  L10_78931 = A0_78921.thread
  L11_78932 = L10_78931
  L10_78931 = L10_78931.AddThread
  L10_78931(L11_78932, L6_78927)
  L11_78932 = L6_78927
  L10_78931 = L6_78927.Start
  L10_78931(L11_78932)
end

function L6_78761.set_visible(A0_78933, A1_78934, A2_78935, A3_78936)
  local L6_78937 = A0_78933.fade, A0_78933, A0_78933.root, A1_78934
  local L7_78938 = A0_78933, A0_78933.root, A1_78934, A2_78935
  local L8_78939 = A0_78933.root, A1_78934, A2_78935, A3_78936
  L6_78937(L7_78938, L8_78939, A1_78934, A2_78935, A3_78936)
  local L9_78940 = A1_78934
end

function L6_78761.create_busy(A0_78941)
  local L1_78942 = L4_78759.play_skeleton_animation, {
    skelet = "/images/animations/hero_loading.nxa",
    scale = 0.15,
    play = {"Idle"},
    thread = A0_78941.thread or application.thread,
    dnt_remove = true
  }
  local L1_78942, L2_78943 = L1_78942({
    skelet = "/images/animations/hero_loading.nxa",
    scale = 0.15,
    play = {"Idle"},
    thread = A0_78941.thread or application.thread,
    dnt_remove = true
  }), {
    skelet = "/images/animations/hero_loading.nxa",
    scale = 0.15,
    play = {"Idle"},
    thread = A0_78941.thread or application.thread,
    dnt_remove = true
  }
  A0_78941.busy_indicator = L1_78942
  A0_78941.busy_indicator_action = "Idle"
  L2_78943 = L5_78760.attach_load_bar
  local L3_78944 = L1_78942, A0_78941.thread
  L2_78943(L3_78944, A0_78941.thread)
  local L4_78945 = A0_78941.thread
  L2_78943 = L1_78942.container
  return L2_78943
end

return L6_78761
