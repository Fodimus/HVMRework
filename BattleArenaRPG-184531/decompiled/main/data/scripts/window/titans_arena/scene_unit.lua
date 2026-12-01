local L0_297815 = require, "utils.common"
local L0_297815, L1_297816 = L0_297815("utils.common"), "utils.common"
L1_297816 = require
local L1_297816, L2_297817 = L1_297816("model.defs"), "model.defs"
L2_297817 = require
local L2_297817, L3_297818 = L2_297817("battle.entity"), "battle.entity"
L3_297818 = require
local L3_297818, L4_297819 = L3_297818("utils.animation"), "utils.animation"
L4_297819 = require
local L4_297819, L5_297820 = L4_297819("battle.unit"), "battle.unit"
L5_297820 = require
L5_297820 = L5_297820("window.titans_arena.hp_bar")
local L6_297821 = L0_297815.class, L2_297817
local L6_297821, L7_297822 = L6_297821(L2_297817), L2_297817
L7_297822 = battle
L7_297822 = L7_297822.HeroContainer
if L7_297822 then
  L7_297822 = battle
  L7_297822 = L7_297822.HeroContainer
  L6_297821.container_class = L7_297822
else
  L7_297822 = Sandbox
  L7_297822 = L7_297822.ContainerShader
  L6_297821.container_class = L7_297822
end

function L7_297822(A0_297826, A1_297827, A2_297828, A3_297829)
  local L4_297830 = L6_297821.baseclass._init, A0_297826
  L4_297830(A0_297826)
  L4_297830 = battle
  L4_297830 = L4_297830.HeroContainer
  if L4_297830 then
    L4_297830 = A0_297826.object_container
    L4_297830.ctx = A0_297826
  end
  L4_297830 = L1_297816.units
  L4_297830 = L4_297830.by_id
  L4_297830 = L4_297830[A1_297827.id]
  if A1_297827.active_skin and A1_297827.active_skin > 0 then
    A0_297826.active_skin = A1_297827.active_skin
    if L1_297816.titans_skins.by_id[A1_297827.active_skin] and L1_297816.titans_skins.by_id[A1_297827.active_skin].skelet ~= L4_297830.skelet then
      local L7_297833 = L1_297816.titans_skins.by_id[A1_297827.active_skin], L0_297815.wraptable, L4_297830, {
        skelet = L7_297833.skelet
      }
      local L9_297835 = L0_297815.wraptable
      L9_297835 = L9_297835(L4_297830, {
        skelet = L7_297833.skelet
      })
      L4_297830 = L9_297835
    end
  end
  A0_297826._idx = A3_297829
  A0_297826.def = L4_297830
  A0_297826.scene = A2_297828
  A0_297826.proto = A1_297827
  L9_297835 = A0_297826
  L7_297833 = A0_297826.initialize
  L7_297833(L9_297835)
end

L6_297821._init = L7_297822

function L7_297822(A0_297836)
  A0_297836.skeleton = {}
  A0_297836.skelet_name = A0_297836.def.skelet
  A0_297836.skeleton = A0_297836:load_skeleton(A0_297836.skelet_name)
  A0_297836.skeleton.controller:StartAnimation("Idle", true)
  A0_297836.skeleton.controller:Update(0)
  A0_297836.skeleton.colors_stack = {}
  A0_297836.dir = 0
  A0_297836.skeleton.scale = A0_297836:get_skelet_scale()
  A0_297836.skeleton.transform.Scale = A0_297836.skeleton.scale
  A0_297836.scale = A0_297836:get_unit_scale()
  A0_297836.pos_transform.Scale = A0_297836.scale
  local L1_297837 = A0_297836:get_start_pos()
  A0_297836._start_pos = L1_297837
  A0_297836:set_pos(L1_297837)
  A0_297836.root.Order = L1_297837[2] > 150 and 2 or 1
  A0_297836.velocity = {0, 0}
  A0_297836.cm = A0_297836.root:GetColorModificator()
  A0_297836.alpha_ctr = Sandbox.ControllerAlpha(A0_297836.cm)
  local L4_297840 = L0_297815.new, {
    Sandbox.Processor(),
    Controller = A0_297836.alpha_ctr
  }, Sandbox.Processor(), A0_297836.alpha_ctr
  local L5_297841 = {
    Sandbox.Processor(),
    Controller = A0_297836.alpha_ctr
  }
  L4_297840 = L4_297840(L5_297841)
  A0_297836.alpha_pr = L4_297840
  L5_297841 = A0_297836
  L4_297840 = A0_297836.initialize_bars
  L4_297840(L5_297841)
  L5_297841 = A0_297836
  L4_297840 = A0_297836.configure_bars
  L4_297840(L5_297841)
end

L6_297821.initialize = L7_297822

function L7_297822(A0_297842)
  local L1_297843 = A0_297842.scene:get_unit_scale()
  local L2_297844, L3_297845 = L1_297816.get_animations_info, L1_297816, A0_297842.skelet_name
  local L2_297844, L4_297846 = L2_297844(L3_297845, A0_297842.skelet_name), A0_297842.skelet_name
  L2_297844 = L2_297844.scale
  L2_297844 = L2_297844 * L1_297843
  return L2_297844
end

L6_297821.get_skelet_scale = L7_297822

function L7_297822(A0_297847)
  local L1_297848
  L1_297848 = A0_297847.def
  L1_297848 = L1_297848.scale
  L1_297848 = L1_297848 or 1
  return L1_297848
end

L6_297821.get_unit_scale = L7_297822

function L7_297822(A0_297849)
  local L2_297850 = A0_297849.scene.get_start_unit_pos, A0_297849.scene, A0_297849._idx
  do return L2_297850(A0_297849.scene, A0_297849._idx) end
  local L3_297851 = A0_297849.scene
end

L6_297821.get_start_pos = L7_297822

function L7_297822(A0_297852, A1_297853)
  A1_297853:AddObject(A0_297852.root)
  A1_297853:AddObject(A0_297852.bars._container)
  local L4_297854 = A1_297853.AddObject
end

L6_297821.put_to_scene = L7_297822

function L7_297822(A0_297855)
  if A0_297855.skeleton and A0_297855.skeleton.controller then
    A0_297855.skeleton.controller:Clear()
    A0_297855.skeleton.controller = nil
  end
  if A0_297855.skeleton and A0_297855.skeleton.container then
    A0_297855.skeleton.container:Clear()
    local L1_297856, L2_297857 = A0_297855.skeleton.container.Clear, A0_297855.skeleton.container
    L1_297856 = A0_297855.skeleton
    L1_297856.container = nil
  end
  L1_297856 = {}
  A0_297855.skeleton = L1_297856
end

L6_297821.destroy = L7_297822

function L7_297822(A0_297858)
  A0_297858:destroy(nil)
  local L3_297859 = A0_297858.destroy
  L3_297859 = A0_297858.object_container
  L3_297859 = L3_297859.Clear
  L3_297859(L3_297859)
end

L6_297821.discard = L7_297822

function L7_297822(A0_297860, A1_297861, A2_297862)
  local L3_297863, L4_297864, L5_297865
  L3_297863 = A0_297860.skeleton
  L3_297863 = L3_297863.controller
  L4_297864 = L3_297863
  L3_297863 = L3_297863.StartAnimation
  L5_297865 = A1_297861
  local L7_297866 = L0_297815.iif, A2_297862, 0
  local L8_297867 = A2_297862, 0, 1
  local L7_297866, L8_297867, L9_297868 = L7_297866(L8_297867, 0, 1)
  L3_297863(L4_297864, L5_297865, L7_297866, L8_297867, L9_297868, L7_297866(L8_297867, 0, 1))
end

L6_297821.start_animation = L7_297822

function L7_297822(A0_297869, A1_297870, A2_297871)
  local L3_297872, L4_297873, L5_297874
  L3_297872 = A0_297869.skeleton
  L3_297872 = L3_297872.controller
  L4_297873 = L3_297872
  L3_297872 = L3_297872.AddAnimation
  L5_297874 = A1_297870
  local L7_297875 = L0_297815.iif, A2_297871, 0
  local L8_297876 = A2_297871, 0, 1
  local L7_297875, L8_297876, L9_297877 = L7_297875(L8_297876, 0, 1)
  L3_297872(L4_297873, L5_297874, L7_297875, L8_297876, L9_297877, L7_297875(L8_297876, 0, 1))
end

L6_297821.add_animation = L7_297822

function L7_297822(A0_297878, A1_297879)
  L6_297821.baseclass.update(A0_297878, A1_297879, A1_297879)
  local L5_297883 = L6_297821.baseclass.update
  L5_297883 = battle
  L5_297883 = L5_297883.HeroContainer
  if L5_297883 then
    L5_297883 = A0_297878.object_container
    L5_297883 = L5_297883.Update
    L5_297883(L5_297883, A1_297879)
    L5_297883 = A0_297878.busy_indicator
    if L5_297883 then
      L5_297883 = A0_297878.object_container
      L5_297883 = L5_297883.IsReady
      if L5_297883 then
        L5_297883 = A0_297878.busy_indicator
        L5_297883 = L5_297883.container
        L5_297883 = L5_297883.RemoveFromScene
        L5_297883(L5_297883)
        L5_297883 = A0_297878.busy_indicator
        L5_297883 = L5_297883.controller
        L5_297883 = L5_297883.Clear
        L5_297883(L5_297883)
        L5_297883 = A0_297878.busy_indicator
        L5_297883 = L5_297883.release
        L5_297883(L5_297883)
        A0_297878.busy_indicator = nil
        L5_297883 = A0_297878.configure_bars
        L5_297883(A0_297878)
        local L3_297881 = A0_297878
      end
    end
  end
end

L6_297821.update = L7_297822

function L7_297822(A0_297884)
  local L1_297885 = A0_297884.scene:get_unit_scale()
  local L2_297886 = L5_297820, A0_297884
  local L3_297887 = A0_297884, L1_297885
  local L2_297886, L4_297888 = L2_297886(L3_297887, L1_297885), L1_297885
  A0_297884.bars = L2_297886
end

L6_297821.initialize_bars = L7_297822

function L7_297822(A0_297889)
  local L4_297893 = A0_297889.bars.update_pos
  local L5_297894, L6_297895 = A0_297889.bars, A0_297889.pos_transform.TranslateX
  L4_297893(L5_297894, L6_297895, A0_297889.pos_transform.TranslateY, A0_297889:get_hp_pos())
  L4_297893 = A0_297889.bars
  L5_297894 = L4_297893
  L4_297893 = L4_297893.create_hp_info
  L6_297895 = A0_297889.proto
  L4_297893(L5_297894, L6_297895)
end

L6_297821.configure_bars = L7_297822
L7_297822 = Sandbox
L7_297822 = L7_297822.Vector2f
local L8_297823 = L7_297822, 0
local L9_297824 = 0, 0
local L8_297823, L10_297825 = L8_297823(L9_297824, 0), 0

function L9_297824(A0_297896)
  local L1_297897 = A0_297896.get_slot_pos, A0_297896, "effects_top"
  L1_297897 = L1_297897(A0_297896, "effects_top")
  local L2_297898, L3_297899 = A0_297896:get_unit_scale(), A0_297896
  L3_297899 = L1_297897.y
  L3_297899 = L3_297899 + 20
  L3_297899 = L3_297899 * L2_297898
  L1_297897.y = L3_297899
  L3_297899 = L1_297897.x
  L3_297899 = L3_297899 * L2_297898
  L1_297897.x = L3_297899
  return L1_297897
end

L6_297821.get_hp_pos = L9_297824

function L9_297824(A0_297900, A1_297901)
  local L2_297902
  L2_297902 = A0_297900.busy_indicator
  L2_297902 = L2_297902 or A0_297900.skeleton
  if not L2_297902 or not L2_297902.object then
    return L7_297822(0, 0)
  end
  local L3_297903 = nx.battle_utils.get_slot_transform, L2_297902.object
  local L4_297904 = L2_297902.object, A1_297901
  local L5_297905 = A1_297901, A0_297900.root
  L3_297903(L4_297904, L5_297905, A0_297900.root, L8_297823)
  L3_297903 = L8_297823
  return L3_297903
end

L6_297821.get_slot_pos = L9_297824

function L9_297824(A0_297906)
  local L1_297907, L2_297908 = A0_297906.scene:get_unit_scale(), A0_297906.scene
  L2_297908 = L3_297818.play_skeleton_animation
  local L2_297908, L3_297909 = L2_297908({
    skelet = "/images/animations/hero_loading.nxa",
    scale = 0.15 * L1_297907,
    play = {"Idle"},
    thread = A0_297906.thread or application.thread,
    dnt_remove = true
  }), {
    skelet = "/images/animations/hero_loading.nxa",
    scale = 0.15 * L1_297907,
    play = {"Idle"},
    thread = A0_297906.thread or application.thread,
    dnt_remove = true
  }
  A0_297906.busy_indicator = L2_297908
  A0_297906.busy_indicator_action = "Idle"
  L3_297909 = L4_297819.attach_load_bar
  local L4_297910 = L2_297908, A0_297906.thread
  L3_297909(L4_297910, A0_297906.thread)
  local L5_297911 = A0_297906.thread
  L3_297909 = L2_297908.container
  return L3_297909
end

L6_297821.create_busy = L9_297824
return L6_297821
