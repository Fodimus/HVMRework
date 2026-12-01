local L0_241148 = require, "utils.common"
local L0_241148, L1_241149 = L0_241148("utils.common"), "utils.common"
L1_241149 = require
local L1_241149, L2_241150 = L1_241149("model.defs"), "model.defs"
L2_241150 = require
local L2_241150, L3_241151 = L2_241150("battle.entity"), "battle.entity"
L3_241151 = require
local L3_241151, L4_241152 = L3_241151("battle.unit_effects"), "battle.unit_effects"
L4_241152 = require
local L4_241152, L5_241153 = L4_241152("utils.animation"), "utils.animation"
L5_241153 = require
local L5_241153, L6_241154 = L5_241153("client.context"), "client.context"
L6_241154 = require
L6_241154 = L6_241154("battle.unit")
local L7_241155 = L0_241148.class, L2_241150
local L7_241155, L8_241156 = L7_241155(L2_241150), L2_241150
L8_241156 = battle
L8_241156 = L8_241156.HeroContainer
if L8_241156 then
  L8_241156 = battle
  L8_241156 = L8_241156.HeroContainer
  L7_241155.container_class = L8_241156
else
  L8_241156 = Sandbox
  L8_241156 = L8_241156.ContainerShader
  L7_241155.container_class = L8_241156
end

function L8_241156(A0_241157, A1_241158, A2_241159)
  local L3_241160 = L7_241155.baseclass._init, A0_241157
  L3_241160(A0_241157)
  L3_241160 = battle
  L3_241160 = L3_241160.HeroContainer
  if L3_241160 then
    L3_241160 = A0_241157.object_container
    L3_241160.ctx = A0_241157
  end
  L3_241160 = L1_241149.units
  L3_241160 = L3_241160.by_id
  L3_241160 = L3_241160[A1_241158.id]
  if A1_241158.active_skin and A1_241158.active_skin > 0 then
    A0_241157.active_skin = A1_241158.active_skin
    if L1_241149.skins.by_id[A1_241158.active_skin] and L1_241149.skins.by_id[A1_241158.active_skin].skelet ~= L3_241160.skelet then
      L3_241160 = L0_241148.wraptable(L3_241160, {
        skelet = L1_241149.skins.by_id[A1_241158.active_skin].skelet
      })
    end
  else
    local L6_241163 = L1_241149.units_additional_appearance.by_unit_id[L3_241160.id]
    if L1_241149.units_additional_appearance.by_unit_id[L3_241160.id] and L1_241149:get_unit_skelet(L3_241160.id, (L5_241153.instance:server_time())) and L1_241149:get_unit_skelet(L3_241160.id, (L5_241153.instance:server_time())) ~= L3_241160.skelet then
      local L8_241165 = L5_241153.instance:server_time(), L1_241149:get_unit_skelet(L3_241160.id, (L5_241153.instance:server_time())), L0_241148.wraptable, L3_241160, {
        skelet = L1_241149:get_unit_skelet(L3_241160.id, (L5_241153.instance:server_time()))
      }
      local L9_241166 = L1_241149:get_unit_skelet(L3_241160.id, (L5_241153.instance:server_time())), L0_241148.wraptable(L3_241160, {
        skelet = L1_241149:get_unit_skelet(L3_241160.id, (L5_241153.instance:server_time()))
      })
      L3_241160 = L0_241148.wraptable(L3_241160, {
        skelet = L1_241149:get_unit_skelet(L3_241160.id, (L5_241153.instance:server_time()))
      })
    end
  end
  A0_241157.def = L3_241160
  A0_241157.scene = A2_241159
  L8_241165 = A0_241157
  L6_241163 = A0_241157.initialize
  L6_241163(L8_241165)
end

L7_241155._init = L8_241156

function L8_241156(A0_241167)
  A0_241167.skeleton = {}
  A0_241167.skelet_name = A0_241167.def.skelet
  A0_241167.skeleton = A0_241167:load_skeleton(A0_241167.skelet_name)
  A0_241167.skeleton.controller:StartAnimation("Idle", true)
  A0_241167.skeleton.controller:Update(0)
  A0_241167.skeleton.colors_stack = {}
  A0_241167.effects = L3_241151(A0_241167)
  A0_241167.dir = 0
  A0_241167.skeleton.scale = A0_241167:get_skelet_scale()
  A0_241167.skeleton.transform.Scale = A0_241167.skeleton.scale
  A0_241167.scale = A0_241167:get_unit_scale()
  A0_241167.pos_transform.Scale = A0_241167.scale
  local L1_241168 = A0_241167:get_start_pos()
  local L2_241169, L3_241170 = A0_241167.set_pos, A0_241167, L1_241168
  L2_241169(L3_241170, L1_241168)
  local L4_241171 = L1_241168
  L2_241169 = A0_241167.root
  L3_241170 = L1_241168[2]
  L2_241169.Order = L3_241170
  L2_241169 = {L3_241170, L4_241171}
  L3_241170 = 0
  L4_241171 = 0
  A0_241167.velocity = L2_241169
end

L7_241155.initialize = L8_241156

function L8_241156(A0_241172)
  local L1_241173 = A0_241172.scene:get_unit_scale()
  local L2_241174, L3_241175 = L1_241149.get_animations_info, L1_241149, A0_241172.skelet_name
  local L2_241174, L4_241176 = L2_241174(L3_241175, A0_241172.skelet_name), A0_241172.skelet_name
  L2_241174 = L2_241174.scale
  L2_241174 = L2_241174 * L1_241173
  return L2_241174
end

L7_241155.get_skelet_scale = L8_241156

function L8_241156(A0_241177)
  local L1_241178
  L1_241178 = A0_241177.def
  L1_241178 = L1_241178.scale
  L1_241178 = L1_241178 or 1
  return L1_241178
end

L7_241155.get_unit_scale = L8_241156

function L8_241156(A0_241179)
  do return A0_241179.scene:get_start_unit_pos() end
  local L2_241180 = A0_241179.scene.get_start_unit_pos
end

L7_241155.get_start_pos = L8_241156

function L8_241156(A0_241181, A1_241182)
  A1_241182._units_container:AddObject(A0_241181.root)
  local L3_241183 = A0_241181.update, A0_241181, 0
  L3_241183(A0_241181, 0)
  local L4_241184 = A0_241181
end

L7_241155.put_to_scene = L8_241156

function L8_241156(A0_241185)
  A0_241185.effects:destroy()
  if A0_241185.skeleton and A0_241185.skeleton.controller then
    A0_241185.skeleton.controller:Clear()
    A0_241185.skeleton.controller = nil
  end
  if A0_241185.skeleton and A0_241185.skeleton.container then
    A0_241185.skeleton.container:Clear()
    local L1_241186, L2_241187 = A0_241185.skeleton.container.Clear, A0_241185.skeleton.container
    L1_241186 = A0_241185.skeleton
    L1_241186.container = nil
  end
  L1_241186 = {}
  A0_241185.skeleton = L1_241186
end

L7_241155.destroy = L8_241156

function L8_241156(A0_241188)
  A0_241188:destroy(nil)
  local L3_241189 = A0_241188.destroy
  L3_241189 = A0_241188.object_container
  L3_241189 = L3_241189.Clear
  L3_241189(L3_241189)
end

L7_241155.discard = L8_241156

function L8_241156(A0_241190, A1_241191, A2_241192)
  local L3_241193, L4_241194, L5_241195
  L3_241193 = A0_241190.skeleton
  L3_241193 = L3_241193.controller
  L4_241194 = L3_241193
  L3_241193 = L3_241193.StartAnimation
  L5_241195 = A1_241191
  local L7_241196 = L0_241148.iif, A2_241192, 0
  local L8_241197 = A2_241192, 0, 1
  local L7_241196, L8_241197, L9_241198 = L7_241196(L8_241197, 0, 1)
  L3_241193(L4_241194, L5_241195, L7_241196, L8_241197, L9_241198, L7_241196(L8_241197, 0, 1))
end

L7_241155.start_animation = L8_241156

function L8_241156(A0_241199, A1_241200, A2_241201)
  local L3_241202, L4_241203, L5_241204
  L3_241202 = A0_241199.skeleton
  L3_241202 = L3_241202.controller
  L4_241203 = L3_241202
  L3_241202 = L3_241202.AddAnimation
  L5_241204 = A1_241200
  local L7_241205 = L0_241148.iif, A2_241201, 0
  local L8_241206 = A2_241201, 0, 1
  local L7_241205, L8_241206, L9_241207 = L7_241205(L8_241206, 0, 1)
  L3_241202(L4_241203, L5_241204, L7_241205, L8_241206, L9_241207, L7_241205(L8_241206, 0, 1))
end

L7_241155.add_animation = L8_241156

function L8_241156(A0_241208, A1_241209)
  L7_241155.baseclass.update(A0_241208, A1_241209, A1_241209)
  A0_241208.effects:update(A1_241209, 1)
  local L5_241213 = A0_241208.effects.update
  L5_241213 = A0_241208.velocity
  if L5_241213 then
    L5_241213 = A0_241208.velocity
    L5_241213 = L5_241213[1]
    if L5_241213 ~= 0 then
      L5_241213 = A0_241208.update_position
      L5_241213(A0_241208, A1_241209)
    end
  end
  L5_241213 = battle
  L5_241213 = L5_241213.HeroContainer
  if L5_241213 then
    L5_241213 = A0_241208.object_container
    L5_241213 = L5_241213.Update
    L5_241213(L5_241213, A1_241209)
    L5_241213 = A0_241208.busy_indicator
    if L5_241213 then
      L5_241213 = A0_241208.object_container
      L5_241213 = L5_241213.IsReady
      if L5_241213 then
        L5_241213 = A0_241208.busy_indicator
        L5_241213 = L5_241213.container
        L5_241213 = L5_241213.RemoveFromScene
        L5_241213(L5_241213)
        L5_241213 = A0_241208.busy_indicator
        L5_241213 = L5_241213.controller
        L5_241213 = L5_241213.Clear
        L5_241213(L5_241213)
        L5_241213 = A0_241208.busy_indicator
        L5_241213 = L5_241213.release
        L5_241213(L5_241213)
        local L3_241211 = L5_241213
        A0_241208.busy_indicator = nil
      end
    end
  end
end

L7_241155.update = L8_241156

function L8_241156(A0_241214, A1_241215)
  local L2_241216
  L2_241216 = A0_241214.position
  L2_241216 = L2_241216.x
  L2_241216 = L2_241216 + A1_241215 * A0_241214.velocity[1]
  A0_241214.position.x = L2_241216
  local L3_241217 = L7_241155.baseclass.update_position, A0_241214
  L3_241217(A0_241214)
  local L4_241218 = A0_241214
end

L7_241155.update_position = L8_241156

function L8_241156(A0_241219, A1_241220)
  if not A0_241219.in_portal then
    return
  end
  A0_241219.in_portal = nil
  A0_241219:add_portal_anim()
  local L2_241221, L3_241222 = A0_241219.make_visible, A0_241219, {
    alpha_begin = 0,
    alpha = 1,
    time = A1_241220
  }
  L2_241221(L3_241222, {
    alpha_begin = 0,
    alpha = 1,
    time = A1_241220
  })
  local L4_241223 = {
    alpha_begin = 0,
    alpha = 1,
    time = A1_241220
  }
end

L7_241155.go_from_portal = L8_241156

function L8_241156(A0_241224, A1_241225)
  if A0_241224.in_portal then
    return
  end
  A0_241224.in_portal = true
  A0_241224:add_portal_anim()
  local L2_241226, L3_241227 = A0_241224.make_visible, A0_241224, {
    alpha_begin = 1,
    alpha = 0,
    time = A1_241225
  }
  L2_241226(L3_241227, {
    alpha_begin = 1,
    alpha = 0,
    time = A1_241225
  })
  local L4_241228 = {
    alpha_begin = 1,
    alpha = 0,
    time = A1_241225
  }
end

L7_241155.go_in_portal = L8_241156

function L8_241156(A0_241229, A1_241230, A2_241231)
  local L3_241232 = A0_241229.start_animation, A0_241229, A1_241230
  L3_241232(A0_241229, A1_241230, A2_241231)
  local L6_241234 = A0_241229
  L3_241232 = L6_241154.animated_busy_indicator
  L6_241234 = A0_241229
  L3_241232(L6_241234, A1_241230)
end

L7_241155.do_action = L8_241156

function L8_241156(A0_241235, A1_241236)
  local L2_241237, L3_241238 = A0_241235.root:GetColorModificator(), A0_241235.root
  L3_241238 = L4_241152.build_sequency
  local L8_241243 = {
    processor = A0_241235._animate_processor,
    L9_241244
  }, {
    {
      {
        Sandbox.ControllerAlpha(L2_241237),
        Begin = A1_241236.alpha_begin,
        End = A1_241236.alpha
      }
    }
  }, {
    {
      Sandbox.ControllerAlpha(L2_241237),
      Begin = A1_241236.alpha_begin,
      End = A1_241236.alpha
    }
  }, {
    Sandbox.ControllerAlpha(L2_241237),
    Begin = A1_241236.alpha_begin,
    End = A1_241236.alpha
  }, Sandbox.ControllerAlpha(L2_241237), A1_241236.alpha_begin
  local L9_241244 = {
    {
      {
        Sandbox.ControllerAlpha(L2_241237),
        Begin = A1_241236.alpha_begin,
        End = A1_241236.alpha
      }
    }
  }
  L9_241244.time = A1_241236.time
  L3_241238 = L3_241238(L8_241243)
  L9_241244 = L3_241238
  L8_241243 = L3_241238.Start
  L8_241243(L9_241244)
  L8_241243 = A0_241235.thread
  L9_241244 = L8_241243
  L8_241243 = L8_241243.AddThread
  L8_241243(L9_241244, L3_241238)
  L8_241243 = A1_241236.thread
  L8_241243 = L8_241243 or A0_241235.thread
  L9_241244 = L8_241243.AddThread
  local L6_241241 = L8_241243, L3_241238
  L9_241244(L6_241241, L3_241238)
  local L7_241242 = L3_241238
end

L7_241155.make_visible = L8_241156

function L8_241156(A0_241245)
  local L1_241246, L2_241247 = A0_241245.root:GetColorModificator(), A0_241245.root
  L1_241246.Alpha = 0
  A0_241245.in_portal = true
end

L7_241155.hide_unit = L8_241156

function L8_241156(A0_241248)
  local L1_241249, L2_241250
  L1_241249 = A0_241248.skeleton
  L1_241249 = L1_241249.transform
  L2_241250 = A0_241248.skeleton
  L2_241250 = L2_241250.transform
  L2_241250 = L2_241250.ScaleX
  L2_241250 = -L2_241250
  L1_241249.ScaleX = L2_241250
end

L7_241155.inverse = L8_241156

function L8_241156(A0_241251, A1_241252)
  local L2_241253, L3_241254, L4_241255
  L2_241253 = {L3_241254, L4_241255}
  L3_241254 = A1_241252
  L4_241255 = 0
  A0_241251.velocity = L2_241253
end

L7_241155.update_velocity = L8_241156

function L8_241156(A0_241256, A1_241257)
  local L2_241258
  L2_241258 = A0_241256.position
  L2_241258 = L2_241258.x
  L2_241258 = L2_241258 + A1_241257
  local L3_241259, L4_241260 = A0_241256.set_pos, A0_241256, {
    L6_241262,
    A0_241256.position.y
  }
  local L5_241261 = {
    L6_241262,
    A0_241256.position.y
  }, L2_241258
  local L6_241262 = L2_241258, A0_241256.position
  local L7_241263 = A0_241256.position.y
  L3_241259(L4_241260, L5_241261)
end

L7_241155.move = L8_241156

function L8_241156(A0_241264)
  local L1_241265, L2_241266
  L1_241265 = {}
  L1_241265.name = "/images/scenes/dungeon/map/portal_anim.nxa"
  L1_241265.slot = "effects_bottom"
  L1_241265.z = 0
  L1_241265.scale = 0.15
  L2_241266 = {}
  L2_241266.def = {
    name = "portal_anim",
    animations = {}
  }
  L2_241266.external = true
  L2_241266.scale = {1, 1}
  table.insert(L2_241266.def.animations, L1_241265)
  local L3_241267, L4_241268 = A0_241264.play_effect, A0_241264, L2_241266
  L3_241267(L4_241268, L2_241266)
  local L5_241269 = L2_241266
end

L7_241155.add_portal_anim = L8_241156

function L8_241156(A0_241270, A1_241271)
  local L2_241272
  L2_241272 = {}
  L2_241272[1] = A1_241271.scale and A1_241271.scale[1] or 1
  L2_241272[2] = A1_241271.scale and A1_241271.scale[2] or 1
  local L3_241273, L4_241274 = A0_241270.effects.add, A0_241270.effects, A1_241271.def
  local L5_241275 = A1_241271.def, L2_241272
  local L6_241276 = L2_241272, A1_241271.external
  local L3_241273, L7_241277 = L3_241273(L4_241274, L5_241275, L6_241276, A1_241271.external), A1_241271.external
  return L3_241273
end

L7_241155.play_effect = L8_241156

function L8_241156(A0_241278)
  local L1_241279, L2_241280 = A0_241278.scene:get_unit_scale(), A0_241278.scene
  L2_241280 = L4_241152.play_skeleton_animation
  local L2_241280, L3_241281 = L2_241280({
    skelet = "/images/animations/hero_loading.nxa",
    scale = 0.15 * L1_241279,
    play = {"Idle"},
    thread = A0_241278.thread or application.thread,
    dnt_remove = true
  }), {
    skelet = "/images/animations/hero_loading.nxa",
    scale = 0.15 * L1_241279,
    play = {"Idle"},
    thread = A0_241278.thread or application.thread,
    dnt_remove = true
  }
  A0_241278.busy_indicator = L2_241280
  A0_241278.busy_indicator_action = "Idle"
  L3_241281 = L6_241154.attach_load_bar
  local L4_241282 = L2_241280, A0_241278.thread
  L3_241281(L4_241282, A0_241278.thread)
  local L5_241283 = A0_241278.thread
  L3_241281 = L2_241280.container
  return L3_241281
end

L7_241155.create_busy = L8_241156
return L7_241155
