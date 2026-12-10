*Geometry 1.1,GEN,A5_bath # tag version, format, zone name
*date Mon Aug  5 17:00:40 2024  # latest file modification 
A5_bath describes bath for Apt A5
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,34.70000,2.20000,0.00000  #   1
*vertex,32.90000,2.20000,0.00000  #   2
*vertex,32.90000,3.60000,0.00000  #   3
*vertex,33.30000,3.60000,0.00000  #   4
*vertex,33.30000,4.30000,0.00000  #   5
*vertex,34.70000,4.30000,0.00000  #   6
*vertex,34.70000,2.20000,2.51500  #   7
*vertex,32.90000,2.20000,2.51500  #   8
*vertex,32.90000,3.60000,2.51500  #   9
*vertex,33.30000,3.60000,2.51500  #  10
*vertex,33.30000,4.30000,2.51500  #  11
*vertex,34.70000,4.30000,2.51500  #  12
*vertex,34.10000,2.20000,1.06800  #  13
*vertex,33.10000,2.20000,1.06800  #  14
*vertex,33.10000,2.20000,2.13600  #  15
*vertex,34.10000,2.20000,2.13600  #  16
*vertex,34.00000,4.30000,0.00000  #  17
*vertex,33.40000,4.30000,0.00000  #  18
*vertex,33.40000,4.30000,2.10000  #  19
*vertex,34.00000,4.30000,2.10000  #  20
*vertex,33.26000,2.20000,1.22800  #  21
*vertex,33.94000,2.20000,1.22800  #  22
*vertex,33.94000,2.20000,1.97600  #  23
*vertex,33.26000,2.20000,1.97600  #  24
*vertex,34.70000,2.20000,0.20000  #  25
*vertex,32.90000,2.20000,0.20000  #  26
# 
# tag, number of vertices followed by list of associated vert
*edges,10,26,25,7,8,15,16,13,14,15,8  #   1
*edges,5,3,2,26,8,9  #   2
*edges,4,4,3,9,10  #   3
*edges,4,5,4,10,11  #   4
*edges,8,18,5,11,12,6,17,20,19  #   5
*edges,5,1,6,12,7,25  #   6
*edges,6,8,7,12,11,10,9  #   7
*edges,8,6,1,2,3,4,5,18,17  #   8
*edges,10,14,21,24,23,22,21,14,13,16,15  #   9
*edges,4,17,18,19,20  #  10
*edges,4,21,22,23,24  #  11
*edges,4,2,1,25,26  #  12
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,A5_ba_fac,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,29,045  #   1 to A5_ba_fac:right_wlk
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   2 similar+-  -1dC &   0W rad
*surf,to_store_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   3 identical environment
*surf,to_store_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 identical environment
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,38,004  #   5 to to_bath_b:A5_hall
*surf,to_hall_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,38,003  #   6 to to_bath_a:A5_hall
*surf,A2_bath_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   7 identical environment
*surf,A2_bath_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   8 identical environment
*surf,frame,VERT,A5_ba_fac,FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,29,046  #   9 to frame:right_wlk
*surf,door_b,VERT,to_hall_a,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,38,015  #  10 to door_b:A5_hall
*surf,A5_ba_glass,VERT,frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,29,047  #  11 to A5_ba_glass:right_wlk
*surf,A5_ba_noPIR,VERT,-,GRILL,EXTRACT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,29,048  #  12 to A5_ba_noPIR:right_wlk
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 8,     3.50 0  # zone base list
