*Geometry 1.1,GEN,lobby # tag version, format, zone name
*date Mon Aug  5 16:24:57 2024  # latest file modification 
lobby describes open space at lifts
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,19.80000,0.30000,0.00000  #   1
*vertex,20.00000,0.30000,0.00000  #   2
*vertex,24.00000,0.30000,0.00000  #   3
*vertex,24.00000,2.20000,0.00000  #   4
*vertex,24.00000,5.30000,0.00000  #   5
*vertex,24.00000,6.70000,0.00000  #   6
*vertex,23.40000,6.70000,0.00000  #   7
*vertex,22.40000,6.70000,0.00000  #   8
*vertex,22.40000,4.40000,0.00000  #   9
*vertex,22.40000,2.20000,0.00000  #  10
*vertex,20.50000,2.20000,0.00000  #  11
*vertex,19.80000,2.20000,0.00000  #  12
*vertex,19.80000,0.30000,2.51500  #  13
*vertex,20.00000,0.30000,2.51500  #  14
*vertex,24.00000,0.30000,2.51500  #  15
*vertex,24.00000,2.20000,2.51500  #  16
*vertex,24.00000,5.30000,2.51500  #  17
*vertex,24.00000,6.70000,2.51500  #  18
*vertex,23.40000,6.70000,2.51500  #  19
*vertex,22.40000,6.70000,2.51500  #  20
*vertex,22.40000,4.40000,2.51500  #  21
*vertex,22.40000,2.20000,2.51500  #  22
*vertex,20.50000,2.20000,2.51500  #  23
*vertex,19.80000,2.20000,2.51500  #  24
*vertex,24.00000,0.60000,0.00000  #  25
*vertex,24.00000,0.60000,2.10000  #  26
*vertex,24.00000,1.80000,0.00000  #  27
*vertex,24.00000,1.80000,2.10000  #  28
*vertex,20.10000,0.30000,1.06800  #  29
*vertex,20.10000,0.30000,2.13600  #  30
*vertex,23.80000,0.30000,1.06800  #  31
*vertex,23.80000,0.30000,2.13600  #  32
*vertex,19.80000,0.50000,0.00000  #  33
*vertex,19.80000,1.90000,0.00000  #  34
*vertex,19.80000,1.90000,2.10000  #  35
*vertex,19.80000,0.50000,2.10000  #  36
*vertex,22.40000,3.20000,0.00000  #  37
*vertex,22.40000,4.10000,0.00000  #  38
*vertex,22.40000,4.10000,2.10000  #  39
*vertex,22.40000,3.20000,2.10000  #  40
*vertex,22.40000,4.90000,0.00000  #  41
*vertex,22.40000,6.00000,0.00000  #  42
*vertex,22.40000,6.00000,2.10000  #  43
*vertex,22.40000,4.90000,2.10000  #  44
*vertex,22.60000,6.70000,0.00000  #  45
*vertex,23.20000,6.70000,0.00000  #  46
*vertex,23.20000,6.70000,2.10000  #  47
*vertex,22.60000,6.70000,2.10000  #  48
*vertex,20.10000,0.30000,0.20000  #  49
*vertex,23.80000,0.30000,0.20000  #  50
*vertex,23.80000,0.30000,0.60000  #  51
*vertex,20.10000,0.30000,0.60000  #  52
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,14,13  #   1
*edges,16,2,49,52,51,50,49,2,3,15,32,31,29,30,32,15,14  #   2
*edges,8,3,25,26,28,27,4,16,15  #   3
*edges,4,4,5,17,16  #   4
*edges,4,5,6,18,17  #   5
*edges,4,6,7,19,18  #   6
*edges,8,7,46,47,48,45,8,20,19  #   7
*edges,8,8,42,43,44,41,9,21,20  #   8
*edges,8,9,38,39,40,37,10,22,21  #   9
*edges,4,10,11,23,22  #  10
*edges,4,11,12,24,23  #  11
*edges,8,12,34,35,36,33,1,13,24  #  12
*edges,12,13,14,15,16,17,18,19,20,21,22,23,24  #  13
*edges,22,1,33,34,12,11,10,37,38,9,41,42,8,45,46,7,6,5,4,27,25,3,2  #  14
*edges,4,25,27,28,26  #  15
*edges,4,29,31,32,30  #  16
*edges,4,34,33,36,35  #  17
*edges,4,38,37,40,39  #  18
*edges,4,42,41,44,43  #  19
*edges,4,46,45,48,47  #  20
*edges,4,49,50,51,52  #  21
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,colm_c,VERT,-,-,-,stair_and_steps,OPAQUE,EXTERIOR,000,000  #   1 external
*surf,facade,VERT,-,-,-,stair_and_steps,OPAQUE,EXTERIOR,000,000  #   2 external
*surf,to_right,VERT,-,PARTN,-,interior_siporex,OPAQUE,ANOTHER,29,002  #   3 to to_right:right_wlk
*surf,to_a4_hall,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,009,009  #   4 to to_pub:A4_hall
*surf,to_a4_bed,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,009,009  #   5 to to_pub:A4_bedroom
*surf,to-refuse_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,20,003  #   6 to to_chase:refuse
*surf,to_refuse_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,20,002  #   7 to to_public:refuse
*surf,to_lift_a,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,21,003  #   8 to to_pub_c:lifts
*surf,to_lift_b,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,21,002  #   9 to to_pub_b:lifts
*surf,to_lift_c,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,21,001  #  10 to to_pub_a:lifts
*surf,to_DR,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,SIMILAR,000,000  #  11 identical environment
*surf,to_left,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,22,007  #  12 to to_pub:left_galery
*surf,lobby_ceil,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  13 identical environment
*surf,lobby_floor,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  14 identical environment
*surf,door_a,VERT,to_right,DOOR,BIDIR,door,OPAQUE,ANOTHER,29,001  #  15 to door_a:right_wlk
*surf,glaze_a,VERT,facade,C-WINDOW,CRACK,stair_and_steps,OPAQUE,EXTERIOR,000,000  #  16 external
*surf,door_pub,VERT,to_left,DOOR,BIDIR,door,OPAQUE,ANOTHER,22,031  #  17 to door_pub:left_galery
*surf,door_lift_a,VERT,to_lift_b,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,21,013  #  18 to door_a:lifts
*surf,door_b,VERT,to_lift_a,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,21,014  #  19 to door_b:lifts
*surf,door_refuse,VERT,to_refuse_b,DOOR,BIDIR,door,OPAQUE,ANOTHER,20,010  #  20 to door_a:refuse
*surf,fac_spand,VERT,facade,FRAME,CLOSED,PVC_fr_1.8u,OPAQUE,EXTERIOR,000,000  #  21 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 14,    15.18 0  # zone base list
