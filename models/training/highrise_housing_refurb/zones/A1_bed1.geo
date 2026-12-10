*Geometry 1.1,GEN,A1_bed1 # tag version, format, zone name
*date Mon Aug  5 17:56:26 2024  # latest file modification 
A1_bed1 describes bedroom 1 at left facade Apt 1
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,1.30000,8.10000,0.00000  #   1
*vertex,1.10000,8.10000,0.00000  #   2
*vertex,1.10000,7.50000,0.00000  #   3
*vertex,1.10000,5.20000,0.00000  #   4
*vertex,1.10000,4.60000,0.00000  #   5
*vertex,1.40000,4.60000,0.00000  #   6
*vertex,4.60000,4.60000,0.00000  #   7
*vertex,4.60000,7.50000,0.00000  #   8
*vertex,4.60000,8.10000,0.00000  #   9
*vertex,1.30000,8.10000,2.51500  #  10
*vertex,1.10000,8.10000,2.51500  #  11
*vertex,1.10000,7.50000,2.51500  #  12
*vertex,1.10000,5.20000,2.51500  #  13
*vertex,1.10000,4.60000,2.51500  #  14
*vertex,1.40000,4.60000,2.51500  #  15
*vertex,4.60000,4.60000,2.51500  #  16
*vertex,4.60000,7.50000,2.51500  #  17
*vertex,4.60000,8.10000,2.51500  #  18
*vertex,4.60000,6.00000,0.00000  #  19
*vertex,4.60000,6.00000,2.10000  #  20
*vertex,4.60000,6.70000,0.00000  #  21
*vertex,4.60000,6.70000,2.10000  #  22
*vertex,1.10000,6.90000,1.06800  #  23
*vertex,1.10000,6.90000,2.13600  #  24
*vertex,1.10000,5.70000,1.06800  #  25
*vertex,1.10000,5.70000,2.13600  #  26
*vertex,1.10000,6.74000,1.22800  #  27
*vertex,1.10000,5.86000,1.22800  #  28
*vertex,1.10000,5.86000,1.97600  #  29
*vertex,1.10000,6.74000,1.97600  #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,11,10  #   1
*edges,4,2,3,12,11  #   2
*edges,10,3,4,13,26,25,23,24,26,13,12  #   3
*edges,4,4,5,14,13  #   4
*edges,4,5,6,15,14  #   5
*edges,4,6,7,16,15  #   6
*edges,8,7,19,20,22,21,8,17,16  #   7
*edges,4,8,9,18,17  #   8
*edges,4,9,1,10,18  #   9
*edges,9,10,11,12,13,14,15,16,17,18  #  10
*edges,11,1,9,8,21,19,7,6,5,4,3,2  #  11
*edges,4,19,21,22,20  #  12
*edges,10,23,27,30,29,28,27,23,25,26,24  #  13
*edges,4,27,28,29,30  #  14
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,struc,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,ANOTHER,08,010  #   1 to struc:A1_liv
*surf,fac_struc,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,ANOTHER,43,002  #   2 to fac_struc:A1_balc
*surf,facade,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,43,003  #   3 to facade:A1_balc
*surf,facade_strb,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,ANOTHER,43,004  #   4 to facade_strb:A1_balc
*surf,struc_b,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,SIMILAR,00,000  #   5 identical environment
*surf,to_br2,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,02,008  #   6 to to_lounge:A1_bed2
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,011  #   7 to to_br1:A1_hall
*surf,to_lounge_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,08,002  #   8 to to_br1_a:A1_liv
*surf,to_lounge_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,08,001  #   9 to to_br1:A1_liv
*surf,A1_bed1_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,A1_bed1flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  11 identical environment
*surf,door_a,VERT,to_hall,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,04,019  #  12 to door_to_br1:A1_hall
*surf,frame,VERT,facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,43,005  #  13 to frame:A1_balc
*surf,glaze,VERT,frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,43,006  #  14 to glaze:A1_balc
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,    12.25 0  # zone base list
