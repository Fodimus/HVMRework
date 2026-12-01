local L0_31754, L1_31755, L2_31756, L3_31757, L4_31758, L5_31759, L6_31760, L7_31761, L8_31762, L9_31763
L0_31754 = {}
L1_31755 = {}
L1_31755.sp3_bullet = "animation_HeroWildHunter_sp3_bullet"
L0_31754.HeroWildHunter = L1_31755
L1_31755 = {}
L1_31755.sp3_bullet = "animation_HeroWildHunter_r_1_sp3_bullet"
L0_31754.HeroWildHunter_rare_1 = L1_31755

function L1_31755(A0_31772, A1_31773)
  local L2_31774 = A0_31772, A1_31773
  L2_31774(A1_31773)
  local L3_31775 = A1_31773
  L2_31774 = A1_31773.def
  L2_31774 = L2_31774.skelet
  L3_31775 = A1_31773.skills
  L3_31775 = L3_31775.HeroWildHunter_atk3
  if L3_31775 then
    local L4_31776 = common.wraptable, L3_31775.def
    local L5_31777 = L3_31775.def, {
      tile_art = L0_31754[L2_31774].sp3_bullet
    }
    local L7_31779 = {
      tile_art = L0_31754[L2_31774].sp3_bullet
    }
    L4_31776 = L4_31776(L5_31777, L7_31779)
    L3_31775.def = L4_31776
  end
end

function L2_31756(A0_31780, A1_31781, A2_31782, A3_31783)
  if A1_31781.summon_wolf and A1_31781.summon_wolf:is_alive() then
    A1_31781.summon_wolf:do_die()
  end
  local L5_31784 = A0_31780, A1_31781, A2_31782
  local L6_31785 = A1_31781, A2_31782, A3_31783
  L5_31784(L6_31785, A2_31782, A3_31783)
  local L7_31786 = A2_31782
end

function L3_31757(A0_31787, A1_31788, A2_31789)
  A1_31788:do_die()
end

function L4_31758(A0_31790)
  local L1_31791, L2_31792, L3_31793, L4_31794, L5_31795
  L1_31791 = A0_31790.unit
  L1_31791.summon_wolf = nil
  L2_31792 = L1_31791.skills
  L2_31792 = L2_31792.HeroWildHunter_pasv2
  L3_31793 = L1_31791.config
  L3_31793 = L3_31793.hp_mod
  L3_31793 = L3_31793 or 1
  if L2_31792 then
    L4_31794 = L2_31792.def
    L4_31794 = L4_31794.base_value
    L4_31794 = L4_31794 / 100
    L3_31793 = L3_31793 + L4_31794
  end
  L4_31794 = {}
  L4_31794.id = 169
  L5_31795 = A0_31790.level
  L5_31795 = L5_31795 or 1
  L4_31794.level = L5_31795
  L5_31795 = L1_31791.stars
  L4_31794.stars = L5_31795
  L5_31795 = L1_31791.rank
  L4_31794.rank = L5_31795
  L5_31795 = {}
  L5_31795.is_monster = true
  L5_31795.estimate_rank = true
  L5_31795.hp_mod = L3_31793
  L5_31795.dps_mod = L1_31791.config.dps_mod or 1
  local L6_31796 = Unit.create, L4_31794
  local L7_31797 = L4_31794, L1_31791.self_camp
  L6_31796 = L6_31796(L7_31797, L1_31791.self_camp, L5_31795)
  L7_31797 = override_method
  local L8_31798 = L6_31796.on_end_battle, L3_31757
  local L7_31797, L9_31799 = L7_31797(L8_31798, L3_31757), L3_31757
  L6_31796.on_end_battle = L7_31797
  L7_31797 = L1_31791.direction
  L6_31796.direction = L7_31797
  return L6_31796
end

function L5_31759(A0_31800, A1_31801, A2_31802)
  local L3_31803, L4_31804
  L3_31803 = A1_31801.unit
  L4_31804 = A1_31801.attack_counter
  if L4_31804 == 1 then
    A0_31800(A1_31801, A2_31802)
  else
    if L3_31803.summon_wolf and L3_31803.summon_wolf:is_alive() then
      L3_31803.summon_wolf:do_die()
    end
    local L5_31805 = L4_31758, A1_31801
    L5_31805 = L5_31805(A1_31801)
    local L6_31806 = Unit.get_position_near_target, Unit, L3_31803.position
    L6_31806 = L6_31806(Unit, L3_31803.position, 1, 90, 0)
    local L7_31807, L8_31808 = L3_31803.battle.summon_unit, L3_31803.battle, L5_31805
    local L9_31809 = L5_31805, L6_31806
    local L10_31810 = L6_31806, L3_31803
    local L11_31811 = L3_31803, "Appear"
    L7_31807(L8_31808, L9_31809, L10_31810, L11_31811, "Appear")
    local L12_31812 = "Appear"
    L3_31803.summon_wolf = L5_31805
  end
end

function L6_31760()
  local L1_31813
  L1_31813 = 1
  return L1_31813
end

function L7_31761(A0_31814, A1_31815)
  local L2_31816, L3_31817, L4_31818
  L2_31816 = A1_31815.def
  L2_31816 = L2_31816.script_args
  L2_31816 = L2_31816[2]
  L3_31817 = A1_31815.def
  L3_31817 = L3_31817.base_value
  L4_31818 = A1_31815.level
  local L5_31819 = A0_31814, A1_31815
  local L5_31819, L6_31820 = L5_31819(A1_31815), A1_31815
  L6_31820 = L3_31817 + L4_31818
  L6_31820 = L2_31816 * L6_31820
  L5_31819 = L5_31819 + L6_31820
  return L5_31819
end

function L8_31762(A0_31821, A1_31822)
  local L2_31823 = A0_31821, A1_31822
  L2_31823 = L2_31823(A1_31822)
  L2_31823:enable_track(A1_31822.target)
  local L3_31824, L4_31825 = A1_31822.unit.battle.add_projectile, A1_31822.unit.battle, L2_31823
  L3_31824(L4_31825, L2_31823)
  local L5_31826 = L2_31823
  L3_31824 = nil
  return L3_31824
end

function L9_31763(A0_31827, A1_31828, A2_31829)
  local L3_31830 = A0_31827, A1_31828
  L3_31830(A1_31828, A2_31829)
  L3_31830 = A1_31828.unit
  L3_31830 = L3_31830.def
  L3_31830 = L3_31830.skelet
  local L4_31831, L5_31832 = A2_31829.load_art, A2_31829, L0_31754[L3_31830]
  L4_31831(L5_31832, L0_31754[L3_31830].sp3_bullet)
  local L6_31833 = L0_31754[L3_31830].sp3_bullet
end

hero.reset = override_method(hero.reset, L1_31755)
hero.do_die = override_method(hero.do_die, L2_31756)
local L10_31764 = hero.register_additional_unit, hero, 169
local L15_31769 = hero, 169, {
  "Death",
  "Damaged",
  "Appear",
  "atk"
}, "Death", "Damaged", "Appear"
local L16_31770 = 169, {
  "Death",
  "Damaged",
  "Appear",
  "atk"
}, "Death", "Damaged", "Appear", "atk"
local L17_31771 = {
  "Death",
  "Damaged",
  "Appear",
  "atk"
}
L10_31764(L15_31769, L16_31770, L17_31771)
L10_31764 = hero
L10_31764 = L10_31764.skills
L10_31764 = L10_31764.HeroWildHunter_ult
if L10_31764 then
  L15_31769 = override_method
  L16_31770 = L10_31764.take_effect_at
  L17_31771 = L5_31759
  L15_31769 = L15_31769(L16_31770, L17_31771)
  L10_31764.take_effect_at = L15_31769
  L15_31769 = override_method
  L16_31770 = L10_31764.calc_events_multiplier
  L17_31771 = L6_31760
  L15_31769 = L15_31769(L16_31770, L17_31771)
  L10_31764.calc_events_multiplier = L15_31769
  L15_31769 = override_method
  L16_31770 = L10_31764.calc_gs
  L17_31771 = L7_31761
  L15_31769 = L15_31769(L16_31770, L17_31771)
  L10_31764.calc_gs = L15_31769
end
L15_31769 = hero
L15_31769 = L15_31769.skills
L15_31769 = L15_31769.HeroWildHunter_atk3
if L15_31769 then
  L16_31770 = override_method
  L17_31771 = L15_31769.preload_resources
  L16_31770 = L16_31770(L17_31771, L9_31763)
  L15_31769.preload_resources = L16_31770
  L16_31770 = override_method
  L17_31771 = L15_31769.create_projectile
  local L16_31770, L14_31768 = L16_31770(L17_31771, L8_31762), L8_31762
  L15_31769.create_projectile = L16_31770
end
