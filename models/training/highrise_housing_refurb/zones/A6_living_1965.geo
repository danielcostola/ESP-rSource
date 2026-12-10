*Geometry 1.1,GEN,A6_living # tag version, format, zone name
*date Mon Aug  5 17:44:53 2024  # latest file modification 
A6_living describes lounge of apt A6
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,42.70000,8.10000,0.00000  #   1
*vertex,39.40000,8.10000,0.00000  #   2
*vertex,39.40000,7.50000,0.00000  #   3
*vertex,38.40000,7.50000,0.00000  #   4
*vertex,38.40000,8.10000,0.00000  #   5
*vertex,38.40000,10.50000,0.00000  #   6
*vertex,38.40000,11.50000,0.00000  #   7
*vertex,43.70000,11.50000,0.00000  #   8
*vertex,43.70000,8.10000,0.00000  #   9
*vertex,42.90000,8.10000,0.00000  #  10
*vertex,42.70000,8.10000,2.51500  #  11
*vertex,39.40000,8.10000,2.51500  #  12
*vertex,39.40000,7.50000,2.51500  #  13
*vertex,38.40000,7.50000,2.51500  #  14
*vertex,38.40000,8.10000,2.51500  #  15
*vertex,38.40000,10.50000,2.51500  #  16
*vertex,38.40000,11.50000,2.51500  #  17
*vertex,43.70000,11.50000,2.51500  #  18
*vertex,43.70000,8.10000,2.51500  #  19
*vertex,42.90000,8.10000,2.51500  #  20
*vertex,39.20000,7.50000,0.00000  #  21
*vertex,39.20000,7.50000,2.10000  #  22
*vertex,38.60000,7.50000,0.00000  #  23
*vertex,38.60000,7.50000,2.10000  #  24
*vertex,38.40000,9.60000,0.00000  #  25
*vertex,38.40000,9.60000,2.10000  #  26
*vertex,38.40000,10.30000,0.00000  #  27
*vertex,38.40000,10.30000,2.10000  #  28
*vertex,43.60000,8.10000,0.00000  #  29
*vertex,43.60000,8.10000,2.10000  #  30
*vertex,43.10000,8.10000,0.00000  #  31
*vertex,43.10000,8.10000,2.10000  #  32
*vertex,39.80000,11.50000,1.06800  #  33
*vertex,39.80000,11.50000,2.13600  #  34
*vertex,42.30000,11.50000,1.06800  #  35
*vertex,42.30000,11.50000,2.13600  #  36
*vertex,42.14000,11.50000,1.22800  #  37
*vertex,39.96000,11.50000,1.22800  #  38
*vertex,39.96000,11.50000,1.97600  #  39
*vertex,42.14000,11.50000,1.97600  #  40
*vertex,43.40000,11.20000,0.00000  #  41
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,11,12  #   1
*edges,4,3,2,12,13  #   2
*edges,8,21,3,13,14,4,23,24,22  #   3
*edges,4,5,4,14,15  #   4
*edges,8,25,5,15,16,6,27,28,26  #   5
*edges,4,7,6,16,17  #   6
*edges,10,8,7,17,34,33,35,36,34,17,18  #   7
*edges,4,9,8,18,19  #   8
*edges,8,29,9,19,20,10,31,32,30  #   9
*edges,4,1,10,20,11  #  10
*edges,10,12,11,20,19,18,17,16,15,14,13  #  11
*edges,16,10,1,2,3,21,23,4,5,25,27,6,7,8,9,29,31  #  12
*edges,4,23,21,22,24  #  13
*edges,4,27,25,26,28  #  14
*edges,4,31,29,30,32  #  15
*edges,10,35,37,40,39,38,37,35,33,34,36  #  16
*edges,4,37,38,39,40  #  17
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_br1,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,32,009  #   1 to to_lounge_b:A6_bed1
*surf,to_br1_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,32,008  #   2 to to_lounge_a:A6_bed1
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,007  #   3 to to_lounge:A6_hall
*surf,to_kit_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,36,008  #   4 to to_liv_c:A6_kitchen
*surf,to_kit_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,36,007  #   5 to to_liv_b:A6_kitchen
*surf,to_larder,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,36,006  #   6 to to_liv_a:A6_kitchen
*surf,bk_facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,000,000  #   7 external
*surf,end_facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,EXTERIOR,000,000  #   8 external
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,48,002  #   9 to to_balc:A6_balc
*surf,struc,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,A1_liv_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,EXTERIOR,000,000  #  11 external
*surf,A1_liv_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #  12 identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,33,012  #  13 to door_d:A6_hall
*surf,door_b,VERT,to_kit_b,DOOR,BIDIR,door,OPAQUE,ANOTHER,36,011  #  14 to door_a:A6_kitchen
*surf,door_c,VERT,to_balc,DOOR,UNDERCUT,single_glaz,SCF8783_06nb,ANOTHER,48,001  #  15 to door_c:A6_balc
*surf,A6_li_frame,VERT,bk_facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,EXTERIOR,000,000  #  16 external
*surf,A6_li_glass,VERT,A6_li_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,EXTERIOR,000,000  #  17 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 12,    18.62 0  # zone base list
