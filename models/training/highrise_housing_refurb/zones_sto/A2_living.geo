*Geometry 1.1,GEN,A2_living # tag version, format, zone name
*date Mon Aug  5 16:24:34 2024  # latest file modification 
A2_living describes living room in Apt 2
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,10.70000,6.00000,0.00000  #   1
*vertex,10.70000,5.30000,0.00000  #   2
*vertex,11.90000,5.30000,0.00000  #   3
*vertex,11.90000,5.70000,0.00000  #   4
*vertex,13.70000,5.70000,0.00000  #   5
*vertex,13.70000,10.80000,0.00000  #   6
*vertex,10.50000,10.80000,0.00000  #   7
*vertex,10.50000,9.90000,0.00000  #   8
*vertex,10.70000,6.00000,2.51500  #   9
*vertex,10.70000,5.30000,2.51500  #  10
*vertex,11.90000,5.30000,2.51500  #  11
*vertex,11.90000,5.70000,2.51500  #  12
*vertex,13.70000,5.70000,2.51500  #  13
*vertex,13.70000,10.80000,2.51500  #  14
*vertex,10.50000,10.80000,2.51500  #  15
*vertex,10.50000,9.90000,2.51500  #  16
*vertex,10.90000,5.30000,0.00000  #  17
*vertex,10.90000,5.30000,2.10000  #  18
*vertex,11.60000,5.30000,0.00000  #  19
*vertex,11.60000,5.30000,2.10000  #  20
*vertex,10.50000,10.70000,0.00000  #  21
*vertex,10.50000,10.70000,2.10000  #  22
*vertex,10.50000,10.10000,0.00000  #  23
*vertex,10.50000,10.10000,2.10000  #  24
*vertex,13.40000,10.80000,1.06800  #  25
*vertex,13.40000,10.80000,2.13600  #  26
*vertex,11.00000,10.80000,1.06800  #  27
*vertex,11.00000,10.80000,2.13600  #  28
*vertex,10.70000,9.90000,0.00000  #  29
*vertex,10.70000,9.90000,2.51500  #  30
*vertex,13.24000,10.80000,1.22800  #  31
*vertex,11.16000,10.80000,1.22800  #  32
*vertex,11.16000,10.80000,1.97600  #  33
*vertex,13.24000,10.80000,1.97600  #  34
*vertex,13.40000,10.50000,0.22000  #  35
*vertex,13.40000,9.50800,0.22000  #  36
*vertex,13.40000,9.50800,0.88000  #  37
*vertex,13.40000,10.50000,0.88000  #  38
*vertex,13.40000,9.50800,0.20000  #  39
*vertex,13.60000,9.50800,0.20000  #  40
*vertex,13.60000,9.50800,0.90000  #  41
*vertex,13.40000,9.50800,0.90000  #  42
*vertex,13.60000,10.50000,0.20000  #  43
*vertex,13.60000,10.50000,0.90000  #  44
*vertex,13.40000,10.50000,0.20000  #  45
*vertex,13.40000,10.50000,0.90000  #  46
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,10,9  #   1
*edges,8,2,17,18,20,19,3,11,10  #   2
*edges,4,3,4,12,11  #   3
*edges,4,4,5,13,12  #   4
*edges,4,5,6,14,13  #   5
*edges,10,6,7,15,14,26,28,27,25,26,14  #   6
*edges,8,7,21,22,24,23,8,16,15  #   7
*edges,4,29,1,9,30  #   8
*edges,9,9,10,11,12,13,14,15,16,30  #   9
*edges,13,1,29,8,23,21,7,6,5,4,3,19,17,2  #  10
*edges,4,17,19,20,18  #  11
*edges,4,21,23,24,22  #  12
*edges,10,25,31,34,33,32,31,25,27,28,26  #  13
*edges,4,8,29,30,16  #  14
*edges,4,31,32,33,34  #  15
*edges,4,36,35,38,37  #  16
*edges,6,40,39,36,37,42,41  #  17
*edges,4,43,40,41,44  #  18
*edges,6,45,43,44,46,38,35  #  19
*edges,4,42,46,44,41  #  20
*edges,4,43,45,39,40  #  21
*edges,4,39,45,35,36  #  22
*edges,4,37,38,46,42  #  23
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_wardr,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   1 identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,008,008  #   2 to to_living:A2_hall
*surf,to_store_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   3 identical environment
*surf,to_store_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 identical environment
*surf,to_a3_liv,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,008,008  #   5 to to_a2_liv:A3_living
*surf,facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,EXTERIOR,000,000  #   6 external
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,44,005  #   7 to liv_to_balc:A2_balc
*surf,to_bed,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,12,004  #   8 to to_liv:A2_bed
*surf,A2_liv_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   9 identical environment
*surf,A2_liv_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  10 identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,018,018  #  11 to door_e:A2_hall
*surf,door_b,VERT,to_balc,DOOR,UNDERCUT,dbl_glz,DCF7671_06nb,ANOTHER,44,006  #  12 to door_b:A2_balc
*surf,A2_liv_frame,VERT,facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,EXTERIOR,000,000  #  13 external
*surf,filler,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #  14 identical environment
*surf,A2_liv_glaze,VERT,A2_liv_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,EXTERIOR,000,000  #  15 external
*surf,front,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,57,001  #  16 to front:case_A2_lng
*surf,right,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,57,002  #  17 to right:case_A2_lng
*surf,to_wall,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,57,003  #  18 to to_wall:case_A2_lng
*surf,left,VERT,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,57,004  #  19 to left:case_A2_lng
*surf,top,FLOR,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,57,005  #  20 to top:case_A2_lng
*surf,base,CEIL,-,-,-,storage_panel_room_side,OPAQUE,ANOTHER,57,006  #  21 to base:case_A2_lng
*surf,low_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,057,013  #  22 to low_grill:case_A2_lng
*surf,upper_grill,VERT,-,GRILL,OPEN,steel_grill,OPAQUE,ANOTHER,057,014  #  23 to upper_grill:case_A2_lng
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 10,    16.16 0  # zone base list
