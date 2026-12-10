*Geometry 1.1,GEN,A6_bed2 # tag version, format, zone name
*date Mon Aug  5 16:25:16 2024  # latest file modification 
A6_bed2 describes small bedroom at right of block
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,43.70000,4.50000,0.00000  #   1
*vertex,43.70000,2.70000,0.00000  #   2
*vertex,42.50000,2.70000,0.00000  #   3
*vertex,40.80000,2.70000,0.00000  #   4
*vertex,40.40000,2.70000,0.00000  #   5
*vertex,40.40000,3.50000,0.00000  #   6
*vertex,39.40000,3.50000,0.00000  #   7
*vertex,39.40000,4.60000,0.00000  #   8
*vertex,42.60000,4.60000,0.00000  #   9
*vertex,42.80000,4.60000,0.00000  #  10
*vertex,43.70000,4.60000,0.00000  #  11
*vertex,43.70000,4.50000,2.51500  #  12
*vertex,43.70000,2.70000,2.51500  #  13
*vertex,42.50000,2.70000,2.51500  #  14
*vertex,40.80000,2.70000,2.51500  #  15
*vertex,40.40000,2.70000,2.51500  #  16
*vertex,40.40000,3.50000,2.51500  #  17
*vertex,39.40000,3.50000,2.51500  #  18
*vertex,39.40000,4.60000,2.51500  #  19
*vertex,42.60000,4.60000,2.51500  #  20
*vertex,42.80000,4.60000,2.51500  #  21
*vertex,43.70000,4.60000,2.51500  #  22
*vertex,40.20000,3.50000,0.00000  #  23
*vertex,40.20000,3.50000,2.10000  #  24
*vertex,39.70000,3.50000,0.00000  #  25
*vertex,39.70000,3.50000,2.10000  #  26
*vertex,39.40000,3.70000,0.00000  #  27
*vertex,39.40000,3.70000,2.10000  #  28
*vertex,39.40000,4.40000,0.00000  #  29
*vertex,39.40000,4.40000,2.10000  #  30
*vertex,43.70000,4.30000,1.06800  #  31
*vertex,43.70000,4.30000,2.13600  #  32
*vertex,43.70000,3.10000,1.06800  #  33
*vertex,43.70000,3.10000,2.13600  #  34
*vertex,43.70000,3.26000,1.22800  #  35
*vertex,43.70000,4.14000,1.22800  #  36
*vertex,43.70000,4.14000,1.97600  #  37
*vertex,43.70000,3.26000,1.97600  #  38
*vertex,43.30000,4.20000,0.22000  #  39
*vertex,43.30000,3.40800,0.22000  #  40
*vertex,43.30000,3.40800,0.88000  #  41
*vertex,43.30000,4.20000,0.88000  #  42
*vertex,43.30000,3.40800,0.20000  #  43
*vertex,43.50000,3.40800,0.20000  #  44
*vertex,43.50000,3.40800,0.90000  #  45
*vertex,43.30000,3.40800,0.90000  #  46
*vertex,43.50000,4.20000,0.20000  #  47
*vertex,43.50000,4.20000,0.90000  #  48
*vertex,43.30000,4.20000,0.20000  #  49
*vertex,43.30000,4.20000,0.90000  #  50
# 
# tag, number of vertices followed by list of associated vert
*edges,10,2,1,12,32,31,33,34,32,12,13  #   1
*edges,4,3,2,13,14  #   2
*edges,4,4,3,14,15  #   3
*edges,4,5,4,15,16  #   4
*edges,4,6,5,16,17  #   5
*edges,8,23,6,17,18,7,25,26,24  #   6
*edges,8,27,7,18,19,8,29,30,28  #   7
*edges,4,9,8,19,20  #   8
*edges,4,10,9,20,21  #   9
*edges,4,11,10,21,22  #  10
*edges,4,1,11,22,12  #  11
*edges,11,13,12,22,21,20,19,18,17,16,15,14  #  12
*edges,11,11,1,2,3,4,5,6,7,8,9,10  #  13
*edges,4,25,23,24,26  #  14
*edges,4,29,27,28,30  #  15
*edges,10,33,36,35,38,37,36,33,31,32,34  #  16
*edges,4,35,36,37,38  #  17
*edges,4,40,39,42,41  #  18
*edges,6,44,43,40,41,46,45  #  19
*edges,4,47,44,45,48  #  20
*edges,6,49,47,48,50,42,39  #  21
*edges,4,46,50,48,45  #  22
*edges,4,47,49,43,44  #  23
*edges,4,43,49,39,40  #  24
*edges,4,41,42,50,46  #  25
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,000,000  #   1 external
*surf,to_stair_c,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,30,010  #   2 to to_br2_c:stair_right
*surf,to_stair_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,30,009  #   3 to to_br2_b:stair_right
*surf,to_stair_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,30,008  #   4 to to_br2_a:stair_right
*surf,to_wardr_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   5 identical environment
*surf,to_wardr_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   6 identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,019  #   7 to br2_to_hall:A6_hall
*surf,to_lounge,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,32,006  #   8 to to_br2:A6_bed1
*surf,ro_struc,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   9 identical environment
*surf,to_balcony,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,003,003  #  10 to to_balcony:A6_balc
*surf,fac_fill,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,000,000  #  11 external
*surf,A1_bed_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  12 identical environment
*surf,A1_bed2_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  13 identical environment
*surf,door_a,VERT,to_wardr_b,-,-,door,OPAQUE,SIMILAR,000,000  #  14 identical environment
*surf,door_b,VERT,to_hall,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,33,018  #  15 to door_b2:A6_hall
*surf,A6_be_frame,VERT,facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,EXTERIOR,000,000  #  16 external
*surf,A6_be_glass,VERT,A6_be_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,EXTERIOR,000,000  #  17 external
*surf,front,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,87,001  #  18 to front:case_A6_bed2
*surf,right,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,87,002  #  19 to right:case_A6_bed2
*surf,to_wall,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,87,003  #  20 to to_wall:case_A6_bed2
*surf,left,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,87,004  #  21 to left:case_A6_bed2
*surf,top,FLOR,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,87,005  #  22 to top:case_A6_bed2
*surf,base,CEIL,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,87,006  #  23 to base:case_A6_bed2
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,087,013  #  24 to low_grill:case_A6_bed2
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,087,014  #  25 to upper_grill:case_A6_bed2
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 13,     7.53 0  # zone base list
