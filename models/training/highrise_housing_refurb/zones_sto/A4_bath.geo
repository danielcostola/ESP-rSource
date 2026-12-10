*Geometry 1.1,GEN,A4_bath # tag version, format, zone name
*date Mon Aug  5 16:54:11 2024  # latest file modification 
A4_bath describes bathroom adj walkway in Apt 4
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,25.40000,2.20000,0.00000  #   1
*vertex,27.30000,2.20000,0.00000  #   2
*vertex,27.30000,3.50000,0.00000  #   3
*vertex,26.70000,3.50000,0.00000  #   4
*vertex,26.70000,4.30000,0.00000  #   5
*vertex,25.40000,4.30000,0.00000  #   6
*vertex,25.40000,2.20000,2.51500  #   7
*vertex,27.30000,2.20000,2.51500  #   8
*vertex,27.30000,3.50000,2.51500  #   9
*vertex,26.70000,3.50000,2.51500  #  10
*vertex,26.70000,4.30000,2.51500  #  11
*vertex,25.40000,4.30000,2.51500  #  12
*vertex,25.80000,2.20000,1.06800  #  13
*vertex,25.80000,2.20000,2.13600  #  14
*vertex,27.10000,2.20000,1.06800  #  15
*vertex,27.10000,2.20000,2.13600  #  16
*vertex,26.00000,4.30000,0.00000  #  17
*vertex,26.60000,4.30000,0.00000  #  18
*vertex,26.60000,4.30000,2.10000  #  19
*vertex,26.00000,4.30000,2.10000  #  20
*vertex,25.96000,2.20000,1.22800  #  21
*vertex,26.94000,2.20000,1.22800  #  22
*vertex,26.94000,2.20000,1.97600  #  23
*vertex,25.96000,2.20000,1.97600  #  24
*vertex,25.40000,2.20000,0.20000  #  25
*vertex,27.30000,2.20000,0.20000  #  26
# 
# tag, number of vertices followed by list of associated vert
*edges,10,25,26,8,16,15,13,14,16,8,7  #   1
*edges,5,2,3,9,8,26  #   2
*edges,4,3,4,10,9  #   3
*edges,4,4,5,11,10  #   4
*edges,8,5,18,19,20,17,6,12,11  #   5
*edges,5,6,1,25,7,12  #   6
*edges,6,7,8,9,10,11,12  #   7
*edges,8,1,6,17,18,5,4,3,2  #   8
*edges,10,13,21,24,23,22,21,13,15,16,14  #   9
*edges,4,18,17,20,19  #  10
*edges,4,21,22,23,24  #  11
*edges,4,1,2,26,25  #  12
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walk,VERT,-,-,-,MSF_cav_wall_unfilled_i,OPAQUE,ANOTHER,29,034  #   1 to A4_bath_fac:right_wlk
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   2 similar+-  -1dC &   0W rad
*surf,to_linen_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   3 identical environment
*surf,to_linen_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 identical environment
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,24,003  #   5 to to_bath_b:A4_hall
*surf,to_hall_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,24,002  #   6 to to_bath_a:A4_hall
*surf,A4_bath_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   7 identical environment
*surf,A4_bath_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   8 identical environment
*surf,A4_ba_frame,VERT,to_walk,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,29,035  #   9 to A4_ba_frame:right_wlk
*surf,door_b,VERT,to_hall_a,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,24,013  #  10 to door_b:A4_hall
*surf,A4_ba_glass,VERT,A4_ba_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,29,036  #  11 to A4_ba_glass:right_wlk
*surf,A4_ba_noPIR,VERT,-,GRILL,EXTRACT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,29,037  #  12 to A4_ba_noPIR:right_wlk
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 8,     3.51 0  # zone base list
