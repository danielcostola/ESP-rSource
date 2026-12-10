*Geometry 1.1,GEN,A1_bath # tag version, format, zone name
*date Mon Aug  5 16:53:44 2024  # latest file modification 
A1_bath describes bathroom in Apt 1 adj walkway
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,6.20000,4.30000,0.00000  #   1
*vertex,5.80000,4.30000,0.00000  #   2
*vertex,5.80000,2.20000,0.00000  #   3
*vertex,7.60000,2.20000,0.00000  #   4
*vertex,7.60000,4.30000,0.00000  #   5
*vertex,6.20000,4.30000,2.51500  #   6
*vertex,5.80000,4.30000,2.51500  #   7
*vertex,5.80000,2.20000,2.51500  #   8
*vertex,7.60000,2.20000,2.51500  #   9
*vertex,7.60000,4.30000,2.51500  #  10
*vertex,5.80000,3.50000,0.00000  #  11
*vertex,5.80000,3.50000,2.10000  #  12
*vertex,5.80000,2.90000,0.00000  #  13
*vertex,5.80000,2.90000,2.10000  #  14
*vertex,6.10000,2.20000,1.36800  #  15
*vertex,6.10000,2.20000,2.13600  #  16
*vertex,7.30000,2.20000,1.36800  #  17
*vertex,7.30000,2.20000,2.13600  #  18
*vertex,6.26000,2.20000,1.52800  #  19
*vertex,7.14000,2.20000,1.52800  #  20
*vertex,7.14000,2.20000,1.97600  #  21
*vertex,6.26000,2.20000,1.97600  #  22
*vertex,5.80000,2.20000,0.20000  #  23
*vertex,7.60000,2.20000,0.20000  #  24
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,7,6  #   1
*edges,9,2,11,12,14,13,3,23,8,7  #   2
*edges,10,23,24,9,18,17,15,16,18,9,8  #   3
*edges,5,4,5,10,9,24  #   4
*edges,4,5,1,6,10  #   5
*edges,5,6,7,8,9,10  #   6
*edges,5,1,5,4,3,2  #   7
*edges,4,11,13,14,12  #   8
*edges,10,15,19,22,21,20,19,15,17,18,16  #   9
*edges,4,19,20,21,22  #  10
*edges,4,3,4,24,23  #  11
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_hallb,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,006  #   1 to to_bath_b:A1_hall
*surf,to_halla,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,04,005  #   2 to to_bath:A1_hall
*surf,to_walkway,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,22,018  #   3 to to_a1_bath:left_galery
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 similar+-  -1dC &   0W rad
*surf,to_store,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,06,001  #   5 to to_bath:A1_store
*surf,A1_bath_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   6 identical environment
*surf,A1_bath_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   7 identical environment
*surf,door_a,VERT,to_halla,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,04,015  #   8 to door_b:A1_hall
*surf,frame_batha,VERT,to_walkway,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,22,032  #   9 to frame_batha:left_galery
*surf,gla_bath_a1,VERT,frame_batha,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,22,033  #  10 to gla_bath_a1:left_galery
*surf,A1_ba_noPIR,VERT,-,GRILL,EXTRACT,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,22,034  #  11 to A1_ba_noPIR:left_galery
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 7,     3.78 0  # zone base list
