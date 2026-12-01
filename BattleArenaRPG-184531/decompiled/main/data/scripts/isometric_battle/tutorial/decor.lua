local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1
L0_1 = require
L1_1 = "utils.common"
L0_1 = L0_1(L1_1)
L1_1 = require
L2_1 = "model.isometric_battle.engine"
L1_1 = L1_1(L2_1)
L2_1 = require
L3_1 = "model.defs"
L2_1 = L2_1(L3_1)
L3_1 = require
L4_1 = "isometric_battle.map_decor"
L3_1 = L3_1(L4_1)
L4_1 = require
L5_1 = "isometric_battle.tutorial.map_hover_decor"
L4_1 = L4_1(L5_1)
L5_1 = require
L6_1 = "isometric_battle.tutorial.chest"
L5_1 = L5_1(L6_1)
L6_1 = require
L7_1 = "isometric_battle.tutorial.equipment_chest"
L6_1 = L6_1(L7_1)
L7_1 = require
L8_1 = "isometric_battle.decor"
L7_1 = L7_1(L8_1)
L8_1 = require
L9_1 = "isometric_battle.tutorial.decor_unit"
L8_1 = L8_1(L9_1)
L9_1 = require
L10_1 = "isometric_battle.tutorial.collectable"
L9_1 = L9_1(L10_1)
L10_1 = require
L11_1 = "isometric_battle.tutorial.task_point"
L10_1 = L10_1(L11_1)
L11_1 = require
L12_1 = "battle.resources_loader"
L11_1 = L11_1(L12_1)
L12_1 = require
L13_1 = "ui.utils"
L12_1 = L12_1(L13_1)
L13_1 = L0_1.class
L14_1 = L7_1
L13_1 = L13_1(L14_1)
L14_1 = "gamedata/art/isometric_tutorial/isometric/"
L15_1 = "/images/animations/isometric_tutorial_"
L16_1 = "gamedata/art/isometric_tutorial/"
L17_1 = {}
L18_1 = {}
L19_1 = {}
L20_1 = 121
L21_1 = 715
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_1.nxi"
L18_1.back = true
L18_1.floor = true
L19_1 = {}
L20_1 = {}
L20_1.name = "pond_1"
L21_1 = {}
L22_1 = 226
L23_1 = 62
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.origin = L21_1
L21_1 = {}
L22_1 = 5
L23_1 = 5
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.position = L21_1
L21_1 = {}
L21_1.name = "pond_2"
L22_1 = {}
L23_1 = 54
L24_1 = 27
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.origin = L22_1
L22_1 = {}
L23_1 = 14
L24_1 = 2
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.position = L22_1
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.animations = L19_1
L17_1.big_island_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 276
L21_1 = 796
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_2.nxi"
L18_1.back = true
L18_1.floor = true
L19_1 = {}
L20_1 = {}
L20_1.name = "lake"
L21_1 = {}
L22_1 = 485
L23_1 = 32
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.origin = L21_1
L21_1 = {}
L22_1 = 14
L23_1 = -10
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.position = L21_1
L19_1[1] = L20_1
L18_1.animations = L19_1
L17_1.big_island_2 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 381
L21_1 = 522
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_3.nxi"
L18_1.back = true
L18_1.floor = true
L19_1 = {}
L20_1 = {}
L20_1.name = "house_water"
L21_1 = {}
L22_1 = 20
L23_1 = 54
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.origin = L21_1
L21_1 = {}
L22_1 = 14
L23_1 = 1
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.position = L21_1
L19_1[1] = L20_1
L18_1.animations = L19_1
L18_1.delay_art = "island_top_3"
L19_1 = {}
L20_1 = 2455
L21_1 = 2329
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_size = L19_1
L19_1 = {}
L20_1 = 370
L21_1 = 525
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_pos = L19_1
L17_1.big_island_3 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 52
L21_1 = 616
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_4.nxi"
L18_1.back = true
L18_1.floor = true
L18_1.delay_art = "island_top_4"
L19_1 = {}
L20_1 = 1867
L21_1 = 2401
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_size = L19_1
L19_1 = {}
L20_1 = 56
L21_1 = 612
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_pos = L19_1
L19_1 = {}
L20_1 = {}
L20_1.name = "big_light"
L21_1 = {}
L22_1 = 0
L23_1 = 0
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.origin = L21_1
L21_1 = {}
L22_1 = 15
L23_1 = 10
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.position = L21_1
L20_1.scale = 0.75
L19_1[1] = L20_1
L18_1.animations = L19_1
L17_1.big_island_4 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 351
L21_1 = 944
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_4_back.nxi"
L18_1.back = true
L18_1.floor = true
L17_1.big_island_4_back = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 170
L21_1 = 745
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_5.nxi"
L18_1.back = true
L18_1.floor = true
L18_1.delay_art = "island_top_5"
L19_1 = {}
L20_1 = 1924
L21_1 = 2397
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_size = L19_1
L19_1 = {}
L20_1 = 180
L21_1 = 720
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_pos = L19_1
L17_1.big_island_5 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 0
L21_1 = 600
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_6.nxi"
L18_1.back = true
L18_1.floor = true
L18_1.delay_art = "island_top_6"
L19_1 = {}
L20_1 = 1903
L21_1 = 2502
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_size = L19_1
L19_1 = {}
L20_1 = 0
L21_1 = 600
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_pos = L19_1
L17_1.big_island_6 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 945
L21_1 = 1677
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "big_island_7.nxi"
L18_1.back = true
L18_1.floor = true
L19_1 = {}
L20_1 = {}
L20_1.name = "waterfall"
L21_1 = {}
L22_1 = 103
L23_1 = 90
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.origin = L21_1
L21_1 = {}
L22_1 = 13
L23_1 = 8
L21_1[1] = L22_1
L21_1[2] = L23_1
L20_1.position = L21_1
L21_1 = {}
L21_1.name = "castle"
L22_1 = {}
L23_1 = -10
L24_1 = -15
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.origin = L22_1
L22_1 = {}
L23_1 = 20
L24_1 = 4
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.position = L22_1
L22_1 = {}
L23_1 = 0
L24_1 = -2000
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.order_size = L22_1
L21_1.scale = 1.2
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.animations = L19_1
L18_1.delay_art = "island_top_7"
L19_1 = {}
L20_1 = 3538
L21_1 = 3524
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_size = L19_1
L19_1 = {}
L20_1 = 950
L21_1 = 1640
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.delay_art_pos = L19_1
L17_1.big_island_7 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 250
L21_1 = 1438
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_company.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -7001
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.decor_company = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 273
L21_1 = 1442
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_company_dmg.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -7000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.decor_company_dmg = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = -336
L21_1 = 224
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_company_door.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -7000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.decor_company_door = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 220
L21_1 = 180
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_company_floor.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -8000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.decor_company_floor = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 0
L21_1 = 0
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "floor_block.nxi"
L17_1.floor_block = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 0
L21_1 = 0
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "floor_lock.nxi"
L17_1.floor_lock = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 0
L21_1 = 0
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "floor_temp_lock.nxi"
L17_1.floor_temp_lock = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 75
L21_1 = 441
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "bridge.nxi"
L18_1.floor = true
L17_1.bridge = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 86
L21_1 = 417
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "bridge_wall.nxi"
L17_1.bridge_wall = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 100
L21_1 = 213
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "bridge_column.nxi"
L17_1.bridge_column = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 42
L21_1 = 188
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "bridge_column_2.nxi"
L17_1.bridge_column_2 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 333
L21_1 = 58
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "bridge_front.nxi"
L17_1.bridge_front = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 300
L21_1 = 0
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_1.nxi"
L19_1 = {}
L20_1 = 599
L21_1 = 500
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.hut_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 170
L21_1 = 374
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_2.nxi"
L17_1.hut_2 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 170
L21_1 = 116
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_2_shadow.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -800
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.hut_2_shadow = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 68
L21_1 = 470
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_3.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -4000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.hut_3 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = -70
L21_1 = -8
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_4.nxi"
L17_1.hut_4 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = -66
L21_1 = -10
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_5.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -9000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.hut_5 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = -90
L21_1 = 16
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_6.nxi"
L17_1.hut_6 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = -8
L21_1 = -10
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "hut_7.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -9000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.hut_7 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 60
L21_1 = 196
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "statue_1.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -4000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.statue_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = -62
L21_1 = -170
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "flag.nxi"
L17_1.flag = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 30
L21_1 = 17
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "trolley.nxi"
L17_1.trolley = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = -20
L21_1 = 60
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "windmill.nxi"
L17_1.windmill = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 656
L21_1 = 210
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "battle_tower.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = -9000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.battle_tower = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 34
L21_1 = 112
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "fence_1.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = 500
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.fence_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 60
L21_1 = 90
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "fence_2.nxi"
L19_1 = {}
L20_1 = 0
L21_1 = 500
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.fence_2 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 336
L21_1 = 238
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_fence.nxi"
L17_1.decor_fence = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 17
L21_1 = 166
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_cart.nxi"
L17_1.decor_cart = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 140
L21_1 = 306
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_pointer.nxi"
L17_1.decor_pointer = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 5
L21_1 = 104
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "island_2_decor_1.nxi"
L17_1.island_2_decor_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 180
L21_1 = 136
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "island_3_decor_1.nxi"
L17_1.island_3_decor_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 69
L21_1 = 247
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "island_4_decor_1.nxi"
L17_1.island_4_decor_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 92
L21_1 = 122
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_bush_1.nxi"
L17_1.decor_bush_1 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 190
L21_1 = 270
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_bush_2.nxi"
L17_1.decor_bush_2 = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 60
L21_1 = 82
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_destroyed_barrel.nxi"
L17_1.decor_destroyed_barrel = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 62
L21_1 = 93
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_destroyed_box.nxi"
L17_1.decor_destroyed_box = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 70
L21_1 = 70
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L18_1.visual_art = "decor_sac.nxi"
L17_1.decor_sac = L18_1
L18_1 = {}
L19_1 = {}
L20_1 = 45
L21_1 = 25
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.origin = L19_1
L19_1 = "decor_fragme.nxi"
L18_1.visual_art = L19_1
L19_1 = {}
L20_1 = 0
L21_1 = -1000
L19_1[1] = L20_1
L19_1[2] = L21_1
L18_1.order_size = L19_1
L17_1.decor_fragme = L18_1
L18_1 = "wheel"
L19_1 = {}
L20_1 = {}
L21_1 = 60
L22_1 = 47
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.origin = L20_1
L20_1 = "wheel.nxi"
L19_1.visual_art = L20_1
L17_1[L18_1] = L19_1
L18_1 = "grass_2"
L19_1 = {}
L20_1 = {}
L21_1 = 145
L22_1 = 75
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.origin = L20_1
L20_1 = "grass_2.nxi"
L19_1.visual_art = L20_1
L20_1 = {}
L21_1 = 0
L22_1 = -1000
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.order_size = L20_1
L17_1[L18_1] = L19_1
L18_1 = "grass_3"
L19_1 = {}
L20_1 = {}
L21_1 = 145
L22_1 = 85
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.origin = L20_1
L20_1 = "grass_3.nxi"
L19_1.visual_art = L20_1
L20_1 = {}
L21_1 = 0
L22_1 = -1000
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.order_size = L20_1
L17_1[L18_1] = L19_1
L18_1 = "grass_4"
L19_1 = {}
L20_1 = {}
L21_1 = 74
L22_1 = 45
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.origin = L20_1
L20_1 = "grass_4.nxi"
L19_1.visual_art = L20_1
L20_1 = {}
L21_1 = 0
L22_1 = -1000
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.order_size = L20_1
L17_1[L18_1] = L19_1
L18_1 = "grass_5"
L19_1 = {}
L20_1 = {}
L21_1 = 145
L22_1 = 85
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.origin = L20_1
L20_1 = "grass_5.nxi"
L19_1.visual_art = L20_1
L20_1 = {}
L21_1 = 0
L22_1 = -3000
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.order_size = L20_1
L17_1[L18_1] = L19_1
L18_1 = "mob_111"
L19_1 = {}
L20_1 = {}
L21_1 = 0
L22_1 = 0
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.origin = L20_1
L20_1 = ""
L19_1.visual_art = L20_1
L20_1 = "is_unit"
L21_1 = true
L19_1[L20_1] = L21_1
L20_1 = {}
L21_1 = {}
L22_1 = "MonsOrcFighter"
L21_1.name = L22_1
L22_1 = {}
L23_1 = 0
L24_1 = 0
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.origin = L22_1
L22_1 = {}
L23_1 = 1
L24_1 = 1
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.position = L22_1
L20_1[1] = L21_1
L19_1.animations = L20_1
L17_1[L18_1] = L19_1
L18_1 = "mob_112"
L19_1 = {}
L20_1 = {}
L21_1 = 0
L22_1 = 0
L20_1[1] = L21_1
L20_1[2] = L22_1
L19_1.origin = L20_1
L20_1 = ""
L19_1.visual_art = L20_1
L20_1 = "is_unit"
L21_1 = true
L19_1[L20_1] = L21_1
L20_1 = {}
L21_1 = {}
L22_1 = "MonsOrcBowman"
L21_1.name = L22_1
L22_1 = {}
L23_1 = 0
L24_1 = 0
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.origin = L22_1
L22_1 = {}
L23_1 = 1
L24_1 = 1
L22_1[1] = L23_1
L22_1[2] = L24_1
L21_1.position = L22_1
L20_1[1] = L21_1
L19_1.animations = L20_1
L17_1[L18_1] = L19_1
L18_1 = {}
L19_1 = true
L18_1.castle = L19_1
L19_1 = true
L18_1.big_light = L19_1
L19_1 = {}
L20_1 = true
L19_1.battle_tower = L20_1
L20_1 = "tile_size"
L20_1 = L1_1[L20_1]
L21_1 = 64
L20_1 = L20_1 / L21_1
L21_1 = "_init"

function L22_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L13_1.baseclass
  L1_2 = L1_2._init
  L2_2 = A0_2
  L3_2 = ...
  L1_2(L2_2, L3_2)
  L1_2 = A0_2._battle
  L1_2 = L1_2.grid_scene
  A0_2.grid_scene = L1_2
  L1_2 = {}
  A0_2._cache_anim = L1_2
  L1_2 = {}
  A0_2._cache_decor = L1_2
end

L13_1[L21_1] = L22_1
L21_1 = "get_map_config"

function L22_1(A0_2)
  local L1_2
  L1_2 = L2_1.isometric_tutorial_map_config
  return L1_2
end

L13_1[L21_1] = L22_1
L21_1 = "load"

function L22_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2
  L1_2 = A0_2._loaded_delayed
  if not L1_2 then
    L1_2 = {}
    A0_2._loaded_delayed = L1_2
    L2_2 = A0_2
    L1_2 = A0_2.preload_resources
    L4_2 = A0_2
    L3_2 = A0_2.get_preload_resources_config
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2 = L3_2(L4_2)
    L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2, L27_2, L28_2, L29_2, L30_2, L31_2, L32_2, L33_2, L34_2, L35_2, L36_2, L37_2, L38_2, L39_2, L40_2, L41_2, L42_2, L43_2)
    L1_2 = pairs
    L2_2 = L17_1
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L6_2 = L5_2.visual_art
      if L6_2 ~= "" then
        L6_2 = A0_2._loaded_delayed
        L7_2 = application
        L7_2 = L7_2.resources
        L8_2 = L7_2
        L7_2 = L7_2.GetDelayedImage
        L9_2 = L14_1
        L10_2 = L5_2.visual_art
        L9_2 = L9_2 .. L10_2
        L7_2 = L7_2(L8_2, L9_2)
        L6_2[L4_2] = L7_2
      end
    end
  end
  L1_2 = A0_2.isomertic_sprites
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.isomertic_sprites
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.RemoveFromScene
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.Clear
      L6_2(L7_2)
    end
  end
  L1_2 = A0_2.grid_sprites
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2.grid_sprites
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.RemoveFromScene
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.Clear
      L6_2(L7_2)
    end
  end
  L1_2 = A0_2._top_delay_sprites
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2._top_delay_sprites
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.RemoveFromScene
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.Clear
      L6_2(L7_2)
    end
  end
  L1_2 = A0_2._mobs
  if L1_2 then
    L1_2 = pairs
    L2_2 = A0_2._mobs
    L1_2, L2_2, L3_2 = L1_2(L2_2)
    for L4_2, L5_2 in L1_2, L2_2, L3_2 do
      L7_2 = L5_2
      L6_2 = L5_2.RemoveFromScene
      L6_2(L7_2)
      L7_2 = L5_2
      L6_2 = L5_2.Clear
      L6_2(L7_2)
    end
  end
  L1_2 = {}
  A0_2.isomertic_sprites = L1_2
  L1_2 = {}
  A0_2.grid_sprites = L1_2
  L1_2 = {}
  A0_2._top_delay_sprites = L1_2
  L1_2 = {}
  A0_2._mobs = L1_2
  L1_2 = A0_2.model
  L1_2 = L1_2.stage_rect
  L1_2 = L1_2.minY
  L1_2 = L1_2 - 3000
  L2_2 = 1
  L3_2 = {}
  L4_2 = {}
  L4_2.name = "bridge"
  L5_2 = {}
  L6_2 = 1
  L7_2 = -1
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L4_2.position = L5_2
  L4_2.back = true
  L5_2 = {}
  L5_2.name = "bridge_wall"
  L6_2 = {}
  L7_2 = 2
  L8_2 = 4
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L5_2.position = L6_2
  L6_2 = {}
  L6_2.name = "bridge_column"
  L7_2 = {}
  L8_2 = 1
  L9_2 = 4
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L6_2.position = L7_2
  L7_2 = {}
  L7_2.name = "bridge_column_2"
  L8_2 = {}
  L9_2 = 9
  L10_2 = -1
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L7_2.position = L8_2
  L8_2 = {}
  L8_2.name = "bridge_front"
  L9_2 = {}
  L10_2 = 6
  L11_2 = -2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L8_2.position = L9_2
  L8_2.middle = true
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L13_1.bridge_decors = L3_2
  L4_2 = Sandbox
  L4_2 = L4_2.Container
  L4_2 = L4_2()
  L6_2 = L4_2
  L5_2 = L4_2.GetTransformModificator
  L5_2 = L5_2(L6_2)
  A0_2.background_containers_tr = L5_2
  L5_2 = L1_2 + L1_2
  L4_2.Order = L5_2
  L5_2 = A0_2.scene
  L6_2 = L5_2
  L5_2 = L5_2.AddObject
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.get_map_config
  L5_2 = L5_2(L6_2)
  L6_2 = L5_2.by_id_sorted
  if L6_2 then
    L7_2 = #L6_2
    if L7_2 ~= 0 then
      goto lbl_154
    end
  end
  do return end
  ::lbl_154::
  L7_2 = ipairs
  L8_2 = L6_2
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = A0_2.model
    L12_2 = L12_2.map_positions
    L12_2 = L12_2[L10_2]
    L13_2 = L11_2.decor
    if L13_2 then
      L13_2 = ipairs
      L14_2 = L11_2.decor
      L14_2 = L14_2.by_id_sorted
      L13_2, L14_2, L15_2 = L13_2(L14_2)
      for L16_2, L17_2 in L13_2, L14_2, L15_2 do
        L18_2 = L17_2.name
        L18_2 = L17_1[L18_2]
        if L18_2 then
          L19_2 = L0_1.merge
          L20_2 = L17_2
          L19_2 = L19_2(L20_2)
          L20_2 = L20_1
          L19_2.scale = L20_2
          L20_2 = L18_2.back
          if L20_2 then
            L20_2 = L11_2.bridge_down
            if L20_2 then
              L1_2 = L1_2 + 100
            else
              L1_2 = L1_2 - 100
            end
            L19_2.order = L1_2
          end
          L20_2 = {}
          L21_2 = L12_2[1]
          L22_2 = L17_2.position
          L22_2 = L22_2[1]
          L21_2 = L21_2 + L22_2
          L20_2[1] = L21_2
          L21_2 = L12_2[2]
          L22_2 = L17_2.position
          L22_2 = L22_2[2]
          L21_2 = L21_2 + L22_2
          L20_2[2] = L21_2
          L19_2.center_position = L20_2
          L21_2 = A0_2._loaded_delayed
          L22_2 = L17_2.name
          L21_2 = L21_2[L22_2]
          L19_2.img = L21_2
          L21_2 = L18_2.origin
          L19_2.origin = L21_2
          L21_2 = L18_2.order_size
          if L21_2 then
            L21_2 = L1_1.grid_to_iso
            L22_2 = L20_2[1]
            L23_2 = L20_2[2]
            L21_2 = L21_2(L22_2, L23_2)
            L22_2 = L21_2[2]
            L23_2 = L18_2.order_size
            L23_2 = L23_2[2]
            L23_2 = L23_2 * 0.5
            L22_2 = L22_2 + L23_2
            L19_2.order = L22_2
          end
          L21_2 = L19_2.img
          if L21_2 then
            L22_2 = A0_2
            L21_2 = A0_2.add_decor
            L23_2 = A0_2.scene
            L24_2 = L19_2
            L21_2 = L21_2(L22_2, L23_2, L24_2)
            if L21_2 then
              goto lbl_229
            end
          end
          L21_2 = nil
          ::lbl_229::
          L22_2 = L17_2.name
          L22_2 = L19_1[L22_2]
          if L22_2 then
            L22_2 = A0_2._cache_decor
            L23_2 = L17_2.name
            L24_2 = {}
            L24_2.cont = L21_2
            L25_2 = L19_2.img
            L24_2.image = L25_2
            L22_2[L23_2] = L24_2
          end
          L22_2 = L18_2.animations
          if L22_2 then
            L22_2 = ipairs
            L23_2 = L18_2.animations
            L22_2, L23_2, L24_2 = L22_2(L23_2)
            for L25_2, L26_2 in L22_2, L23_2, L24_2 do
              L27_2 = L1_1.grid_to_iso
              L28_2 = L12_2[1]
              L29_2 = L26_2.position
              L29_2 = L29_2[1]
              L28_2 = L28_2 + L29_2
              L29_2 = L12_2[2]
              L30_2 = L26_2.position
              L30_2 = L30_2[2]
              L29_2 = L29_2 + L30_2
              L27_2 = L27_2(L28_2, L29_2)
              L28_2 = {}
              L29_2 = L15_1
              L30_2 = L26_2.name
              L31_2 = ".nxa"
              L29_2 = L29_2 .. L30_2 .. L31_2
              L28_2.skelet = L29_2
              L29_2 = L20_1
              L30_2 = L26_2.scale
              if not L30_2 then
                L30_2 = 1
              end
              L29_2 = L29_2 * L30_2
              L28_2.scale = L29_2
              L28_2.position = L27_2
              L29_2 = L26_2.origin
              L28_2.origin = L29_2
              L29_2 = L18_2.is_unit
              if L29_2 then
                L29_2 = L26_2.name
                L28_2.skelet = L29_2
                L29_2 = L2_1
                L30_2 = L29_2
                L29_2 = L29_2.get_animations_info
                L31_2 = L26_2.name
                L29_2 = L29_2(L30_2, L31_2)
                if L29_2 then
                  L30_2 = L28_2.scale
                  L31_2 = L29_2.scale
                  L30_2 = L30_2 * L31_2
                  L30_2 = L30_2 * 1.6
                  L28_2.scale = L30_2
                end
                L30_2 = L17_2.position
                L31_2 = L1_1.grid_to_iso
                L32_2 = L12_2[1]
                L33_2 = L30_2[1]
                L32_2 = L32_2 + L33_2
                L33_2 = L12_2[2]
                L34_2 = L30_2[2]
                L33_2 = L33_2 + L34_2
                L31_2 = L31_2(L32_2, L33_2)
                L27_2 = L31_2
                L28_2.position = L27_2
              end
              L29_2 = L8_1
              L30_2 = L28_2
              L29_2 = L29_2(L30_2)
              L31_2 = L29_2
              L30_2 = L29_2.put_to_battle
              L32_2 = A0_2._battle
              L30_2(L31_2, L32_2)
              L31_2 = L29_2
              L30_2 = L29_2.set_pos
              L32_2 = L27_2
              L30_2(L31_2, L32_2)
              L30_2 = L26_2.order_size
              if L30_2 then
                L30_2 = L29_2.root
                L31_2 = L26_2.order_size
                L31_2 = L31_2[2]
                L30_2.Order = L31_2
              else
                L30_2 = L29_2.root
                L31_2 = L27_2[2]
                L30_2.Order = L31_2
              end
              L30_2 = L26_2.name
              L30_2 = L18_1[L30_2]
              if L30_2 then
                L30_2 = A0_2._cache_anim
                L31_2 = L26_2.name
                L30_2[L31_2] = L29_2
              end
              L30_2 = A0_2._battle
              L31_2 = L30_2
              L30_2 = L30_2.add_animation_entity
              L32_2 = L29_2
              L30_2(L31_2, L32_2)
              L30_2 = L18_2.is_unit
              if L30_2 then
                L30_2 = A0_2._mobs
                L30_2 = L30_2[L10_2]
                if not L30_2 then
                  L30_2 = A0_2._mobs
                  L31_2 = {}
                  L30_2[L10_2] = L31_2
                end
                L30_2 = table
                L30_2 = L30_2.insert
                L31_2 = A0_2._mobs
                L31_2 = L31_2[L10_2]
                L32_2 = L29_2
                L30_2(L31_2, L32_2)
              end
            end
          end
          L22_2 = L18_2.delay_art
          if L22_2 and L21_2 then
            L22_2 = images
            L22_2 = L22_2.isometric_tutorial
            L23_2 = L18_2.delay_art
            L22_2 = L22_2[L23_2]
            L24_2 = L22_2
            L23_2 = L22_2.Clone
            L23_2 = L23_2(L24_2)
            L25_2 = L23_2
            L24_2 = L23_2.SetSize
            L26_2 = L18_2.delay_art_size
            L26_2 = L26_2[1]
            L27_2 = L18_2.delay_art_size
            L27_2 = L27_2[2]
            L24_2(L25_2, L26_2, L27_2)
            L24_2 = L0_1.new
            L25_2 = {}
            L26_2 = Sandbox
            L26_2 = L26_2.Sprite
            L26_2 = L26_2()
            L25_2.Image = L23_2
            L27_2 = {}
            L28_2 = L18_2.delay_art_pos
            L28_2 = L28_2[1]
            L28_2 = -L28_2
            L29_2 = L18_2.delay_art_pos
            L29_2 = L29_2[2]
            L29_2 = -L29_2
            L27_2[1] = L28_2
            L27_2[2] = L29_2
            L25_2.Pos = L27_2
            L25_2[1] = L26_2
            L24_2 = L24_2(L25_2)
            L25_2 = L12_1.create_delayed_container
            L26_2 = {}
            L27_2 = {}
            L28_2 = 0
            L29_2 = 0
            L27_2[1] = L28_2
            L27_2[2] = L29_2
            L26_2.pos = L27_2
            L26_2.scale = 0.5
            L25_2 = L25_2(L26_2)
            L27_2 = L25_2
            L26_2 = L25_2.AddObject
            L28_2 = L24_2
            L26_2(L27_2, L28_2)
            L27_2 = L21_2
            L26_2 = L21_2.AddObject
            L28_2 = L25_2
            L26_2(L27_2, L28_2)
            L26_2 = A0_2._top_delay_sprites
            L27_2 = L17_2.name
            L26_2[L27_2] = L25_2
          end
          L22_2 = L18_2.floor
          if L22_2 then
            L22_2 = ipairs
            L23_2 = L11_2.map_elements
            L23_2 = L23_2.by_id_sorted
            if not L23_2 then
              L23_2 = {}
            end
            L22_2, L23_2, L24_2 = L22_2(L23_2)
            for L25_2, L26_2 in L22_2, L23_2, L24_2 do
              L27_2 = L26_2.type
              if L27_2 == "floor" then
                L27_2 = L11_2.map_elements
                if not L27_2 then
                  L27_2 = {}
                end
                L28_2 = {}
                L29_2 = ipairs
                L30_2 = L27_2.by_id_sorted
                if not L30_2 then
                  L30_2 = {}
                end
                L29_2, L30_2, L31_2 = L29_2(L30_2)
                for L32_2, L33_2 in L29_2, L30_2, L31_2 do
                  L34_2 = L33_2.type
                  if L34_2 == "block" then
                    L34_2 = L33_2.position
                    L34_2 = L34_2[1]
                    L35_2 = L33_2.position
                    L35_2 = L35_2[1]
                    L36_2 = L33_2.size
                    L36_2 = L36_2[1]
                    L35_2 = L35_2 + L36_2
                    L35_2 = L35_2 - 1
                    L36_2 = 1
                    for L37_2 = L34_2, L35_2, L36_2 do
                      L38_2 = L28_2[L37_2]
                      if not L38_2 then
                        L38_2 = {}
                        L28_2[L37_2] = L38_2
                      end
                      L38_2 = L33_2.position
                      L38_2 = L38_2[2]
                      L39_2 = L33_2.position
                      L39_2 = L39_2[2]
                      L40_2 = L33_2.size
                      L40_2 = L40_2[2]
                      L39_2 = L39_2 + L40_2
                      L39_2 = L39_2 - 1
                      L40_2 = 1
                      for L41_2 = L38_2, L39_2, L40_2 do
                        L42_2 = L28_2[L37_2]
                        L42_2[L41_2] = true
                      end
                    end
                  end
                end
                L29_2 = {}
                L30_2 = L20_1
                L29_2.scale = L30_2
                L30_2 = L17_1.floor_block
                L31_2 = L30_2.origin
                L29_2.origin = L31_2
                L31_2 = A0_2._loaded_delayed
                L31_2 = L31_2.floor_block
                L29_2.img = L31_2
                L31_2 = L19_2.order
                if L31_2 then
                  L31_2 = L19_2.order
                  L31_2 = L31_2 + 1
                  if L31_2 then
                    goto lbl_478
                  end
                end
                L31_2 = nil
                ::lbl_478::
                L29_2.order = L31_2
                L31_2 = 1
                L32_2 = L26_2.size
                L32_2 = L32_2[1]
                L33_2 = 1
                for L34_2 = L31_2, L32_2, L33_2 do
                  L35_2 = 1
                  L36_2 = L26_2.size
                  L36_2 = L36_2[2]
                  L37_2 = 1
                  for L38_2 = L35_2, L36_2, L37_2 do
                    L39_2 = {}
                    L40_2 = L12_2[1]
                    L40_2 = L40_2 + L34_2
                    L39_2[1] = L40_2
                    L40_2 = L12_2[2]
                    L40_2 = L40_2 + L38_2
                    L40_2 = L40_2 - 1
                    L39_2[2] = L40_2
                    L29_2.center_position = L39_2
                    L40_2 = L28_2[L34_2]
                    if L40_2 then
                      L40_2 = L28_2[L34_2]
                      L40_2 = L40_2[L38_2]
                      if L40_2 then
                        L40_2 = A0_2._loaded_delayed
                        L40_2 = L40_2.floor_lock
                        L29_2.img = L40_2
                    end
                    else
                      L40_2 = A0_2._loaded_delayed
                      L40_2 = L40_2.floor_block
                      L29_2.img = L40_2
                    end
                    L41_2 = A0_2
                    L40_2 = A0_2.add_decor
                    L42_2 = A0_2.grid_scene
                    L43_2 = L29_2
                    L40_2(L41_2, L42_2, L43_2)
                  end
                end
              end
            end
          end
        end
      end
    end
    L13_2 = A0_2.model
    L13_2 = L13_2.map_positions
    L14_2 = L10_2 - 1
    L13_2 = L13_2[L14_2]
    if L13_2 then
      L14_2 = L10_2 - 1
      if L2_2 <= L14_2 then
        L14_2 = ipairs
        L15_2 = L3_2
        L14_2, L15_2, L16_2 = L14_2(L15_2)
        for L17_2, L18_2 in L14_2, L15_2, L16_2 do
          L19_2 = L18_2.name
          L19_2 = L17_1[L19_2]
          L20_2 = nil
          L21_2 = L18_2.back
          if L21_2 then
            L21_2 = L11_2.bridge_down
            if L21_2 then
              L20_2 = L1_2 - 50
              L21_2 = L18_2.down_name
              if L21_2 then
                L21_2 = L18_2.down_name
                L21_2 = L17_1[L21_2]
                L19_2 = L21_2 or L19_2
                if not L21_2 then
                end
              end
            else
              L20_2 = L1_2 + 50
            end
          else
            L21_2 = L18_2.middle
            if L21_2 then
              L21_2 = A0_2.model
              L21_2 = L21_2.stage_rect
              L21_2 = L21_2.minY
              L20_2 = L21_2 - 1000
            end
          end
          L21_2 = {}
          L22_2 = L11_2.bridge_down
          if L22_2 then
            L22_2 = L12_2[1]
            L23_2 = L11_2.bridge_position
            L23_2 = L23_2[1]
            L22_2 = L22_2 + L23_2
            L23_2 = L1_1.tutor_bridge_size
            L23_2 = L23_2[2]
            L22_2 = L22_2 + L23_2
            L23_2 = L18_2.position
            L23_2 = L23_2[2]
            L22_2 = L22_2 - L23_2
            L22_2 = L22_2 - 1
            L21_2[1] = L22_2
            L22_2 = L12_2[2]
            L23_2 = L18_2.position
            L23_2 = L23_2[1]
            L22_2 = L22_2 - L23_2
            L22_2 = L22_2 + 1
            L21_2[2] = L22_2
          else
            L22_2 = L13_2[1]
            L23_2 = L1_1.island_size
            L22_2 = L22_2 + L23_2
            L23_2 = L18_2.position
            L23_2 = L23_2[1]
            L22_2 = L22_2 + L23_2
            L21_2[1] = L22_2
            L22_2 = L12_2[2]
            L23_2 = L11_2.bridge_position
            L23_2 = L23_2[2]
            L22_2 = L22_2 + L23_2
            L23_2 = L18_2.position
            L23_2 = L23_2[2]
            L22_2 = L22_2 + L23_2
            L21_2[2] = L22_2
          end
          L22_2 = L18_2.name
          L23_2 = {}
          L24_2 = L20_1
          L23_2.scale = L24_2
          L23_2.center_position = L21_2
          L23_2.order = L20_2
          L24_2 = L19_2.origin
          L23_2.origin = L24_2
          L24_2 = A0_2._loaded_delayed
          L24_2 = L24_2[L22_2]
          L23_2.img = L24_2
          L24_2 = L11_2.bridge_down
          if L24_2 then
            L23_2.mirror = true
          end
          L25_2 = A0_2
          L24_2 = A0_2.add_decor
          L26_2 = A0_2.scene
          L27_2 = L23_2
          L24_2(L25_2, L26_2, L27_2)
        end
      end
    end
    if L10_2 == 3 then
      L14_2 = A0_2.model
      L14_2 = L14_2.ally_battle_units
      if not L14_2 then
        L14_2 = {}
      end
      L15_2 = L14_2[3]
      if not L15_2 then
        L15_2 = {}
      end
      L16_2 = L15_2[1]
      L17_2 = {}
      L18_2 = {}
      L19_2 = 60
      L20_2 = 580
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L17_2.origin = L18_2
      L18_2 = {}
      L19_2 = 5
      L20_2 = -4
      L18_2[1] = L19_2
      L18_2[2] = L20_2
      L17_2.position = L18_2
      L18_2 = {}
      L19_2 = L12_2[1]
      L20_2 = L17_2.position
      L20_2 = L20_2[1]
      L19_2 = L19_2 + L20_2
      L18_2[1] = L19_2
      L19_2 = L12_2[2]
      L20_2 = L17_2.position
      L20_2 = L20_2[2]
      L19_2 = L19_2 + L20_2
      L18_2[2] = L19_2
      L19_2 = L1_1.grid_to_iso
      L20_2 = L18_2[1]
      L21_2 = L18_2[2]
      L19_2 = L19_2(L20_2, L21_2)
      L20_2 = {}
      L21_2 = L15_1
      L22_2 = "portal.nxa"
      L21_2 = L21_2 .. L22_2
      L20_2.skelet = L21_2
      L21_2 = L20_1
      L20_2.scale = L21_2
      L20_2.position = L19_2
      L21_2 = L17_2.origin
      L20_2.origin = L21_2
      L21_2 = L8_1
      L22_2 = L20_2
      L21_2 = L21_2(L22_2)
      L23_2 = L21_2
      L22_2 = L21_2.put_to_battle
      L24_2 = A0_2._battle
      L22_2(L23_2, L24_2)
      L23_2 = L21_2
      L22_2 = L21_2.set_pos
      L24_2 = L19_2
      L22_2(L23_2, L24_2)
      L22_2 = L21_2.root
      L23_2 = L19_2[2]
      L22_2.Order = L23_2
      L23_2 = L21_2
      L22_2 = L21_2.start_animation
      L24_2 = "Loop"
      L25_2 = true
      L22_2(L23_2, L24_2, L25_2)
      L22_2 = A0_2._battle
      L23_2 = L22_2
      L22_2 = L22_2.add_animation_entity
      L24_2 = L21_2
      L22_2(L23_2, L24_2)
      L22_2 = A0_2._battle
      L22_2.portal = L21_2
      if L16_2 then
        L22_2 = {}
        L23_2 = L15_1
        L24_2 = "portal_ray.nxa"
        L23_2 = L23_2 .. L24_2
        L22_2.skelet = L23_2
        L23_2 = L20_1
        L23_2 = L23_2 * 0.5
        L22_2.scale = L23_2
        L23_2 = L16_2.position
        L22_2.position = L23_2
        L23_2 = L8_1
        L24_2 = L22_2
        L23_2 = L23_2(L24_2)
        L25_2 = L23_2
        L24_2 = L23_2.put_to_battle
        L26_2 = A0_2._battle
        L24_2(L25_2, L26_2)
        L25_2 = L23_2
        L24_2 = L23_2.set_pos
        L26_2 = L16_2.position
        L24_2(L25_2, L26_2)
        L24_2 = L23_2.root
        L25_2 = L16_2.position
        L25_2 = L25_2[2]
        L24_2.Order = L25_2
        L24_2 = L19_2[1]
        L25_2 = L20_1
        L25_2 = 268 * L25_2
        L24_2 = L24_2 + L25_2
        L25_2 = L19_2[2]
        L26_2 = L20_1
        L26_2 = 210 * L26_2
        L25_2 = L25_2 - L26_2
        L26_2 = math
        L26_2 = L26_2.atan2
        L27_2 = L16_2.position
        L27_2 = L27_2[2]
        L27_2 = L27_2 - L25_2
        L28_2 = L16_2.position
        L28_2 = L28_2[1]
        L28_2 = L28_2 - L24_2
        L26_2 = L26_2(L27_2, L28_2)
        L27_2 = L23_2.skeleton
        L27_2 = L27_2.transform
        L27_2.Angle = L26_2
        L27_2 = A0_2._battle
        L28_2 = L27_2
        L27_2 = L27_2.add_animation_entity
        L29_2 = L23_2
        L27_2(L28_2, L29_2)
        L27_2 = A0_2._battle
        L27_2.portal_ray = L23_2
      end
    end
    if L10_2 == 4 then
      L14_2 = {}
      L15_2 = 9
      L16_2 = 21
      L14_2[1] = L15_2
      L14_2[2] = L16_2
      L15_2 = {}
      L16_2 = L12_2[1]
      L17_2 = L14_2[1]
      L16_2 = L16_2 + L17_2
      L17_2 = L12_2[2]
      L18_2 = L14_2[2]
      L17_2 = L17_2 + L18_2
      L15_2[1] = L16_2
      L15_2[2] = L17_2
      L16_2 = L1_1.grid_to_iso
      L17_2 = L15_2[1]
      L18_2 = L15_2[2]
      L16_2 = L16_2(L17_2, L18_2)
      L17_2 = {}
      L18_2 = L15_1
      L19_2 = "lava_elemental.nxa"
      L18_2 = L18_2 .. L19_2
      L17_2.skelet = L18_2
      L17_2.scale = 0.55
      L17_2.position = L16_2
      L18_2 = L8_1
      L19_2 = L17_2
      L18_2 = L18_2(L19_2)
      L20_2 = L18_2
      L19_2 = L18_2.put_to_battle
      L21_2 = A0_2._battle
      L19_2(L20_2, L21_2)
      L20_2 = L18_2
      L19_2 = L18_2.set_pos
      L21_2 = L16_2
      L19_2(L20_2, L21_2)
      L19_2 = L18_2.root
      L20_2 = L1_2 - 1
      L19_2.Order = L20_2
      L19_2 = A0_2._battle
      L20_2 = L19_2
      L19_2 = L19_2.add_animation_entity
      L21_2 = L18_2
      L19_2(L20_2, L21_2)
      L19_2 = A0_2._battle
      L19_2.lava_elemental = L18_2
      L19_2 = {}
      L19_2.name = "big_island_4_back"
      L20_2 = {}
      L21_2 = 15
      L22_2 = 1
      L20_2[1] = L21_2
      L20_2[2] = L22_2
      L19_2.position = L20_2
      L20_2 = L19_2.name
      L20_2 = L17_1[L20_2]
      L21_2 = L20_1
      L19_2.scale = L21_2
      L21_2 = L1_2 - 2
      L19_2.order = L21_2
      L21_2 = {}
      L22_2 = L12_2[1]
      L23_2 = L19_2.position
      L23_2 = L23_2[1]
      L22_2 = L22_2 + L23_2
      L21_2[1] = L22_2
      L22_2 = L12_2[2]
      L23_2 = L19_2.position
      L23_2 = L23_2[2]
      L22_2 = L22_2 + L23_2
      L21_2[2] = L22_2
      L19_2.center_position = L21_2
      L22_2 = A0_2._loaded_delayed
      L23_2 = L19_2.name
      L22_2 = L22_2[L23_2]
      L19_2.img = L22_2
      L22_2 = L20_2.origin
      L19_2.origin = L22_2
      L23_2 = A0_2
      L22_2 = A0_2.add_decor
      L24_2 = A0_2.scene
      L25_2 = L19_2
      L22_2(L23_2, L24_2, L25_2)
      L22_2 = L1_1.grid_to_iso
      L23_2 = L12_2[1]
      L24_2 = L11_2.bridge_position
      L24_2 = L24_2[3]
      L23_2 = L23_2 + L24_2
      L24_2 = L1_1.tutor_bridge_size
      L24_2 = L24_2[2]
      L23_2 = L23_2 + L24_2
      L24_2 = L12_2[2]
      L25_2 = L1_1.island_size
      L24_2 = L24_2 + L25_2
      L25_2 = L1_1.tutor_bridge_size
      L25_2 = L25_2[1]
      L24_2 = L24_2 + L25_2
      L24_2 = L24_2 - 1
      L22_2 = L22_2(L23_2, L24_2)
      L23_2 = {}
      L24_2 = L15_1
      L25_2 = "dark_bridge.nxa"
      L24_2 = L24_2 .. L25_2
      L23_2.skelet = L24_2
      L24_2 = L20_1
      L23_2.scale = L24_2
      L23_2.position = L22_2
      L24_2 = {}
      L25_2 = 240
      L26_2 = 555
      L24_2[1] = L25_2
      L24_2[2] = L26_2
      L23_2.origin = L24_2
      L23_2.inverted = true
      L24_2 = L8_1
      L25_2 = L23_2
      L24_2 = L24_2(L25_2)
      L26_2 = L24_2
      L25_2 = L24_2.put_to_battle
      L27_2 = A0_2._battle
      L25_2(L26_2, L27_2)
      L26_2 = L24_2
      L25_2 = L24_2.set_pos
      L27_2 = L22_2
      L25_2(L26_2, L27_2)
      L25_2 = L24_2.root
      L26_2 = L22_2[2]
      L26_2 = L26_2 + 150
      L25_2.Order = L26_2
      L25_2 = A0_2._battle
      L26_2 = L25_2
      L25_2 = L25_2.add_animation_entity
      L27_2 = L24_2
      L25_2(L26_2, L27_2)
      L25_2 = A0_2._battle
      L25_2.dark_bridge = L24_2
    end
  end
  L7_2 = ipairs
  L8_2 = A0_2.model
  L8_2 = L8_2.interest_points
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L12_2 = nil
    L13_2 = L11_2.proto
    if L13_2 then
      L13_2 = L11_2.proto
      L13_2 = L13_2.type
      if L13_2 == "chest" then
        L13_2 = L5_1
        L14_2 = L11_2
        L13_2 = L13_2(L14_2)
        L12_2 = L13_2
        if L12_2 then
          L14_2 = L12_2
          L13_2 = L12_2.put_to_battle
          L15_2 = A0_2._battle
          L13_2(L14_2, L15_2)
          L14_2 = L12_2
          L13_2 = L12_2.load_visual
          L15_2 = {}
          L16_2 = L20_1
          L15_2.scale = L16_2
          L13_2(L14_2, L15_2)
          L13_2 = A0_2._battle
          L14_2 = L13_2
          L13_2 = L13_2.add_animation_entity
          L15_2 = L12_2
          L13_2(L14_2, L15_2)
        end
    end
    else
      L13_2 = L11_2.proto
      if L13_2 then
        L13_2 = L11_2.proto
        L13_2 = L13_2.type
        if L13_2 == "equipment_chest" then
          L13_2 = L6_1
          L14_2 = L11_2
          L13_2 = L13_2(L14_2)
          L12_2 = L13_2
          if L12_2 then
            L14_2 = L12_2
            L13_2 = L12_2.put_to_battle
            L15_2 = A0_2._battle
            L13_2(L14_2, L15_2)
            L14_2 = L12_2
            L13_2 = L12_2.load_visual
            L15_2 = {}
            L16_2 = L20_1
            L15_2.scale = L16_2
            L13_2(L14_2, L15_2)
            L13_2 = A0_2._battle
            L14_2 = L13_2
            L13_2 = L13_2.add_animation_entity
            L15_2 = L12_2
            L13_2(L14_2, L15_2)
          end
      end
      else
        L13_2 = L11_2.config
        if L13_2 then
          L13_2 = L11_2.config
          L13_2 = L13_2.battle_id
          if L13_2 then
        end
        else
          L13_2 = L11_2._interest_type
          if L13_2 == "task_point" then
            L13_2 = L10_1
            L14_2 = L11_2
            L13_2 = L13_2(L14_2)
            L12_2 = L13_2
            L14_2 = L12_2
            L13_2 = L12_2.put_to_battle
            L15_2 = A0_2._battle
            L13_2(L14_2, L15_2)
            L14_2 = L12_2
            L13_2 = L12_2.load_visual
            L15_2 = {}
            L16_2 = L20_1
            L15_2.scale = L16_2
            L13_2(L14_2, L15_2)
          else
            L13_2 = L11_2._interest_type
            if L13_2 == "ally_unit" then
            else
              L13_2 = L11_2.proto
              if L13_2 then
                L13_2 = L11_2.proto
                L13_2 = L13_2.type
                if L13_2 == "persistent_chest" then
                  L13_2 = L4_1
                  L14_2 = L11_2
                  L13_2 = L13_2(L14_2)
                  L12_2 = L13_2
              end
              else
                L13_2 = L11_2._interest_type
                if L13_2 == "battle_tower" then
                  L13_2 = L4_1
                  L14_2 = L11_2
                  L13_2 = L13_2(L14_2)
                  L12_2 = L13_2
                else
                  L13_2 = L3_1
                  L14_2 = L11_2
                  L13_2 = L13_2(L14_2)
                  L12_2 = L13_2
                end
              end
              if L12_2 then
                L13_2 = L15_1
                L12_2.animation_prefix = L13_2
                L13_2 = L14_1
                L12_2.image_prefix = L13_2
                L14_2 = L12_2
                L13_2 = L12_2.put_to_battle
                L15_2 = A0_2._battle
                L13_2(L14_2, L15_2)
                L14_2 = L12_2
                L13_2 = L12_2.load_visual
                L15_2 = {}
                L16_2 = L20_1
                L15_2.scale = L16_2
                L13_2(L14_2, L15_2)
                L13_2 = A0_2._battle
                L14_2 = L13_2
                L13_2 = L13_2.add_animation_entity
                L15_2 = L12_2
                L13_2(L14_2, L15_2)
              end
            end
          end
        end
      end
    end
  end
  L7_2 = ipairs
  L8_2 = A0_2.model
  L8_2 = L8_2.collectables
  if not L8_2 then
    L8_2 = {}
  end
  L7_2, L8_2, L9_2 = L7_2(L8_2)
  for L10_2, L11_2 in L7_2, L8_2, L9_2 do
    L13_2 = A0_2
    L12_2 = A0_2.register_collectable
    L14_2 = L11_2
    L12_2(L13_2, L14_2)
  end
end

L13_1[L21_1] = L22_1
L21_1 = "register_collectable"

function L22_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L9_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L15_1
    L2_2.animation_prefix = L3_2
    L4_2 = L2_2
    L3_2 = L2_2.put_to_battle
    L5_2 = A0_2._battle
    L3_2(L4_2, L5_2)
    L4_2 = L2_2
    L3_2 = L2_2.load_visual
    L5_2 = {}
    L6_2 = L20_1
    L5_2.scale = L6_2
    L3_2(L4_2, L5_2)
    L3_2 = A0_2._battle
    L4_2 = L3_2
    L3_2 = L3_2.add_animation_entity
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
end

L13_1[L21_1] = L22_1
L21_1 = {}
L22_1 = "isometric/big_island_3"
L23_1 = "isometric/big_island_4"
L24_1 = "isometric/big_island_5"
L25_1 = "isometric/big_island_6"
L26_1 = "isometric/big_island_7"
L27_1 = "npc/unit_1_1"
L28_1 = "npc/unit_1_2"
L29_1 = "npc/unit_1_3"
L30_1 = "npc/unit_1_4"
L31_1 = "npc/unit_1_5"
L32_1 = "npc/unit_1_6"
L33_1 = "npc/unit_1_7"
L34_1 = "npc/unit_2_1"
L35_1 = "npc/unit_2_2"
L36_1 = "npc/unit_2_3"
L37_1 = "npc/unit_2_4"
L38_1 = "npc/unit_2_5"
L39_1 = "npc/unit_2_6"
L40_1 = "npc/unit_45_1"
L41_1 = "npc/unit_45_2"
L42_1 = "npc/unit_45_3"
L43_1 = "npc/unit_45_4"
L44_1 = "npc/unit_45_5"
L45_1 = "npc/unit_45_6"
L46_1 = "npc/unit_582_1"
L47_1 = "npc/unit_50_1"
L48_1 = "npc/unit_50_2"
L49_1 = "gamedata/art/actions/big_sale_badge"
L21_1[1] = L22_1
L21_1[2] = L23_1
L21_1[3] = L24_1
L21_1[4] = L25_1
L21_1[5] = L26_1
L21_1[6] = L27_1
L21_1[7] = L28_1
L21_1[8] = L29_1
L21_1[9] = L30_1
L21_1[10] = L31_1
L21_1[11] = L32_1
L21_1[12] = L33_1
L21_1[13] = L34_1
L21_1[14] = L35_1
L21_1[15] = L36_1
L21_1[16] = L37_1
L21_1[17] = L38_1
L21_1[18] = L39_1
L21_1[19] = L40_1
L21_1[20] = L41_1
L21_1[21] = L42_1
L21_1[22] = L43_1
L21_1[23] = L44_1
L21_1[24] = L45_1
L21_1[25] = L46_1
L21_1[26] = L47_1
L21_1[27] = L48_1
L21_1[28] = L49_1
L22_1 = "collect_preload_resources"

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = pairs
  L3_2 = L21_1
  L2_2, L3_2, L4_2 = L2_2(L3_2)
  for L5_2, L6_2 in L2_2, L3_2, L4_2 do
    L7_2 = ""
    L8_2 = string
    L8_2 = L8_2.find
    L9_2 = L6_2
    L10_2 = "gamedata"
    L8_2 = L8_2(L9_2, L10_2)
    if L8_2 then
      L8_2 = L6_2
      L9_2 = ".nxi"
      L7_2 = L8_2 .. L9_2
    else
      L8_2 = L16_1
      L9_2 = L6_2
      L10_2 = ".nxi"
      L7_2 = L8_2 .. L9_2 .. L10_2
    end
    L9_2 = A1_2
    L8_2 = A1_2.add_image
    L10_2 = L7_2
    L8_2(L9_2, L10_2)
  end
end

L13_1[L22_1] = L23_1
L22_1 = "get_preload_resources_config"

function L23_1(A0_2)
  local L1_2
  L1_2 = {}
  L1_2.preload_delayed = true
  L1_2.delegate = nil
  return L1_2
end

L13_1[L22_1] = L23_1
L22_1 = "preload_resources"

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L11_1
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  L4_2 = A0_2
  L3_2 = A0_2.collect_preload_resources
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
  L4_2 = L2_2
  L3_2 = L2_2.start_iterate_loader
  L3_2(L4_2)
  A0_2._resources_loader = L2_2
end

L13_1[L22_1] = L23_1
L22_1 = "process_load_resources"

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2._resources_loader
  if L2_2 then
    L2_2 = A0_2._resources_loader
    L3_2 = L2_2
    L2_2 = L2_2.process
    L4_2 = A1_2
    L2_2 = L2_2(L3_2, L4_2)
    if not L2_2 then
      A0_2._resources_loader = nil
    end
  end
end

L13_1[L22_1] = L23_1
L22_1 = "update"

function L23_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L3_2 = A0_2
  L2_2 = A0_2.process_load_resources
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
  L2_2 = A0_2._top_delay_sprites
  if L2_2 then
    L2_2 = A0_2._resources_loader
    if L2_2 then
      L2_2 = {}
      L3_2 = {}
      L4_2 = pairs
      L5_2 = L21_1
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = L14_1
        L10_2 = L8_2
        L11_2 = ".nxi"
        L9_2 = L9_2 .. L10_2 .. L11_2
        L10_2 = A0_2._resources_loader
        L10_2 = L10_2._delayed_files
        L10_2 = L10_2[L9_2]
        if L10_2 then
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L3_2
          L12_2 = L8_2
          L10_2(L11_2, L12_2)
        else
          L10_2 = table
          L10_2 = L10_2.insert
          L11_2 = L2_2
          L12_2 = L8_2
          L10_2(L11_2, L12_2)
        end
      end
      L4_2 = log
      L4_2 = L4_2.info
      L5_2 = "decor_class: result"
      L6_2 = #L2_2
      L7_2 = #L3_2
      L4_2(L5_2, L6_2, L7_2)
      L4_2 = ipairs
      L5_2 = L2_2
      L4_2, L5_2, L6_2 = L4_2(L5_2)
      for L7_2, L8_2 in L4_2, L5_2, L6_2 do
        L9_2 = string
        L9_2 = L9_2.match
        L10_2 = L8_2
        L11_2 = "([^/]+)$"
        L9_2 = L9_2(L10_2, L11_2)
        L10_2 = A0_2._top_delay_sprites
        L10_2 = L10_2[L9_2]
        if L10_2 then
          L12_2 = L10_2
          L11_2 = L10_2.RemoveFromScene
          L11_2(L12_2)
          L12_2 = L10_2
          L11_2 = L10_2.Clear
          L11_2(L12_2)
          L11_2 = A0_2._top_delay_sprites
          L11_2[L9_2] = nil
        end
      end
      L4_2 = #L3_2
      if L4_2 == 0 then
        L4_2 = 3
        L5_2 = 7
        L6_2 = 1
        for L7_2 = L4_2, L5_2, L6_2 do
          L8_2 = "isometric/big_island_"
          L9_2 = L7_2
          L8_2 = L8_2 .. L9_2
        end
        A0_2._top_delay_sprites = nil
      end
    else
      L2_2 = pairs
      L3_2 = A0_2._top_delay_sprites
      L2_2, L3_2, L4_2 = L2_2(L3_2)
      for L5_2, L6_2 in L2_2, L3_2, L4_2 do
        L8_2 = L6_2
        L7_2 = L6_2.RemoveFromScene
        L7_2(L8_2)
        L8_2 = L6_2
        L7_2 = L6_2.Clear
        L7_2(L8_2)
        L7_2 = A0_2._top_delay_sprites
        L7_2[L5_2] = nil
      end
      A0_2._top_delay_sprites = nil
    end
  end
end

L13_1[L22_1] = L23_1
return L13_1
