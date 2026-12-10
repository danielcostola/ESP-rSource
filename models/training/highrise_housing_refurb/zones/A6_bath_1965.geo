*Geometry 1.1,GEN,A6_bath # tag version, format, zone name
*date Mon Aug  5 17:44:49 2024  # latest file modification 
A6_bath describes bath for apartment A6 on right
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,37.80000,4.30000,0.00000  #   1
*vertex,38.20000,4.30000,0.00000  #   2
*vertex,38.20000,2.20000,0.00000  #   3
*vertex,36.40000,2.20000,0.00000  #   4
*vertex,36.40000,4.30000,0.00000  #   5
*vertex,37.80000,4.30000,2.51500  #   6
*vertex,38.20000,4.30000,2.51500  #   7
*vertex,38.20000,2.20000,2.51500  #   8
*vertex,36.40000,2.20000,2.51500  #   9
*vertex,36.40000,4.30000,2.51500  #  10
*vertex,38.20000,3.50000,0.00000  #  11
*vertex,38.20000,3.50000,2.10000  #  12
*vertex,38.20000,2.90000,0.00000  #  13
*vertex,38.20000,2.90000,2.10000  #  14
*vertex,37.90000,2.20000,1.06800  #  15
*vertex,37.90000,2.20000,2.13600  #  16
*vertex,36.70000,2.20000,1.06800  #  17
*vertex,36.70000,2.20000,2.13600  #  18
*vertex,36.86000,2.20000,1.22800  #  19
*vertex,37.74000,2.20000,1.22800  #  20
*vertex,37.74000,2.20000,1.97600  #  21
*vertex,36.86000,2.20000,1.97600  #  22
*vertex,38.20000,2.20000,0.20000  #  23
*vertex,36.40000,2.20000,0.20000  #  24
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,6,7  #   1
*edges,9,11,2,7,8,23,3,13,14,12  #   2
*edges,10,24,23,8,9,18,16,15,17,18,9  #   3
*edges,5,5,4,24,9,10  #   4
*edges,4,1,5,10,6  #   5
*edges,5,7,6,10,9,8  #   6
*edges,7,5,1,2,11,13,3,4  #   7
*edges,4,13,11,12,14  #   8
*edges,10,17,19,22,21,20,19,17,15,16,18  #   9
*edges,4,19,20,21,22  #  10
*edges,4,4,3,23,24  #  11
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hallb,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,005  #   1 to to_bath_b:A6_hall
*surf,to_halla,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,33,004  #   2 to to_bath:A6_hall
*surf,A6_ba_fac,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,29,049  #   3 to A6_ba_fac:right_wlk
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,-1,000  #   4 similar+-  -1dC &   0W rad
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,35,001  #   5 to to_bath:A6_store
*surf,A1_bath_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,00,000  #   6 identical environment
*surf,A1_bath_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,00,000  #   7 identical environment
*surf,door_a,VERT,to_halla,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,33,011  #   8 to door_b:A6_hall
*surf,A6_ba_frame,VERT,A6_ba_fac,FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,29,050  #   9 to A6_ba_frame:right_wlk
*surf,A6_ba_glass,VERT,A6_ba_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,29,051  #  10 to A6_ba_glass:right_wlk
*surf,A6_ba_no_PIR,VERT,-,GRILL,EXTRACT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,29,052  #  11 to A6_ba_no_PIR:right_wlk
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 7,     3.78 0  # zone base list
