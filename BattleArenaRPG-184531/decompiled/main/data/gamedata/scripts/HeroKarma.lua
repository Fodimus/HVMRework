local L0_17706, L1_17707, L2_17708, L3_17709
L0_17706 = {}
L1_17707 = {}
L1_17707.bullet = "animation_Karma_bullet"
L1_17707.explosion = "Karma_explosion"
L1_17707.cocon = "Karma_cocoon"
L1_17707.aura = "Karma_aura"
L1_17707.field = "Karma_field"
L0_17706.HeroKarma = L1_17707
L1_17707 = {}
L1_17707.bullet = "animation_Karma_bullet"
L1_17707.explosion = "Karma_explosion"
L1_17707.cocon = "Karma_cocoon"
L1_17707.aura = "Karma_aura"
L1_17707.field = "Karma_field"
L0_17706.HeroKarma_rare_1 = L1_17707
L1_17707 = {}
L1_17707.bullet = "animation_Karma_rare_2_bullet"
L1_17707.explosion = "Karma_rare_2_explosion"
L1_17707.cocon = "Karma_rare_2_cocoon"
L1_17707.aura = "Karma_rare_2_aura"
L1_17707.field = "Karma_rare_2_field"
L0_17706.HeroKarma_rare_2 = L1_17707

function L1_17707(A0_17715, A1_17716, A2_17717)
  A0_17715(A1_17716, A2_17717)
  local L3_17718, L4_17719 = A2_17717.load_art, A2_17717, A1_17716.unit
  L3_17718(L4_17719, L0_17706[A1_17716.unit.def.skelet].bullet)
  local L5_17720 = L0_17706[A1_17716.unit.def.skelet].bullet
end

function L2_17708(A0_17721, A1_17722)
  local L2_17723, L4_17725, L5_17726 = A0_17721, A1_17722, nil
  L2_17723(L4_17725)
  L2_17723 = A1_17722.skills
  L2_17723 = L2_17723.HeroKarma_ult
  L4_17725 = A1_17722.skills
  L4_17725 = L4_17725.HeroKarma_atk
  L5_17726 = A1_17722.skills
  L5_17726 = L5_17726.HeroKarma_atk2
  L4_17725.def = common.wraptable(L4_17725.def, {
    tile_art = L0_17706[A1_17722.def.skelet].bullet,
    impact_effect = Defs.effects.by_name[L0_17706[A1_17722.def.skelet].explosion]
  })
  if L2_17723 then
    L2_17723.def = common.wraptable(L2_17723.def, {
      point_effect = Defs.effects.by_name[L0_17706[A1_17722.def.skelet].field]
    })
  end
  if L5_17726 then
    L5_17726.buff_def = common.wraptable(L5_17726.buff_def, {
      effect_name = L0_17706[A1_17722.def.skelet].cocon,
      effect = Defs.effects.by_name[L0_17706[A1_17722.def.skelet].cocon]
    })
  end
  if A1_17722.skills.HeroKarma_atk3 then
    local L6_17727 = A1_17722.skills.HeroKarma_atk3, common.wraptable, A1_17722.skills.HeroKarma_atk3.buff_def
    local L7_17728 = common.wraptable, A1_17722.skills.HeroKarma_atk3.buff_def, {
      effect_name = L0_17706[A1_17722.def.skelet].aura,
      effect = Defs.effects.by_name[L0_17706[A1_17722.def.skelet].aura]
    }
    local L10_17731 = A1_17722.skills.HeroKarma_atk3.buff_def, {
      effect_name = L0_17706[A1_17722.def.skelet].aura,
      effect = Defs.effects.by_name[L0_17706[A1_17722.def.skelet].aura]
    }, Defs.effects.by_name[L0_17706[A1_17722.def.skelet].aura]
    L7_17728 = L7_17728(L10_17731, {
      effect_name = L0_17706[A1_17722.def.skelet].aura,
      effect = Defs.effects.by_name[L0_17706[A1_17722.def.skelet].aura]
    })
    L6_17727.buff_def = L7_17728
  end
end

function L3_17709(A0_17732, A1_17733, A2_17734, A3_17735)
  local L4_17736 = A0_17732, A1_17733
  L4_17736(A1_17733, A2_17734, A3_17735)
  L4_17736 = A1_17733.unit
  L4_17736 = L4_17736.skills
  L4_17736 = L4_17736.HeroKarma_atk5
  if L4_17736 then
    local L5_17737, L6_17738 = L4_17736.take_effect_on, L4_17736, A2_17734
    L5_17737(L6_17738, A2_17734)
    local L7_17739 = A2_17734
  end
end

hero.reset = override_method(hero.reset, L2_17708)
hero:register_additional_effect(Defs.effects.by_name.Karma_rare_2_explosion)
hero:register_additional_effect(Defs.effects.by_name.Karma_rare_2_cocoon)
hero:register_additional_effect(Defs.effects.by_name.Karma_rare_2_aura)
local L4_17710, L5_17711 = hero.register_additional_effect, hero, Defs
L4_17710(L5_17711, Defs.effects.by_name.Karma_rare_2_field)
L4_17710 = hero
L4_17710 = L4_17710.skills
L4_17710 = L4_17710.HeroKarma_ult
if L4_17710 then
  L5_17711 = override_method
  local L6_17712 = L4_17710.take_effect_on, L3_17709
  L5_17711 = L5_17711(L6_17712, L3_17709)
  L4_17710.take_effect_on = L5_17711
end
L5_17711 = hero
L5_17711 = L5_17711.skills
L5_17711 = L5_17711.HeroKarma_atk
if L5_17711 then
  L6_17712 = override_method
  local L7_17713 = L5_17711.preload_resources, L1_17707
  local L6_17712, L8_17714 = L6_17712(L7_17713, L1_17707), L1_17707
  L5_17711.preload_resources = L6_17712
end
