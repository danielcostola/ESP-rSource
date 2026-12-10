*Geometry 1.1,GEN,A3_kitchen # tag version, format, zone name
*date Thu Oct 19 15:25:31 2023  # latest file modification 
A3_kitchen describes small kitchen  in Apt 3
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,13.90000,2.20000,0.00000  #   1
*vertex,16.20000,2.20000,0.00000  #   2
*vertex,16.20000,3.50000,0.00000  #   3
*vertex,15.70000,3.50000,0.00000  #   4
*vertex,15.70000,4.20000,0.00000  #   5
*vertex,15.70000,5.10000,0.00000  #   6
*vertex,14.80000,5.10000,0.00000  #   7
*vertex,13.90000,5.10000,0.00000  #   8
*vertex,13.90000,2.80000,0.00000  #   9
*vertex,13.90000,2.20000,2.51500  #  10
*vertex,16.20000,2.20000,2.51500  #  11
*vertex,16.20000,3.50000,2.51500  #  12
*vertex,15.70000,3.50000,2.51500  #  13
*vertex,15.70000,4.20000,2.51500  #  14
*vertex,15.70000,5.10000,2.51500  #  15
*vertex,14.80000,5.10000,2.51500  #  16
*vertex,13.90000,5.10000,2.51500  #  17
*vertex,13.90000,2.80000,2.51500  #  18
*vertex,15.70000,4.30000,0.00000  #  19
*vertex,15.70000,4.30000,2.10000  #  20
*vertex,15.70000,4.90000,0.00000  #  21
*vertex,15.70000,4.90000,2.10000  #  22
*vertex,15.50000,5.10000,0.00000  #  23
*vertex,15.50000,5.10000,2.10000  #  24
*vertex,15.00000,5.10000,0.00000  #  25
*vertex,15.00000,5.10000,2.10000  #  26
*vertex,14.60000,2.20000,1.06800  #  27
*vertex,14.60000,2.20000,2.13600  #  28
*vertex,16.00000,2.20000,1.06800  #  29
*vertex,16.00000,2.20000,2.13600  #  30
*vertex,14.76000,2.20000,1.22800  #  31
*vertex,15.84000,2.20000,1.22800  #  32
*vertex,15.84000,2.20000,1.97600  #  33
*vertex,14.76000,2.20000,1.97600  #  34
*vertex,13.90000,2.20000,0.20000  #  35
*vertex,16.20000,2.20000,0.20000  #  36
# 
# tag, number of vertices followed by list of associated vert
*edges,10,35,36,11,30,29,27,28,30,11,10  #   1
*edges,5,2,3,12,11,36  #   2
*edges,4,3,4,13,12  #   3
*edges,4,4,5,14,13  #   4
*edges,8,5,19,20,22,21,6,15,14  #   5
*edges,8,6,23,24,26,25,7,16,15  #   6
*edges,4,7,8,17,16  #   7
*edges,4,8,9,18,17  #   8
*edges,5,9,1,35,10,18  #   9
*edges,9,10,11,12,13,14,15,16,17,18  #  10
*edges,13,1,9,8,7,25,23,6,21,19,5,4,3,2  #  11
*edges,4,19,21,22,20  #  12
*edges,4,23,25,26,24  #  13
*edges,10,27,31,34,33,32,31,27,29,30,28  #  14
*edges,4,31,32,33,34  #  15
*edges,4,1,2,36,35  #  16
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walkway,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,22,011  #   1 ||< to_a3_kit:left_galery
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   2 ||< similar+-  -1dC &   0W rad
*surf,to_linen_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   3 ||< identical environment
*surf,to_linen_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 ||< identical environment
*surf,to_hall,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,16,011  #   5 ||< to_kitchen:A3_hall
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   6 ||< identical environment
*surf,to_liv_str,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
*surf,to_a2kit,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,003,003  #   8 ||< to_a3_kit:A2_kitchen
*surf,to_linen,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,002,002  #   9 ||< to_lard:A2_kitchen
*surf,A3_kit_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #  10 ||< identical environment
*surf,A3_kit_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #  11 ||< identical environment
*surf,door_a,VERT,to_hall,DOOR,BIDIR,door,OPAQUE,ANOTHER,16,018  #  12 ||< door_a:A3_hall
*surf,door_b,VERT,to_store,-,-,door,OPAQUE,SIMILAR,000,000  #  13 ||< identical environment
*surf,A3_ki_frame,VERT,to_walkway,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,22,041  #  14 ||< A3_ki_frame:left_galery
*surf,A3_ki_glass,VERT,A3_ki_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,22,042  #  15 ||< A3_ki_glass:left_galery
*surf,A3_ki_noPIR,VERT,-,GRILL,EXTRACT,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,22,049  #  16 ||< A3_kit_noPIR:left_galery
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 11,     5.87 0  # zone base list
