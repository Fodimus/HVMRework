print("*** start intro battle ****")
scene:hide_cinema_borders(0.01)
battle:setup_base_transform(1.68, {0, -119})
battle:dark_unfade(1.8)
if true then
else
end
if true then
  popup = scene:show_unit_popup(battle:add_unit("HeroDarkLord", {
    position = {2900, 0},
    is_monster = true,
    size_mod = 1.16,
    config = {
      hp_mod = 12,
      rank = 18,
      stars = 5,
      level = 80,
      skills = {
        40,
        40,
        40,
        40,
        40
      }
    }
  }), TRSTR["cut.intro.popup2"])
  popup = scene:show_unit_popup(({
    ["Thunder"] = battle:add_unit("HeroThunder", {
      position = {
        ({
          0,
          -100,
          -170,
          -260,
          -360
        })[1] + -50,
        0
      },
      config = {
        hp_mod = 16,
        rank = 8,
        stars = 3,
        level = 80,
        skills = {
          50,
          50,
          50,
          50,
          50
        }
      }
    }),
    ["Archangel"] = battle:add_unit("HeroArchangel", {
      position = {
        ({
          0,
          -100,
          -170,
          -260,
          -360
        })[2] + -50,
        -5
      },
      config = {
        hp_mod = 2.5,
        rank = 8,
        stars = 3,
        level = 80,
        skills = {
          50,
          50,
          50,
          50,
          50
        }
      }
    }),
    ["Aurora"] = battle:add_unit("HeroMedic", {
      position = {
        ({
          0,
          -100,
          -170,
          -260,
          -360
        })[3] + -50,
        0
      },
      config = {
        hp_mod = 2.5,
        rank = 8,
        stars = 3,
        level = 80,
        skills = {
          50,
          50,
          50,
          50,
          50
        }
      }
    }),
    ["Alchemist"] = battle:add_unit("HeroAlchemist", {
      position = {
        ({
          0,
          -100,
          -170,
          -260,
          -360
        })[4] + -50,
        -5
      },
      config = {
        hp_mod = 2.5,
        rank = 8,
        stars = 3,
        level = 80,
        skills = {
          50,
          50,
          50,
          50,
          50
        }
      }
    }),
    ["Supernova"] = battle:add_unit("HeroSupernova", {
      position = {
        ({
          0,
          -100,
          -170,
          -260,
          -360
        })[5] + -50,
        0
      },
      config = {
        hp_mod = 2.5,
        rank = 8,
        stars = 3,
        level = 80,
        skills = {
          50,
          50,
          50,
          50,
          50
        }
      }
    })
  }).Thunder, TRSTR["cut.intro.popup3"])
else
end
;({
  ["Thunder"] = battle:add_unit("HeroThunder", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[1] + -50,
      0
    },
    config = {
      hp_mod = 16,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Archangel"] = battle:add_unit("HeroArchangel", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[2] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Aurora"] = battle:add_unit("HeroMedic", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[3] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Alchemist"] = battle:add_unit("HeroAlchemist", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[4] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Supernova"] = battle:add_unit("HeroSupernova", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[5] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  })
}).Thunder.model.will_cast_manual_skill = false
;({
  ["Thunder"] = battle:add_unit("HeroThunder", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[1] + -50,
      0
    },
    config = {
      hp_mod = 16,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Archangel"] = battle:add_unit("HeroArchangel", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[2] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Aurora"] = battle:add_unit("HeroMedic", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[3] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Alchemist"] = battle:add_unit("HeroAlchemist", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[4] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Supernova"] = battle:add_unit("HeroSupernova", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[5] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  })
}).Supernova.model.will_cast_manual_skill = false
;({
  ["Thunder"] = battle:add_unit("HeroThunder", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[1] + -50,
      0
    },
    config = {
      hp_mod = 16,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Archangel"] = battle:add_unit("HeroArchangel", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[2] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Aurora"] = battle:add_unit("HeroMedic", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[3] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Alchemist"] = battle:add_unit("HeroAlchemist", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[4] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Supernova"] = battle:add_unit("HeroSupernova", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[5] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  })
}).Alchemist.model.will_cast_manual_skill = false
;({
  ["Thunder"] = battle:add_unit("HeroThunder", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[1] + -50,
      0
    },
    config = {
      hp_mod = 16,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Archangel"] = battle:add_unit("HeroArchangel", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[2] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Aurora"] = battle:add_unit("HeroMedic", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[3] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Alchemist"] = battle:add_unit("HeroAlchemist", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[4] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Supernova"] = battle:add_unit("HeroSupernova", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[5] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  })
}).Aurora.model.will_cast_manual_skill = false
;({
  ["Thunder"] = battle:add_unit("HeroThunder", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[1] + -50,
      0
    },
    config = {
      hp_mod = 16,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Archangel"] = battle:add_unit("HeroArchangel", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[2] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Aurora"] = battle:add_unit("HeroMedic", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[3] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Alchemist"] = battle:add_unit("HeroAlchemist", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[4] + -50,
      -5
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  }),
  ["Supernova"] = battle:add_unit("HeroSupernova", {
    position = {
      ({
        0,
        -100,
        -170,
        -260,
        -360
      })[5] + -50,
      0
    },
    config = {
      hp_mod = 2.5,
      rank = 8,
      stars = 3,
      level = 80,
      skills = {
        50,
        50,
        50,
        50,
        50
      }
    }
  })
}).Archangel.model.will_cast_manual_skill = false
;({
  DarkLord = battle:add_unit("HeroDarkLord", {
    position = {2900, 0},
    is_monster = true,
    size_mod = 1.16,
    config = {
      hp_mod = 12,
      rank = 18,
      stars = 5,
      level = 80,
      skills = {
        40,
        40,
        40,
        40,
        40
      }
    }
  }),
  ["skeleton1"] = battle:add_unit("MonsSkeletBowman", {
    position = {
      2680 + ({
        0,
        150,
        260,
        185,
        350
      })[2],
      5
    },
    is_monster = true,
    config = {
      hp_mod = 1,
      rank = 15,
      stars = 0,
      level = 80,
      skills = {
        40,
        40,
        40,
        40,
        40
      }
    }
  }),
  ["skeleton2"] = battle:add_unit("MonsSkeletBowman", {
    position = {
      2680 + ({
        0,
        150,
        260,
        185,
        350
      })[3],
      0
    },
    is_monster = true,
    config = {
      hp_mod = 1,
      rank = 15,
      stars = 0,
      level = 80,
      skills = {
        40,
        40,
        40,
        40,
        40
      }
    }
  }),
  ["Biara"] = battle:add_unit("HeroBiara", {
    position = {
      2680 + ({
        0,
        150,
        260,
        185,
        350
      })[4],
      -5
    },
    is_monster = true,
    config = {
      hp_mod = 0.9,
      rank = 15,
      stars = 0,
      level = 80,
      skills = {
        40,
        40,
        40,
        40,
        40
      }
    }
  }),
  ["Harpy"] = battle:add_unit("HeroHarpy", {
    position = {
      2680 + ({
        0,
        150,
        260,
        185,
        350
      })[5],
      0
    },
    is_monster = true,
    config = {
      hp_mod = 0.4,
      rank = 15,
      stars = 0,
      level = 80,
      skills = {
        0,
        0,
        40,
        40,
        40
      }
    }
  }),
  ["Dragon"] = battle:add_unit("BossDragonTutor", {
    position = {3000, 0},
    is_monster = true,
    config = {
      hp_mod = 1.95,
      rank = 15,
      stars = 1,
      level = 81,
      skills = {
        10,
        10,
        10,
        10,
        10
      }
    }
  })
}).DarkLord.model.will_cast_manual_skill = false
