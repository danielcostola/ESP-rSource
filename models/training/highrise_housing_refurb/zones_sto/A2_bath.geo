*Geometry 1.1,GEN,A2_bath # tag version, format, zone name
*date Mon Aug  5 16:53:50 2024  # latest file modification 
A2_bath describes bathroom adj walkway in 1BR Apt 2
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,9.30000,2.20000,0.00000  #   1
*vertex,11.10000,2.20000,0.00000  #   2
*vertex,11.10000,3.60000,0.00000  #   3
*vertex,10.70000,3.60000,0.00000  #   4
*vertex,10.70000,4.30000,0.00000  #   5
*vertex,9.30000,4.30000,0.00000  #   6
*vertex,9.30000,2.20000,2.51500  #   7
*vertex,11.10000,2.20000,2.51500  #   8
*vertex,11.10000,3.60000,2.51500  #   9
*vertex,10.70000,3.60000,2.51500  #  10
*vertex,10.70000,4.30000,2.51500  #  11
*vertex,9.30000,4.30000,2.51500  #  12
*vertex,9.90000,2.20000,1.36800  #  13
*vertex,10.90000,2.20000,1.36800  #  14
*vertex,10.90000,2.20000,2.13600  #  15
*vertex,9.90000,2.20000,2.13600  #  16
*vertex,10.00000,4.30000,0.00000  #  17
*vertex,10.60000,4.30000,0.00000  #  18
*vertex,10.60000,4.30000,2.10000  #  19
*vertex,10.00000,4.30000,2.10000  #  20
*vertex,10.06000,2.20000,1.52800  #  21
*vertex,10.74000,2.20000,1.52800  #  22
*vertex,10.74000,2.20000,1.97600  #  23
*vertex,10.06000,2.20000,1.97600  #  24
*vertex,9.30000,2.20000,0.20000  #  25
*vertex,11.10000,2.20000,0.20000  #  26
# 
# tag, number of vertices followed by list of associated vert
*edges,10,25,26,8,15,14,13,16,15,8,7  #   1
*edges,5,2,3,9,8,26  #   2
*edges,4,3,4,10,9  #   3
*edges,4,4,5,11,10  #   4
*edges,8,5,18,19,20,17,6,12,11  #   5
*edges,5,6,1,25,7,12  #   6
*edges,6,7,8,9,10,11,12  #   7
*edges,8,1,6,17,18,5,4,3,2  #   8
*edges,10,13,21,24,23,22,21,13,14,15,16  #   9
*edges,4,18,17,20,19  #  10
*edges,4,21,22,23,24  #  11
*edges,4,1,2,26,25  #  12
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walk,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,22,015  #   1 to to_a2_bath:left_galery
*surf,to_chase,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   2 similar+-  -1dC &   0W rad
*surf,to_store_a,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,000,000  #   3 identical environment
*surf,to_store_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 identical environment
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,09,004  #   5 to to_bath_b:A2_hall
*surf,to_hall_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,09,003  #   6 to to_bath_a:A2_hall
*surf,A2_bath_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   7 identical environment
*surf,A2_bath_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   8 identical environment
*surf,frame,VERT,to_walk,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,22,035  #   9 to A2_bframe:left_galery
*surf,door_b,VERT,to_hall_a,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,09,015  #  10 to door_b:A2_hall
*surf,A2_ba_glz,VERT,frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,22,036  #  11 to A2_ba_glz:left_galery
*surf,to_walk_noPI,VERT,-,GRILL,EXTRACT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,22,037  #  12 to to_walk_noPI:left_galery
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 8,     3.50 0  # zone base list
