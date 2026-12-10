*Geometry 1.1,GEN,stair_left # tag version, format, zone name
*date Mon Oct 16 09:21:27 2023  # latest file modification 
stair_left describes left access stair Ladywell
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,0.30000,2.70000,0.00000  #   1
*vertex,0.30000,0.30000,0.00000  #   2
*vertex,1.50000,0.30000,0.00000  #   3
*vertex,3.20000,0.30000,0.00000  #   4
*vertex,4.50000,0.30000,0.00000  #   5
*vertex,4.50000,2.20000,0.00000  #   6
*vertex,4.50000,2.70000,0.00000  #   7
*vertex,3.60000,2.70000,0.00000  #   8
*vertex,3.20000,2.70000,0.00000  #   9
*vertex,1.50000,2.70000,0.00000  #  10
*vertex,0.30000,2.70000,2.51500  #  11
*vertex,0.30000,0.30000,2.51500  #  12
*vertex,1.50000,0.30000,2.51500  #  13
*vertex,3.20000,0.30000,2.51500  #  14
*vertex,4.50000,0.30000,2.51500  #  15
*vertex,4.50000,2.20000,2.51500  #  16
*vertex,4.50000,2.70000,2.51500  #  17
*vertex,3.60000,2.70000,2.51500  #  18
*vertex,3.20000,2.70000,2.51500  #  19
*vertex,1.50000,2.70000,2.51500  #  20
*vertex,4.50000,0.70000,0.00000  #  21
*vertex,4.50000,0.70000,2.10000  #  22
*vertex,4.50000,1.50000,0.00000  #  23
*vertex,4.50000,1.50000,2.10000  #  24
*vertex,0.30000,2.50000,0.30000  #  25
*vertex,0.30000,2.50000,2.13600  #  26
*vertex,0.30000,0.50000,0.30000  #  27
*vertex,0.30000,0.50000,2.13600  #  28
*vertex,3.20000,1.50000,0.00000  #  29
*vertex,1.50000,1.50000,0.00000  #  30
*vertex,1.50000,1.50000,2.51500  #  31
*vertex,3.20000,1.50000,2.51500  #  32
*vertex,0.30000,2.38000,0.42000  #  33
*vertex,0.30000,0.62000,0.42000  #  34
*vertex,0.30000,0.62000,2.01600  #  35
*vertex,0.30000,2.38000,2.01600  #  36
# 
# tag, number of vertices followed by list of associated vert
*edges,10,1,2,12,28,27,25,26,28,12,11  #   1
*edges,4,2,3,13,12  #   2
*edges,4,3,4,14,13  #   3
*edges,4,4,5,15,14  #   4
*edges,8,5,21,22,24,23,6,16,15  #   5
*edges,4,6,7,17,16  #   6
*edges,4,7,8,18,17  #   7
*edges,4,8,9,19,18  #   8
*edges,4,9,10,20,19  #   9
*edges,4,10,1,11,20  #  10
*edges,7,14,15,16,17,18,19,32  #  11
*edges,9,9,8,7,6,23,21,5,4,29  #  12
*edges,4,21,23,24,22  #  13
*edges,10,25,36,35,34,33,36,25,27,28,26  #  14
*edges,5,3,2,1,10,30  #  15
*edges,5,11,12,13,31,20  #  16
*edges,4,4,3,30,29  #  17
*edges,4,29,30,10,9  #  18
*edges,4,13,14,32,31  #  19
*edges,4,31,32,19,20  #  20
*edges,4,33,34,35,36  #  21
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,end_facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,00,000  #   1 ||< external
*surf,fac_a,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,00,000  #   2 ||< external
*surf,fac_b,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,00,000  #   3 ||< external
*surf,fac_c,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,00,000  #   4 ||< external
*surf,to_walkway,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,22,021  #   5 ||< to_stair:left_galery
*surf,to_hall,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,04,003  #   6 ||< to_stair:A1_hall
*surf,to_wardr,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,00,000  #   7 ||< identical environment
*surf,to_br2_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,02,004  #   8 ||< to_stair_a:A1_bed2
*surf,to_br2_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,02,003  #   9 ||< to_stair_b:A1_bed2
*surf,to_br2_c,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,02,002  #  10 ||< to_stair_c:A1_bed2
*surf,up_platf,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  11 ||< identical environment
*surf,platform,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  12 ||< identical environment
*surf,door_a,VERT,to_walkway,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,22,027  #  13 ||< door_a:left_galery
*surf,glaze_frm,VERT,end_facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  14 ||< external
*surf,landing,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  15 ||< identical environment
*surf,up_landing,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  16 ||< identical environment
*surf,stair_a,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  17 ||< identical environment
*surf,stair_b,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  18 ||< identical environment
*surf,stair_au,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  19 ||< identical environment
*surf,stair_bup,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  20 ||< identical environment
*surf,glaze_a,VERT,glaze_frm,C-WINDOW,SASH,single_glaz,SCF8783_06nb,EXTERIOR,00,000  #  21 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 12,    10.08 0  # zone base list
