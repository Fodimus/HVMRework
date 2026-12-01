local L0_13011, L1_13012, L2_13013, L3_13014, L4_13015, L5_13016
L0_13011 = 0.74
local L1_13012, L6_13017, L9_13020, L10_13021, L11_13022, L12_13023, L13_13024, L14_13025, L15_13026, L16_13027 = 0.6, nil, nil, nil, nil, nil, nil, nil, nil, nil
L2_13013 = {}
L3_13014 = {}
L3_13014.atk_bullet = "animation_ForestPriestess_bullet_atk"
L3_13014.atk_goal = "ForestPriestess_blue_explosion"
L2_13013.HeroForestPriestess = L3_13014
L3_13014 = {}
L3_13014.atk_bullet = "animation_ForestPriestess_atk_bullet"
L3_13014.atk_goal = "ForestPriestess_atk_goal"
L2_13013.HeroForestPriestess_rare_1 = L3_13014

function L3_13014(A0_13037, A1_13038)
  local L2_13039 = A0_13037, A1_13038
  L2_13039(A1_13038)
  local L3_13040 = A1_13038
  L2_13039 = A1_13038.def
  L2_13039 = L2_13039.skelet
  L3_13040 = A1_13038.skills
  L3_13040 = L3_13040.HeroForestPriestess_atk
  if L3_13040 then
    local L4_13041 = common.wraptable, L3_13040.def
    local L5_13042 = L3_13040.def, {
      tile_art = L2_13013[L2_13039].atk_bullet
    }
    local L8_13045 = {
      tile_art = L2_13013[L2_13039].atk_bullet
    }, Defs.effects.by_name[L2_13013[L2_13039].atk_goal]
    L8_13045.impact_effect = Defs.effects.by_name[L2_13013[L2_13039].atk_goal]
    L8_13045.impact_effect_name = L2_13013[L2_13039].atk_goal
    L4_13041 = L4_13041(L5_13042, L8_13045)
    L3_13040.def = L4_13041
  end
end

function L4_13015(A0_13046, A1_13047, A2_13048)
  local L3_13049 = A0_13046, A1_13047
  local L4_13050 = A1_13047, A2_13048
  L3_13049(L4_13050, A2_13048)
  local L5_13051 = A2_13048
  L3_13049 = A2_13048.basic_skill
  L3_13049.cd_remaining = 0
  A2_13048.global_cd = 0
end

L5_13016 = hero
L5_13016 = L5_13016.skills
L5_13016 = L5_13016.HeroForestPriestess_atk3
if L5_13016 then
  L6_13017 = override_method
  L9_13020 = L5_13016.take_effect_on
  L10_13021 = L4_13015
  L6_13017 = L6_13017(L9_13020, L10_13021)
  L5_13016.take_effect_on = L6_13017
end

function L6_13017(A0_13052, A1_13053, A2_13054, A3_13055)
  local L6_13058
  A3_13055 = A3_13055 or A1_13053.unit
  L6_13058 = assert
  L6_13058(A3_13055)
  L6_13058 = assert
  L6_13058(A2_13054)
  L6_13058 = A2_13054.is_alive
  L6_13058 = L6_13058(A2_13054)
  if L6_13058 then
    L6_13058 = A2_13054.manually_casting
    if not L6_13058 then
      goto lbl_23
    end
    L6_13058 = A3_13055.self_camp
    if L6_13058 == A2_13054.self_camp then
      goto lbl_23
    end
  end
  L6_13058 = false
  do return L6_13058 end
  ::lbl_23::
  L6_13058 = A2_13054.is_invulnerable
  L6_13058 = L6_13058(A2_13054)
  if L6_13058 then
    L6_13058 = A2_13054.add_invulnerable_popup
    L6_13058(A2_13054)
    local L5_13057 = A2_13054
    L6_13058 = false
    return L6_13058
  end
  L6_13058 = A1_13053.unit
  L5_13057 = A1_13053.def
  local L7_13059 = L5_13057.damage_type, common.iif, L5_13057.affect_mp
  local L8_13060 = common.iif, L5_13057.affect_mp, "mp"
  L8_13060 = L8_13060(L5_13057.affect_mp, "mp", "hp")
  if L7_13059 ~= 0 then
    local L9_13061 = 0, A1_13053.power, A1_13053, A3_13055
    if L7_13059 == Constants.damage_type.heal then
    else
      if L7_13059 == Constants.damage_type.phisical and not L5_13057.no_dodge and not (math.max(0, A2_13054.attribs.DODGE - L6_13058.attribs.HIT) / (100 + math.max(0, A2_13054.attribs.DODGE - L6_13058.attribs.HIT)) <= A1_13053.unit.battle.rand:rand()) then
        return false
      end
      L9_13061 = A1_13053:get_damage(A2_13054, A1_13053:power(A3_13055, A2_13054))
      if not L9_13061 or L9_13061 == 0 then
        return false
      end
      if L5_13057.vampirev_p and 0 < L5_13057.vampirev_p and L9_13061 * L6_13058.attribs.VAMPIREV / (100 + L6_13058.attribs.VAMPIREV + A2_13054.level) * L5_13057.vampirev_p * 0.01 > 1 then
      end
    end
  end
  if A2_13054:is_alive() and A1_13053.buff_def then
    local L10_13062 = false, Buff.check_add_buff, A1_13053.unit
    if Buff.check_add_buff(A1_13053.unit.battle.rand, A1_13053.buff_def, A1_13053.level, A2_13054) then
    else
      L10_13062 = true
    end
  end
  if not L10_13062 and (0 < L5_13057.knock_up or 0 < L5_13057.knock_back) then
    if A2_13054.position[1] == L6_13058.position[1] then
    else
    end
    local L14_13066 = L5_13057.knock_up, L5_13057.knock_back, Engine.vec_normalize(Engine.vec_comp_mult({1, 0}, Engine.vec_sub(A2_13054.position, L6_13058.position))), A2_13054.knock_up, A2_13054, L5_13057.knock_up
    local L15_13067 = L5_13057.knock_back, Engine.vec_normalize(Engine.vec_comp_mult({1, 0}, Engine.vec_sub(A2_13054.position, L6_13058.position))), A2_13054.knock_up, A2_13054, L5_13057.knock_up, Engine
    local L16_13068 = Engine.vec_normalize(Engine.vec_comp_mult({1, 0}, Engine.vec_sub(A2_13054.position, L6_13058.position))), A2_13054.knock_up, A2_13054, L5_13057.knock_up, Engine.vec_mult, Engine.vec_normalize(Engine.vec_comp_mult({1, 0}, Engine.vec_sub(A2_13054.position, L6_13058.position)))
    local L17_13069 = A2_13054.knock_up, A2_13054, L5_13057.knock_up, Engine.vec_mult, Engine.vec_normalize(Engine.vec_comp_mult({1, 0}, Engine.vec_sub(A2_13054.position, L6_13058.position))), L15_13067
    local L18_13070 = A2_13054
    L17_13069(L18_13070, L5_13057.knock_up, Engine.vec_mult(Engine.vec_normalize(Engine.vec_comp_mult({1, 0}, Engine.vec_sub(A2_13054.position, L6_13058.position))), L15_13067))
  end
  L14_13066 = A1_13053.attack_counter
  if L14_13066 == 1 then
    L14_13066 = L5_13057.impact_effect
    if L14_13066 then
      L14_13066 = {}
      L15_13067 = L5_13057.impact_effect
      L14_13066.def = L15_13067
      L14_13066.external = true
      L14_13066.shader_finish = true
      L16_13068 = A2_13054
      L15_13067 = A2_13054.add_effect
      L17_13069 = L14_13066
      L15_13067(L16_13068, L17_13069)
    end
  end
  L14_13066 = true
  L15_13067 = L9_13061
  return L14_13066, L15_13067
end

function L9_13020(A0_13071)
  if not A0_13071:is_alive() then
    return
  end
  if A0_13071.current_skill then
    A0_13071.current_skill:interrupt()
  end
  local L4_13075 = A0_13071.set_action, A0_13071, "Idle", false, true
  L4_13075(A0_13071, "Idle", false, true)
  local L5_13076 = A0_13071
  L5_13076 = A0_13071
  L4_13075 = A0_13071.change_state
  L4_13075(L5_13076, Constants.unit_state.idle)
  L4_13075 = {L5_13076, 0}
  L5_13076 = 0
  A0_13071.walk_velocity = L4_13075
  L5_13076 = A0_13071
  L4_13075 = A0_13071.update_velocity
  L4_13075(L5_13076)
end

function L10_13021(A0_13077, A1_13078)
  A0_13077.action_loop = false
  A0_13077.action_name = A1_13078
  A0_13077.action_elapsed = math.max(0, A0_13077.action_elapsed - A0_13077.action_duration)
  A0_13077.action_duration = 0
  if A0_13077.delegate and A1_13078 then
    local L2_13079, L3_13080 = A0_13077.delegate.do_action, A0_13077.delegate, A1_13078
    local L4_13081 = A1_13078, false
    L2_13079(L3_13080, L4_13081, false)
    local L5_13082 = false
  end
end

function L11_13022(A0_13083, A1_13084)
  local L2_13085 = A0_13083, A1_13084
  L2_13085(A1_13084)
  L2_13085 = A1_13084.unit
  L2_13085 = L2_13085.battle
  L2_13085 = L2_13085.delegate
  L2_13085 = L2_13085 and {
    A1_13084.unit.position[1],
    A1_13084.unit.position[2]
  }
  L2_13085 = A1_13084.unit
  L2_13085 = L2_13085.def
  L2_13085 = L2_13085.skelet
  if L2_13085 then
    A1_13084.unit:change_unit_skeleton(1, L2_13085)
    local L6_13089 = A1_13084.unit.change_unit_skeleton
    L6_13089 = A1_13084.unit
    L6_13089.change_skeleton = false
    L6_13089 = A1_13084.unit
    L6_13089 = L6_13089.reset_action
    L6_13089(L6_13089)
    L6_13089 = A1_13084.unit
    L6_13089 = L6_13089.do_idle
    L6_13089(L6_13089)
  end
  L6_13089 = A1_13084.unit
  L6_13089 = L6_13089.delegate
  if L6_13089 then
    L6_13089 = A1_13084.unit
    L6_13089 = L6_13089.delegate
    L6_13089 = L6_13089.make_visible
    local L4_13087 = L6_13089, {alpha = 1, time = 0.3}
    L6_13089(L4_13087, {alpha = 1, time = 0.3})
    local L5_13088 = {alpha = 1, time = 0.3}
  end
end

function L12_13023(A0_13090, A1_13091, A2_13092)
  if not A1_13091.disappear_start and A1_13091.timer <= L0_13011 then
    A1_13091.disappear_start = true
    local L6_13096 = L8_13019, A1_13091.unit, "Disappear", false, true
    L6_13096(A1_13091.unit, "Disappear", false, true)
    local L7_13097 = A1_13091.unit
  end
  L6_13096 = A1_13091.appear_finish
  if not L6_13096 then
    L6_13096 = A1_13091.all_time
    if L6_13096 then
      L6_13096 = A1_13091.timer
      L7_13097 = A1_13091.all_time
      L7_13097 = L7_13097 - L1_13012
      if L6_13096 <= L7_13097 then
        A1_13091.appear_finish = true
        L6_13096 = A1_13091.unit
        L7_13097 = L6_13096
        L6_13096 = L6_13096.do_idle
        L6_13096(L7_13097)
      end
    end
  end
  L6_13096 = A1_13091.timer
  if A2_13092 >= L6_13096 then
    L6_13096 = A1_13091.unit
    L6_13096 = L6_13096.delegate
    if L6_13096 then
      L6_13096 = A1_13091.unit
      L6_13096 = L6_13096.delegate
      L7_13097 = L6_13096
      L6_13096 = L6_13096.make_visible
      L6_13096(L7_13097, {alpha = 0, time = 0.1})
    end
  end
  L6_13096 = A0_13090
  L7_13097 = A1_13091
  L6_13096(L7_13097, A2_13092)
  local L5_13095 = A2_13092
end

function L13_13024(A0_13098, A1_13099)
  return
end

function L14_13025(A0_13100, A1_13101, A2_13102)
  local L3_13103 = A0_13100, A1_13101
  L3_13103 = L3_13103(A1_13101, A2_13102)
  L3_13103.on_removed = override_method(L3_13103.on_removed, L9_13020)
  L3_13103.on_added = override_method(L3_13103.on_added, L11_13022)
  L3_13103.update = override_method(L3_13103.update, L10_13021)
  L3_13103.all_time = L3_13103.timer
  L7_13018(A2_13102)
  L3_13103.is_hex_buff = true
  A2_13102:change_unit_skeleton(1, "MonsCrab")
  A2_13102.change_skeleton = true
  local L4_13104 = L8_13019, A2_13102
  local L5_13105 = A2_13102, "Appear"
  local L6_13106 = "Appear", false
  local L7_13107 = false, true
  L4_13104(L5_13105, L6_13106, L7_13107, true)
  local L8_13108 = true
  return L3_13103
end

function L15_13026(A0_13109, A1_13110, A2_13111)
  if A2_13111:is_hexed() then
    A1_13110:interrupt()
    return
  end
  A0_13109(A1_13110, A2_13111)
  local L5_13112 = A0_13109
end

function L16_13027(A0_13113, A1_13114, A2_13115, A3_13116)
  local L4_13117 = A0_13113, A1_13114
  local L4_13117, L7_13120 = L4_13117(A1_13114, A2_13115, A3_13116), A1_13114
  if L4_13117 and A2_13115 then
    L7_13120 = A2_13115.buff_effects
    L7_13120 = L7_13120.uncontrollable
    if L7_13120 then
      L7_13120 = A1_13114.def
      L7_13120 = L7_13120.cd
      A1_13114.cd_remaining = L7_13120
      L7_13120 = A2_13115.add_immune_popup
      L7_13120(A2_13115)
      local L6_13119 = A2_13115
      L7_13120 = false
      L6_13119 = "uncontrollable"
      return L7_13120, L6_13119
    end
  end
  return L4_13117
end

hero.reset = override_method(hero.reset, L3_13014)
local L17_13028 = function(A0_13121, A1_13122)
  local L2_13123 = A0_13121, A1_13122
  local L2_13123, L3_13124 = L2_13123(A1_13122), A1_13122
  L2_13123 = L2_13123 * 0.4
  return L2_13123
end, function(A0_13125, A1_13126, A2_13127)
  local L3_13128 = A0_13125, A1_13126
  L3_13128(A1_13126, A2_13127)
  L3_13128 = A1_13126.unit
  L3_13128 = L3_13128.def
  L3_13128 = L3_13128.skelet
  local L4_13129, L5_13130 = A2_13127.load_art, A2_13127, L2_13013[L3_13128]
  L4_13129(L5_13130, L2_13013[L3_13128].atk_bullet)
  local L6_13131 = L2_13013[L3_13128].atk_bullet
end, hero.register_additional_unit, hero, 109
local L23_13034 = function(A0_13125, A1_13126, A2_13127)
  local L3_13128 = A0_13125, A1_13126
  L3_13128(A1_13126, A2_13127)
  L3_13128 = A1_13126.unit
  L3_13128 = L3_13128.def
  L3_13128 = L3_13128.skelet
  local L4_13129, L5_13130 = A2_13127.load_art, A2_13127, L2_13013[L3_13128]
  L4_13129(L5_13130, L2_13013[L3_13128].atk_bullet)
  local L6_13131 = L2_13013[L3_13128].atk_bullet
end, hero.register_additional_unit, hero, 109, {
  "Death",
  "Damaged",
  "Appear",
  "Disappear",
  "atk"
}, "Death", "Damaged", "Appear", "Disappear"
local L24_13035 = hero.register_additional_unit, hero, 109, {
  "Death",
  "Damaged",
  "Appear",
  "Disappear",
  "atk"
}, "Death", "Damaged", "Appear", "Disappear", "atk"
local L25_13036 = hero
L24_13035(L25_13036, 109, {
  "Death",
  "Damaged",
  "Appear",
  "Disappear",
  "atk"
})
L24_13035 = hero
L24_13035 = L24_13035.skills
L24_13035 = L24_13035.HeroForestPriestess_ult
if L24_13035 then
  L25_13036 = override_method
  L25_13036 = L25_13036(L24_13035.take_effect_on, L6_13017)
  L24_13035.take_effect_on = L25_13036
  L25_13036 = override_method
  L25_13036 = L25_13036(L24_13035.calc_aoe_multiplier, L17_13028)
  L24_13035.calc_aoe_multiplier = L25_13036
end
L25_13036 = hero
L25_13036 = L25_13036.skills
L25_13036 = L25_13036.HeroForestPriestess_atk
if L25_13036 then
  L25_13036:register_additional_effect(Defs.effects.by_name[L2_13013[hero.def.skelet].atk_goal])
  L25_13036.preload_resources = override_method(L25_13036.preload_resources, L23_13034)
end
if hero.skills.HeroForestPriestess_atk4 then
  hero.skills.HeroForestPriestess_atk4.create_buff = override_method(hero.skills.HeroForestPriestess_atk4.create_buff, L14_13025)
  hero.skills.HeroForestPriestess_atk4.take_effect_on = override_method(hero.skills.HeroForestPriestess_atk4.take_effect_on, L15_13026)
  local L21_13032 = hero.skills.HeroForestPriestess_atk4, override_method, hero.skills.HeroForestPriestess_atk4.can_cast_with_target, L16_13027
  local L22_13033 = override_method(hero.skills.HeroForestPriestess_atk4.can_cast_with_target, L16_13027)
  L21_13032.can_cast_with_target = L22_13033
end
