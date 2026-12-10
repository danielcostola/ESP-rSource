*Geometry 1.1,GEN,A6_bed1 # tag version, format, zone name
*date Mon Aug  5 16:25:18 2024  # latest file modification 
A6_bed1 describes larger BR at right of block
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,42.70000,8.10000,0.00000  #   1
*vertex,42.90000,8.10000,0.00000  #   2
*vertex,42.90000,7.50000,0.00000  #   3
*vertex,42.90000,5.20000,0.00000  #   4
*vertex,42.90000,4.60000,0.00000  #   5
*vertex,42.60000,4.60000,0.00000  #   6
*vertex,39.40000,4.60000,0.00000  #   7
*vertex,39.40000,7.50000,0.00000  #   8
*vertex,39.40000,8.10000,0.00000  #   9
*vertex,42.70000,8.10000,2.51500  #  10
*vertex,42.90000,8.10000,2.51500  #  11
*vertex,42.90000,7.50000,2.51500  #  12
*vertex,42.90000,5.20000,2.51500  #  13
*vertex,42.90000,4.60000,2.51500  #  14
*vertex,42.60000,4.60000,2.51500  #  15
*vertex,39.40000,4.60000,2.51500  #  16
*vertex,39.40000,7.50000,2.51500  #  17
*vertex,39.40000,8.10000,2.51500  #  18
*vertex,39.40000,6.00000,0.00000  #  19
*vertex,39.40000,6.00000,2.10000  #  20
*vertex,39.40000,6.70000,0.00000  #  21
*vertex,39.40000,6.70000,2.10000  #  22
*vertex,42.90000,6.90000,1.06800  #  23
*vertex,42.90000,6.90000,2.13600  #  24
*vertex,42.90000,5.70000,1.06800  #  25
*vertex,42.90000,5.70000,2.13600  #  26
*vertex,42.90000,5.86000,1.22800  #  27
*vertex,42.90000,6.74000,1.22800  #  28
*vertex,42.90000,6.74000,1.97600  #  29
*vertex,42.90000,5.86000,1.97600  #  30
*vertex,42.60000,7.70000,0.22000  #  31
*vertex,42.60000,6.90800,0.22000  #  32
*vertex,42.60000,6.90800,0.88000  #  33
*vertex,42.60000,7.70000,0.88000  #  34
*vertex,42.60000,6.90800,0.20000  #  35
*vertex,42.80000,6.90800,0.20000  #  36
*vertex,42.80000,6.90800,0.90000  #  37
*vertex,42.60000,6.90800,0.90000  #  38
*vertex,42.80000,7.70000,0.20000  #  39
*vertex,42.80000,7.70000,0.90000  #  40
*vertex,42.60000,7.70000,0.20000  #  41
*vertex,42.60000,7.70000,0.90000  #  42
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,10,11  #   1
*edges,4,3,2,11,12  #   2
*edges,10,4,3,12,13,26,24,23,25,26,13  #   3
*edges,4,5,4,13,14  #   4
*edges,4,6,5,14,15  #   5
*edges,4,7,6,15,16  #   6
*edges,8,19,7,16,17,8,21,22,20  #   7
*edges,4,9,8,17,18  #   8
*edges,4,1,9,18,10  #   9
*edges,9,11,10,18,17,16,15,14,13,12  #  10
*edges,11,9,1,2,3,4,5,6,7,19,21,8  #  11
*edges,4,21,19,20,22  #  12
*edges,10,25,27,30,29,28,27,25,23,24,26  #  13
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
*surf,struc,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,37,010  #   1 to struc:A6_living
*surf,fac_struc,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,48,004  #   2 to fac_struc:A6_balc
*surf,facade,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,48,005  #   3 to facade:A6_balc
*surf,facade_strb,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,48,006  #   4 to facade_strb:A6_balc
*surf,struc_b,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   5 identical environment
*surf,to_br2,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,31,008  #   6 to to_lounge:A6_bed2
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,014  #   7 to to_hall:A6_hall
*surf,to_lounge_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,37,002  #   8 to to_br1_a:A6_living
*surf,to_lounge_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,37,001  #   9 to to_br1:A6_living
*surf,A1_bed1_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  10 identical environment
*surf,A1_bed1flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  11 identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,33,013  #  12 to door_br1:A6_hall
*surf,A6_be_frame,VERT,facade,FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,48,007  #  13 to A6_be_frame:A6_balc
*surf,A6_be_glass,VERT,A6_be_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,48,008  #  14 to A6_be_glass:A6_balc
*surf,front,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,85,001  #  15 to front:case_A6_bed1
*surf,right,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,85,002  #  16 to right:case_A6_bed1
*surf,to_wall,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,85,003  #  17 to to_wall:case_A6_bed1
*surf,left,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,85,004  #  18 to left:case_A6_bed1
*surf,top,FLOR,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,85,005  #  19 to top:case_A6_bed1
*surf,base,CEIL,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,85,006  #  20 to base:case_A6_bed1
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,085,013  #  21 to low_grill:case_A6_bed1
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,085,014  #  22 to upper_grill:case_A6_bed1
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,    12.41 0  # zone base list
