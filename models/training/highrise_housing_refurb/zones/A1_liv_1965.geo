*Geometry 1.1,GEN,A1_liv # tag version, format, zone name
*date Mon Aug  5 17:43:55 2024  # latest file modification 
A1_liv describes living room in Apt 1
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,1.30000,8.10000,0.00000  #   1
*vertex,4.60000,8.10000,0.00000  #   2
*vertex,4.60000,7.50000,0.00000  #   3
*vertex,5.60000,7.50000,0.00000  #   4
*vertex,5.60000,8.10000,0.00000  #   5
*vertex,5.60000,10.50000,0.00000  #   6
*vertex,5.60000,11.50000,0.00000  #   7
*vertex,0.30000,11.50000,0.00000  #   8
*vertex,0.30000,8.10000,0.00000  #   9
*vertex,1.10000,8.10000,0.00000  #  10
*vertex,1.30000,8.10000,2.51500  #  11
*vertex,4.60000,8.10000,2.51500  #  12
*vertex,4.60000,7.50000,2.51500  #  13
*vertex,5.60000,7.50000,2.51500  #  14
*vertex,5.60000,8.10000,2.51500  #  15
*vertex,5.60000,10.50000,2.51500  #  16
*vertex,5.60000,11.50000,2.51500  #  17
*vertex,0.30000,11.50000,2.51500  #  18
*vertex,0.30000,8.10000,2.51500  #  19
*vertex,1.10000,8.10000,2.51500  #  20
*vertex,4.80000,7.50000,0.00000  #  21
*vertex,4.80000,7.50000,2.10000  #  22
*vertex,5.40000,7.50000,0.00000  #  23
*vertex,5.40000,7.50000,2.10000  #  24
*vertex,5.60000,9.60000,0.00000  #  25
*vertex,5.60000,9.60000,2.10000  #  26
*vertex,5.60000,10.30000,0.00000  #  27
*vertex,5.60000,10.30000,2.10000  #  28
*vertex,0.40000,8.10000,0.00000  #  29
*vertex,0.40000,8.10000,2.10000  #  30
*vertex,0.90000,8.10000,0.00000  #  31
*vertex,0.90000,8.10000,2.10000  #  32
*vertex,4.20000,11.50000,1.06800  #  33
*vertex,4.20000,11.50000,2.13600  #  34
*vertex,1.70000,11.50000,1.06800  #  35
*vertex,1.70000,11.50000,2.13600  #  36
*vertex,4.04000,11.50000,1.22800  #  37
*vertex,1.86000,11.50000,1.22800  #  38
*vertex,1.86000,11.50000,1.97600  #  39
*vertex,4.04000,11.50000,1.97600  #  40
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,12,11  #   1
*edges,4,2,3,13,12  #   2
*edges,8,3,21,22,24,23,4,14,13  #   3
*edges,4,4,5,15,14  #   4
*edges,8,5,25,26,28,27,6,16,15  #   5
*edges,4,6,7,17,16  #   6
*edges,10,7,8,18,17,34,36,35,33,34,17  #   7
*edges,4,8,9,19,18  #   8
*edges,8,9,29,30,32,31,10,20,19  #   9
*edges,4,10,1,11,20  #  10
*edges,10,11,12,13,14,15,16,17,18,19,20  #  11
*edges,16,1,10,31,29,9,8,7,6,27,25,5,4,23,21,3,2  #  12
*edges,4,21,23,24,22  #  13
*edges,4,25,27,28,26  #  14
*edges,4,29,31,32,30  #  15
*edges,10,33,37,40,39,38,37,33,35,36,34  #  16
*edges,4,37,38,39,40  #  17
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_br1,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,03,009  #   1 to to_lounge_b:A1_bed1
*surf,to_br1_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,03,008  #   2 to to_lounge_a:A1_bed1
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,010  #   3 to to_lounge:A1_hall
*surf,to_kit_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,07,008  #   4 to to_liv_c:A1_kitchen
*surf,to_kit_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,07,007  #   5 to to_liv_b:A1_kitchen
*surf,to_larder,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,07,006  #   6 to to_liv_a:A1_kitchen
*surf,bk_facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,000,000  #   7 external
*surf,end_facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,000,000  #   8 external
*surf,to_balc,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,43,007  #   9 to to_balc:A1_balc
*surf,struc,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,03,001  #  10 to struc:A1_bed1
*surf,A1_liv_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #  11 identical environment
*surf,A1_liv_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  12 identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,04,017  #  13 to door_d:A1_hall
*surf,door_b,VERT,to_kit_b,DOOR,BIDIR,door,OPAQUE,ANOTHER,07,011  #  14 to door_a:A1_kitchen
*surf,door_c,VERT,to_balc,DOOR,UNDERCUT,single_glaz,SCF8783_06nb,ANOTHER,43,008  #  15 to door_c:A1_balc
*surf,frame,VERT,bk_facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,EXTERIOR,000,000  #  16 external
*surf,A1_lng_glas,VERT,frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,EXTERIOR,000,000  #  17 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 12,    18.62 0  # zone base list
