local L0_1730, L2_1732, L3_1733, L4_1734, L5_1735, L6_1736 = require, "model.battle.area", nil, nil, nil, nil
L0_1730 = L0_1730(L2_1732)
L2_1732 = hero
L2_1732.sentinel_island_boss = true
L2_1732 = hero
L2_1732.not_back = true

function L2_1732(A0_1740, A1_1741, A2_1742)
  local L3_1743 = A0_1740, A1_1741
  L3_1743 = L3_1743(A1_1741, A2_1742)
  if L3_1743 and not A1_1741.skill_atk_affected_units[A2_1742] then
    A1_1741.skill_atk_affected_units[A2_1742] = true
    local L4_1744 = A2_1742.take_damage, A2_1742, A1_1741.damage
    L4_1744 = L4_1744(A2_1742, A1_1741.damage)
    local L5_1745, L6_1746 = A2_1742.add_effect, A2_1742, {
      def = Defs.effects.by_name.hit_snd_magic_dmg_3
    }
    local L8_1748 = {
      def = Defs.effects.by_name.hit_snd_magic_dmg_3
    }
    L5_1745(L6_1746, L8_1748)
  end
  return L3_1743
end

function L3_1733(A0_1749, A1_1750, A2_1751, A3_1752)
  local L6_1755, L7_1756 = common.copy, nil
  L7_1756 = A1_1750.unit
  L7_1756 = L7_1756.position
  L6_1755 = L6_1755(L7_1756)
  L7_1756 = "BossSpider#animation_BossSpider_sp"
  if A1_1750.unit.direction == -1 then
  else
  end
  local L8_1757 = {
    ["affected_camp"] = A1_1750.unit.opp_camp,
    ["effect"] = L7_1756,
    ["interval"] = 0.1,
    ["time"] = 3,
    ["position"] = {
      L6_1755[1] - A1_1750.unit.direction * 300,
      -15
    },
    ["effect_scale"] = 0.1,
    ["z"] = 5,
    ["reflection"] = true,
    ["reflection"] = false
  }, {
    damage_type = A1_1750.def.damage_type,
    field = "hp",
    source = A1_1750.unit,
    amount = A1_1750:power(A1_1750.unit, nil)
  }, A1_1750.power, A1_1750, A1_1750.unit
  local L9_1758 = {
    damage_type = A1_1750.def.damage_type,
    field = "hp",
    source = A1_1750.unit,
    amount = A1_1750:power(A1_1750.unit, nil)
  }, {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  }, {
    L6_1755[1] + A1_1750.unit.direction * 500,
    -15
  }, L6_1755[1]
  L0_1730.create(A1_1750.unit, L8_1757, {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  }).skill_atk_affected_units = {}
  L0_1730.create(A1_1750.unit, L8_1757, {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  }).take_effect_on = override_method(L0_1730.create(A1_1750.unit, L8_1757, {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  }).take_effect_on, L1_1731)
  local L10_1759, L11_1760 = {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  }, L0_1730.create(A1_1750.unit, L8_1757, {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  }), A1_1750.unit.battle.add_area, A1_1750.unit.battle, L0_1730.create(A1_1750.unit, L8_1757, {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  })
  A1_1750.unit.battle:add_area((L0_1730.create(A1_1750.unit, L8_1757, {
    direction = A1_1750.unit.direction,
    velocity = {
      A1_1750.unit.direction * 400,
      0
    },
    end_position = {
      L6_1755[1] + A1_1750.unit.direction * 500,
      -15
    },
    aoe = 100,
    damage = L9_1758,
    step = 0
  })))
  local L12_1761 = A1_1750.unit.battle.add_area
end

function L4_1734(A0_1762, A1_1763)
  local L2_1764 = A0_1762, A1_1763
  L2_1764(A1_1763)
  local L3_1765 = A1_1763
  L2_1764 = A1_1763.position
  L2_1764[1] = 620
  L2_1764 = A1_1763.position
  L2_1764[2] = 25
end

function L5_1735(A0_1766, A1_1767)
  local L2_1768, L3_1769, L4_1770, L5_1771, L6_1772, L7_1773
  L2_1768 = A1_1767.position
  L3_1769 = L2_1768[1]
  L4_1770 = L2_1768[2]
  L5_1771 = A1_1767.stage_rect
  if not L5_1771 then
    L5_1771 = Engine
    L5_1771 = L5_1771.stage_rect
  end
  L6_1772 = 60
  L7_1773 = L5_1771.minX
  L7_1773 = L7_1773 + L6_1772
  L7_1773 = L3_1769 < L7_1773
  return L7_1773
end

function L6_1736(A0_1774, A1_1775, A2_1776)
  local L3_1777 = A0_1774, A1_1775
  L3_1777(A1_1775, A2_1776)
  L3_1777 = {
    L8_1782,
    L9_1783,
    L10_1784,
    L11_1785,
    L12_1786,
    L13_1787,
    L14_1788,
    L15_1789,
    L16_1790,
    L17_1791,
    L18_1792,
    L19_1793,
    L20_1794,
    L21_1795,
    L22_1796,
    L23_1797,
    L24_1798,
    L25_1799,
    "atk_2",
    "atk2_2",
    "ability_2",
    "Transform",
    "Transform_1"
  }
  local L8_1782 = "Death", "Birth", "ability", "Damaged_1", "Cheer_1", "Move_1"
  local L9_1783 = "Birth", "ability", "Damaged_1", "Cheer_1", "Move_1", "Idle_1"
  local L10_1784 = "ability", "Damaged_1", "Cheer_1", "Move_1", "Idle_1", "Death_1"
  local L11_1785 = "Damaged_1", "Cheer_1", "Move_1", "Idle_1", "Death_1", "Birth_1"
  local L12_1786 = "Cheer_1", "Move_1", "Idle_1", "Death_1", "Birth_1", "atk_1"
  local L13_1787 = "Move_1", "Idle_1", "Death_1", "Birth_1", "atk_1", "atk2_1"
  local L14_1788 = "Idle_1", "Death_1", "Birth_1", "atk_1", "atk2_1", "ability_1"
  local L15_1789 = "Death_1", "Birth_1", "atk_1", "atk2_1", "ability_1", "Damaged_2"
  local L16_1790 = "Birth_1", "atk_1", "atk2_1", "ability_1", "Damaged_2", "Cheer_2"
  local L17_1791 = "atk_1", "atk2_1", "ability_1", "Damaged_2", "Cheer_2", "Move_2"
  local L18_1792 = "atk2_1", "ability_1", "Damaged_2", "Cheer_2", "Move_2", "Idle_2"
  local L19_1793 = "ability_1", "Damaged_2", "Cheer_2", "Move_2", "Idle_2", "Death_2"
  local L20_1794 = "Damaged_2", "Cheer_2", "Move_2", "Idle_2", "Death_2", "Birth_2"
  local L21_1795 = "Cheer_2", "Move_2", "Idle_2", "Death_2", "Birth_2", "atk_2"
  local L22_1796 = "Move_2", "Idle_2", "Death_2", "Birth_2", "atk_2", "atk2_2"
  local L23_1797 = "Idle_2", "Death_2", "Birth_2", "atk_2", "atk2_2", "ability_2"
  local L24_1798 = "Death_2", "Birth_2", "atk_2", "atk2_2", "ability_2", "Transform"
  local L25_1799 = "Birth_2", "atk_2", "atk2_2", "ability_2", "Transform", "Transform_1"
  local L26_1800 = "atk_2"
  L9_1783 = A1_1775
  L8_1782 = A1_1775.register_additional_skelet
  L10_1784 = A1_1775.def
  L10_1784 = L10_1784.skelet
  L11_1785 = L3_1777
  L8_1782(L9_1783, L10_1784, L11_1785)
end

hero.preload_resources = override_method(hero.preload_resources, L6_1736)
hero.reset = override_method(hero.reset, L4_1734)
hero.is_out_of_view = override_method(hero.is_out_of_view, L5_1735)
if hero.skills.BossSpider_atk then
  local L7_1737 = hero.skills.BossSpider_atk, hero.skills.BossSpider_atk.register_additional_effect, hero.skills.BossSpider_atk, Defs
  hero.skills.BossSpider_atk:register_additional_effect(Defs.effects.by_name.BossSpider_sp)
  local L8_1738 = override_method, L7_1737.take_effect_at, L3_1733
  local L8_1738, L9_1739 = L8_1738(L7_1737.take_effect_at, L3_1733), L7_1737.take_effect_at
  L7_1737.take_effect_at = L8_1738
end
