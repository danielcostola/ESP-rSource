*Geometry 1.1,GEN,PV_array # tag version, format, zone name
*date Fri Aug  6 13:24:28 2021  # latest file modification 
5_south is level 5 south portion
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,8.50042,9.10618,33.51942  #   1
*vertex,40.19000,9.10618,33.51942  #   2
*vertex,8.50042,20.27390,35.48859  #   3
*vertex,40.19000,20.27390,35.48859  #   4
*vertex,40.19000,9.05409,33.81486  #   5
*vertex,8.50042,9.05409,33.81486  #   6
*vertex,8.50042,20.22181,35.78403  #   7
*vertex,40.19000,20.22181,35.78403  #   8
*vertex,8.50042,25.00000,33.51942  #   9
*vertex,21.16500,25.00000,33.51942  #  10
*vertex,8.50042,36.16772,35.48859  #  11
*vertex,21.16500,36.16772,35.48859  #  12
*vertex,42.16500,25.00000,33.51942  #  13
*vertex,29.50042,25.00000,33.51942  #  14
*vertex,29.50042,36.16772,35.48859  #  15
*vertex,42.16500,36.16772,35.48859  #  16
*vertex,21.16500,42.21000,33.51942  #  17
*vertex,8.50042,42.21000,33.51942  #  18
*vertex,8.50042,53.37772,35.48859  #  19
*vertex,21.16500,53.37772,35.48859  #  20
*vertex,42.16500,42.21000,33.51942  #  21
*vertex,29.50042,42.21000,33.51942  #  22
*vertex,29.50042,53.37772,35.48859  #  23
*vertex,42.16500,53.37772,35.48859  #  24
*vertex,21.16500,24.94791,33.81486  #  25
*vertex,8.50042,24.94791,33.81486  #  26
*vertex,8.50042,36.11563,35.78403  #  27
*vertex,21.16500,36.11563,35.78403  #  28
*vertex,42.16500,24.94791,33.81486  #  29
*vertex,29.50042,24.94791,33.81486  #  30
*vertex,29.50042,36.11563,35.78403  #  31
*vertex,42.16500,36.11563,35.78403  #  32
*vertex,21.16500,42.15791,33.81486  #  33
*vertex,8.50042,42.15791,33.81486  #  34
*vertex,8.50042,53.32563,35.78403  #  35
*vertex,21.16500,53.32563,35.78403  #  36
*vertex,42.16500,42.15791,33.81486  #  37
*vertex,29.50042,42.15791,33.81486  #  38
*vertex,29.50042,53.32563,35.78403  #  39
*vertex,42.16500,53.32563,35.78403  #  40
*vertex,8.50042,6.10618,33.51942  #  41
*vertex,8.50042,7.09099,33.69307  #  42
*vertex,9.50042,6.10618,33.51942  #  43
*vertex,9.50042,7.09099,33.69307  #  44
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,3,4  #   1
*edges,4,8,7,6,5  #   2
*edges,4,4,3,7,8  #   3
*edges,4,3,1,6,7  #   4
*edges,4,1,2,5,6  #   5
*edges,4,2,4,8,5  #   6
*edges,4,10,9,11,12  #   7
*edges,4,13,14,15,16  #   8
*edges,4,17,18,19,20  #   9
*edges,4,21,22,23,24  #  10
*edges,4,28,27,26,25  #  11
*edges,4,12,11,27,28  #  12
*edges,4,11,9,26,27  #  13
*edges,4,9,10,25,26  #  14
*edges,4,10,12,28,25  #  15
*edges,4,32,31,30,29  #  16
*edges,4,16,15,31,32  #  17
*edges,4,15,14,30,31  #  18
*edges,4,14,13,29,30  #  19
*edges,4,13,16,32,29  #  20
*edges,4,36,35,34,33  #  21
*edges,4,20,19,35,36  #  22
*edges,4,19,18,34,35  #  23
*edges,4,18,17,33,34  #  24
*edges,4,17,20,36,33  #  25
*edges,4,40,39,38,37  #  26
*edges,4,24,23,39,40  #  27
*edges,4,23,22,38,39  #  28
*edges,4,22,21,37,38  #  29
*edges,4,21,24,40,37  #  30
*edges,4,41,43,44,42  #  31
*edges,4,43,41,42,44  #  32
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,array_1_base,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   1 ||< external
*surf,array_1_PV,SLOP,-,-,-,PV_constr,PVmod_opt,EXTERIOR,00,000  #   2 ||< external
*surf,edg_2array_a,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   3 ||< external
*surf,edg_3array_a,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   4 ||< external
*surf,edg_4array_a,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   5 ||< external
*surf,edg_5array_a,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   6 ||< external
*surf,Arr_2_lft,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   7 ||< external
*surf,Arr_2_right,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   8 ||< external
*surf,Arr_3_lft,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #   9 ||< external
*surf,Arr_3_right,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  10 ||< external
*surf,Arr_2_lft_PV,SLOP,-,-,-,PV_constr,PVmod_opt,EXTERIOR,00,000  #  11 ||< external
*surf,edg_2Arr_2_l,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  12 ||< external
*surf,edg_3Arr_2_l,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  13 ||< external
*surf,edg_4Arr_2_l,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  14 ||< external
*surf,edg_5Arr_2_l,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  15 ||< external
*surf,Arr_2_righ_P,SLOP,-,-,-,PV_constr,PVmod_opt,EXTERIOR,00,000  #  16 ||< external
*surf,edg_2Arr_2_r,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  17 ||< external
*surf,edg_3Arr_2_r,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  18 ||< external
*surf,edg_4Arr_2_r,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  19 ||< external
*surf,edg_5Arr_2_r,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  20 ||< external
*surf,Arr_3_lft_PV,SLOP,-,-,-,PV_constr,PVmod_opt,EXTERIOR,00,000  #  21 ||< external
*surf,edg_2Arr_3_l,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  22 ||< external
*surf,edg_3Arr_3_l,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  23 ||< external
*surf,edg_4Arr_3_l,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  24 ||< external
*surf,edg_5Arr_3_l,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  25 ||< external
*surf,Arr_3_righ_P,SLOP,-,-,-,PV_constr,PVmod_opt,EXTERIOR,00,000  #  26 ||< external
*surf,edg_2Arr_3_r,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  27 ||< external
*surf,edg_3Arr_3_r,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  28 ||< external
*surf,edg_4Arr_3_r,SLOP,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  29 ||< external
*surf,edg_5Arr_3_r,VERT,-,-,-,steel_pl_3mm,OPAQUE,EXTERIOR,00,000  #  30 ||< external
*surf,benchmark_t,SLOP,-,-,-,collector_pl,OPAQUE,EXTERIOR,0,0  #  31 ||< external
*surf,benchmark_b,SLOP,-,-,-,collector_pl,OPAQUE,EXTERIOR,0,0  #  32 ||< external
# 
*insol,3,0,0,0  # default insolation distribution
# 
# shading directives
*shad_calc,all_applicable  30 # list of surfs
  1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25 26 27 28 29 30
# 
*insol_calc,none  # no insolation requested
# 
*base_list,0,0.00,0  # zone base
# 
# block entities:
#  *obs = obstructions
*block_start, 20 20 # geometric blocks
*obs,-24.0000,10.0000,7.6000,4.0000,56.0000,28.0000,0.00,1.00,resid_w vertical_screen_brk  # block   1
*obs,-5.5000,-15.0000,7.6000,66.0000,4.0000,30.0000,0.00,1.00,resid_sou vertical_screen_brk  # block   2
*obs,82.0000,30.0000,0.0000,4.0000,32.0000,24.0000,0.00,1.00,historic concrete_screen  # block   3
*obs,0.0000,10.2000,30.4000,7.5000,0.2000,4.0000,0.00,1.00,north_face concrete_screen  # block   4
*obs,0.0000,-0.0000,34.8000,7.5000,10.0000,0.3000,0.00,1.00,stair_rf concrete_slab  # block   5
*obs,47.0000,0.0000,34.8000,7.0000,4.0000,0.3000,0.00,1.00,se_st_rf concrete_slab  # block   6
*obs3,40.1900,9.1062,33.5000,11.3400,31.6000,0.1000,90.00,10.00,0.00,1.00,PV_m1 tarmac  # block   7
*obs3,42.1650,25.0000,33.5000,11.3400,12.6600,0.1000,90.00,10.00,0.00,1.00,PV_m2 tarmac  # block   8
*obs3,21.1650,25.0000,33.5000,11.3400,12.6600,0.1000,90.00,10.00,0.00,1.00,PV_m3 tarmac  # block   9
*obs3,42.1650,42.2100,33.5000,11.3400,12.6600,0.1000,90.00,10.00,0.00,1.00,PV_m4 tarmac  # block  10
*obs3,21.1650,42.2100,33.5000,11.3400,12.6600,0.1000,90.00,10.00,0.00,1.00,PV_m5 tarmac  # block  11
*end_block
