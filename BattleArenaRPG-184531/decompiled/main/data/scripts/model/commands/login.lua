local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.commands.base"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "model.constants"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "model.commands.set_pvp_arena_battle_result"
L4_1 = L4_1(L5_1)
L5_1 = L0_1.class
L6_1 = L1_1
L5_1 = L5_1(L6_1)
L6_1 = {}
L7_1 = {}
L7_1.type = "number"
L6_1.tz = L7_1
L7_1 = {}
L7_1.type = "string"
L6_1.region = L7_1
L7_1 = {}
L7_1.type = "string"
L7_1.optional = true
L6_1.locale = L7_1
L5_1.arguments_def = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L5_1.baseclass
  L2_2 = L2_2._init
  L3_2 = A0_2
  L4_2 = "login"
  L5_2 = A1_2 or L5_2
  if not A1_2 then
    L5_2 = {}
  end
  L2_2(L3_2, L4_2, L5_2)
end

L5_1._init = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  A0_2.rewards = L2_2
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.init_tests
  L4_2 = A1_2
  L5_2 = false
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L2_1
  L3_2 = L2_2
  L2_2 = L2_2.apply_tests
  L4_2 = A1_2.data_storage
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.try_change_tz
  L4_2 = A0_2.args
  L4_2 = L4_2.tz
  L5_2 = A1_2.exec_time
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.try_change_region
  L4_2 = A0_2.args
  L4_2 = L4_2.region
  L5_2 = A1_2.exec_time
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.set_skin_path
  L4_2 = A1_2
  L5_2 = nil
  L2_2(L3_2, L4_2, L5_2)
  L3_2 = A0_2
  L2_2 = A0_2.cleanup_old_data
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = L4_1.process_login
  L3_2 = A1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.actions
  L3_2 = L2_2
  L2_2 = L2_2.process_login
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.inbox
  L3_2 = L2_2
  L2_2 = L2_2.process_login
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.ds
  L2_2 = L2_2.user
  L3_2 = L2_2
  L2_2 = L2_2.process_guild_recruitment
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L4_2 = A0_2
    L3_2 = A0_2.emmit_stat_event
    L5_2 = "gain_mail"
    L6_2 = {}
    L6_2.mechanics = "alliance_join_mail"
    L6_2.k2 = L2_2
    L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.bonus_cards
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.pair_chests
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A1_2.exec_time
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = pairs
  L4_2 = A1_2.ds
  L4_2 = L4_2.donate
  L3_2, L4_2, L5_2 = L3_2(L4_2)
  for L6_2, L7_2 in L3_2, L4_2, L5_2 do
    L9_2 = L7_2
    L8_2 = L7_2.process_login
    L10_2 = A1_2
    L8_2(L9_2, L10_2)
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.newbie_subscriptions
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.newbie_alternate_subscriptions
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.user
  L3_2 = L3_2.team
  L3_2 = L3_2.level
  if 2 < L3_2 then
    L3_2 = A1_2.ds
    L3_2 = L3_2.user
    L3_2 = L3_2.tutorial
    L3_2 = L3_2.intro
    if L3_2 < 100 then
      L3_2 = L2_1.settings
      L3_2 = L3_2.isometric_tutorial
      if L3_2 == 0 then
        L3_2 = A1_2.ds
        L3_2 = L3_2.user
        L3_2 = L3_2.tutorial
        L3_2.intro = 100
      end
    end
  end
  L3_2 = A1_2.ds
  L3_2 = L3_2.inventory
  L4_2 = L3_2
  L3_2 = L3_2.fix_relics
  L3_2(L4_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.season_battle
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2.exec_time
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.quantum_converter
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.dungeon
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.quests_lines
  L4_2 = L3_2
  L3_2 = L3_2.fix_quests
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.waterfall_offer
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.guild_battle_pass
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.assignments
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.bastion
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.equality_arena
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.titans_pve
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.trophy_road
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L3_2 = A1_2.ds
  L3_2 = L3_2.titans_arena
  L4_2 = L3_2
  L3_2 = L3_2.process_login
  L5_2 = A1_2
  L6_2 = A0_2
  L3_2(L4_2, L5_2, L6_2)
  L4_2 = A0_2
  L3_2 = A0_2.check_add_appearances
  L5_2 = A1_2
  L3_2(L4_2, L5_2)
end

L5_1.execute_impl = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = pairs
  L3_2 = L2_1.units_additional_appearance
  L3_2 = L3_2.by_unit_id
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = L2_1.units
    L7_2 = L7_2.by_id
    L7_2 = L7_2[L5_2]
    if L7_2 then
      L8_2 = L2_1
      L9_2 = L8_2
      L8_2 = L8_2.is_hero_disabled
      L10_2 = L7_2
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = L7_2.unit_type
        L9_2 = L3_1.unit_type
        L9_2 = L9_2.hero
        if L8_2 == L9_2 then
          L8_2 = A1_2.ds
          L8_2 = L8_2.heroes
          L8_2 = L8_2[L5_2]
          L10_2 = L8_2
          L9_2 = L8_2.is_unlocked
          L9_2 = L9_2(L10_2)
          if L9_2 then
            L9_2 = A1_2.ds
            L9_2 = L9_2.inventory
            L10_2 = L9_2
            L9_2 = L9_2.add_avatar
            L11_2 = L2_1
            L12_2 = L11_2
            L11_2 = L11_2.get_unit_icon
            L13_2 = L5_2
            L14_2 = A1_2.exec_time
            L11_2, L12_2, L13_2, L14_2 = L11_2(L12_2, L13_2, L14_2)
            L9_2(L10_2, L11_2, L12_2, L13_2, L14_2)
          end
        end
      end
    end
  end
end

L5_1.check_add_appearances = L6_1

function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "hammer"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "hammer_rewards"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "hammer_quests"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "hammer_offers"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "actions"
  L5_2 = "hammer_event"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "mine"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "shop_mine_event"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "mine_event_road"
  L2_2(L3_2, L4_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "actions"
  L5_2 = "mine_event"
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = A1_2.data_storage
  L3_2 = L2_2
  L2_2 = L2_2.remove_key
  L4_2 = "actions"
  L5_2 = "choice_skin_pack"
  L2_2(L3_2, L4_2, L5_2)
end

L5_1.cleanup_old_data = L6_1
return L5_1
