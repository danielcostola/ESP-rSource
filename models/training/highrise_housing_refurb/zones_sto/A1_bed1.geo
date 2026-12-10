*Geometry 1.1,GEN,A1_bed1 # tag version, format, zone name
*date Mon Aug  5 16:18:59 2024  # latest file modification 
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
*vertex,4.30000,5.70000,0.22000  #  31
*vertex,4.30000,4.90800,0.22000  #  32
*vertex,4.30000,4.90800,0.88000  #  33
*vertex,4.30000,5.70000,0.88000  #  34
*vertex,4.30000,4.90800,0.20000  #  35
*vertex,4.50000,4.90800,0.20000  #  36
*vertex,4.50000,4.90800,0.90000  #  37
*vertex,4.30000,4.90800,0.90000  #  38
*vertex,4.50000,5.70000,0.20000  #  39
*vertex,4.50000,5.70000,0.90000  #  40
*vertex,4.30000,5.70000,0.20000  #  41
*vertex,4.30000,5.70000,0.90000  #  42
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
*edges,4,32,31,34,33  #  15
*edges,6,36,35,32,33,38,37  #  16
*edges,4,39,36,37,40  #  17
*edges,6,41,39,40,42,34,31  #  18
*edges,4,38,42,40,37  #  19
*edges,4,39,41,35,36  #  20
*edges,4,35,41,31,32  #  21
*edges,4,33,34,42,38  #  22
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,struc,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,ANOTHER,08,010  #   1 to struc:A1_liv
*surf,fac_struc,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,ANOTHER,43,002  #   2 to fac_struc:A1_balc
*surf,facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,43,003  #   3 to facade:A1_balc
*surf,facade_strb,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,ANOTHER,43,004  #   4 to facade_strb:A1_balc
*surf,struc_b,VERT,-,-,-,Masonry_cavity_wall_part,OPAQUE,SIMILAR,000,000  #   5 identical environment
*surf,to_br2,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,02,008  #   6 to to_lounge:A1_bed2
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,011  #   7 to to_br1:A1_hall
*surf,to_lounge_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,08,002  #   8 to to_br1_a:A1_liv
*surf,to_lounge_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,08,001  #   9 to to_br1:A1_liv
*surf,A1_bed1_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  10 identical environment
*surf,A1_bed1flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  11 identical environment
*surf,door_a,VERT,to_hall,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,04,019  #  12 to door_to_br1:A1_hall
*surf,frame,VERT,facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,43,005  #  13 to frame:A1_balc
*surf,glaze,VERT,frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,43,006  #  14 to glaze:A1_balc
*surf,front,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,53,001  #  15 to front:case_A1_br1
*surf,right,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,53,002  #  16 to right:case_A1_br1
*surf,to_wall,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,53,003  #  17 to to_wall:case_A1_br1
*surf,left,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,53,004  #  18 to left:case_A1_br1
*surf,top,FLOR,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,53,005  #  19 to top:case_A1_br1
*surf,base,CEIL,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,53,006  #  20 to base:case_A1_br1
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,053,013  #  21 to low_grill:case_A1_br1
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,053,014  #  22 to upper_grill:case_A1_br1
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,    12.41 0  # zone base list
