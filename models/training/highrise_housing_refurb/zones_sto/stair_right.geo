*Geometry 1.1,GEN,stair_right # tag version, format, zone name
*date Thu Oct 19 15:34:07 2023  # latest file modification 
stair_right describes fire stair on right
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,43.70000,2.70000,0.00000  #   1
*vertex,43.70000,0.30000,0.00000  #   2
*vertex,42.50000,0.30000,0.00000  #   3
*vertex,40.80000,0.30000,0.00000  #   4
*vertex,39.50000,0.30000,0.00000  #   5
*vertex,39.50000,2.20000,0.00000  #   6
*vertex,39.50000,2.70000,0.00000  #   7
*vertex,40.40000,2.70000,0.00000  #   8
*vertex,40.80000,2.70000,0.00000  #   9
*vertex,42.50000,2.70000,0.00000  #  10
*vertex,43.70000,2.70000,2.51500  #  11
*vertex,43.70000,0.30000,2.51500  #  12
*vertex,42.50000,0.30000,2.51500  #  13
*vertex,40.80000,0.30000,2.51500  #  14
*vertex,39.50000,0.30000,2.51500  #  15
*vertex,39.50000,2.20000,2.51500  #  16
*vertex,39.50000,2.70000,2.51500  #  17
*vertex,40.40000,2.70000,2.51500  #  18
*vertex,40.80000,2.70000,2.51500  #  19
*vertex,42.50000,2.70000,2.51500  #  20
*vertex,39.50000,0.70000,0.00000  #  21
*vertex,39.50000,0.70000,2.10000  #  22
*vertex,39.50000,1.50000,0.00000  #  23
*vertex,39.50000,1.50000,2.10000  #  24
*vertex,43.70000,2.50000,0.30000  #  25
*vertex,43.70000,2.50000,2.13600  #  26
*vertex,43.70000,0.50000,0.30000  #  27
*vertex,43.70000,0.50000,2.13600  #  28
*vertex,40.80000,1.50000,0.00000  #  29
*vertex,42.50000,1.50000,0.00000  #  30
*vertex,42.50000,1.50000,2.51500  #  31
*vertex,40.80000,1.50000,2.51500  #  32
*vertex,43.70000,0.66000,0.46000  #  33
*vertex,43.70000,2.34000,0.46000  #  34
*vertex,43.70000,2.34000,1.97600  #  35
*vertex,43.70000,0.66000,1.97600  #  36
# 
# tag, number of vertices followed by list of associated vert
*edges,10,2,1,11,12,28,26,25,27,28,12  #   1
*edges,4,3,2,12,13  #   2
*edges,4,4,3,13,14  #   3
*edges,4,5,4,14,15  #   4
*edges,8,21,5,15,16,6,23,24,22  #   5
*edges,4,7,6,16,17  #   6
*edges,4,8,7,17,18  #   7
*edges,4,9,8,18,19  #   8
*edges,4,10,9,19,20  #   9
*edges,4,1,10,20,11  #  10
*edges,7,15,14,32,19,18,17,16  #  11
*edges,9,8,9,29,4,5,21,23,6,7  #  12
*edges,4,23,21,22,24  #  13
*edges,10,27,25,26,35,34,33,36,35,26,28  #  14
*edges,5,2,3,30,10,1  #  15
*edges,5,12,11,20,31,13  #  16
*edges,4,3,4,29,30  #  17
*edges,4,30,29,9,10  #  18
*edges,4,14,13,31,32  #  19
*edges,4,32,31,20,19  #  20
*edges,4,33,34,35,36  #  21
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,end_facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,00,000  #   1 ||< external
*surf,fac_a,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,00,000  #   2 ||< external
*surf,fac_b,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,00,000  #   3 ||< external
*surf,fac_c,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,00,000  #   4 ||< external
*surf,to_walkway,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,29,012  #   5 ||< to_walkway:right_wlk
*surf,to_hall,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,002,002  #   6 ||< to_stair:A6_hall
*surf,to_wardr,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
*surf,to_br2_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,31,004  #   8 ||< to_stair_a:A6_bed2
*surf,to_br2_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,31,003  #   9 ||< to_stair_b:A6_bed2
*surf,to_br2_c,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,31,002  #  10 ||< to_stair_c:A6_bed2
*surf,up_platf,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  11 ||< identical environment
*surf,platform,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  12 ||< identical environment
*surf,door_a,VERT,to_walkway,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,29,011  #  13 ||< door_rst:right_wlk
*surf,frame,VERT,end_facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,EXTERIOR,00,000  #  14 ||< external
*surf,landing,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  15 ||< identical environment
*surf,up_landing,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  16 ||< identical environment
*surf,stair_a,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  17 ||< identical environment
*surf,stair_b,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  18 ||< identical environment
*surf,stair_au,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  19 ||< identical environment
*surf,stair_bup,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  20 ||< identical environment
*surf,stair_glaze,VERT,frame,C-WINDOW,SASH,dbl_glz,DCF7671_06nb,EXTERIOR,00,000  #  21 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 12,    10.08 0  # zone base list
