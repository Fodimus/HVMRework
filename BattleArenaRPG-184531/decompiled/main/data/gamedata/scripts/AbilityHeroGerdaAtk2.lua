ability.get_launch_point = override_method(ability.get_launch_point, function(_ARG_0_, _ARG_1_)
  do
    return {
      _ARG_1_.unit.position[1] + ({
        ({
          x = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].x,
          y = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].y
        }).x * 0.09,
        ({
          x = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].x,
          y = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].y
        }).y * 0.09
      })[1],
      _ARG_1_.unit.position[2]
    }, ({
      ({
        x = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].x,
        y = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].y
      }).x * 0.09,
      ({
        x = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].x,
        y = Defs:get_animations_info("HeroGerda").anim.atk2.events[1].y
      }).y * 0.09
    })[2]
  end
end)
