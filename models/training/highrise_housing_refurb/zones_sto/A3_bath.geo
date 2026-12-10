*Geometry 1.1,GEN,A3_bath # tag version, format, zone name
*date Thu Oct 19 15:25:45 2023  # latest file modification 
A3_bath describes bathroom adj walkway in Apt 3
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,16.60000,2.20000,0.00000  #   1
*vertex,18.40000,2.20000,0.00000  #   2
*vertex,18.40000,4.20000,0.00000  #   3
*vertex,17.00000,4.20000,0.00000  #   4
*vertex,17.00000,3.50000,0.00000  #   5
*vertex,16.60000,3.50000,0.00000  #   6
*vertex,16.60000,2.20000,2.51500  #   7
*vertex,18.40000,2.20000,2.51500  #   8
*vertex,18.40000,4.20000,2.51500  #   9
*vertex,17.00000,4.20000,2.51500  #  10
*vertex,17.00000,3.50000,2.51500  #  11
*vertex,16.60000,3.50000,2.51500  #  12
*vertex,17.70000,4.20000,0.00000  #  13
*vertex,17.70000,4.20000,2.10000  #  14
*vertex,17.20000,4.20000,0.00000  #  15
*vertex,17.20000,4.20000,2.10000  #  16
*vertex,16.80000,2.20000,1.36800  #  17
*vertex,16.80000,2.20000,2.13600  #  18
*vertex,18.10000,2.20000,1.36800  #  19
*vertex,18.10000,2.20000,2.13600  #  20
*vertex,16.96000,2.20000,1.52800  #  21
*vertex,17.94000,2.20000,1.52800  #  22
*vertex,17.94000,2.20000,1.97600  #  23
*vertex,16.96000,2.20000,1.97600  #  24
*vertex,16.60000,2.20000,0.20000  #  25
*vertex,18.40000,2.20000,0.20000  #  26
# 
# tag, number of vertices followed by list of associated vert
*edges,10,25,26,8,7,18,20,19,17,18,7  #   1
*edges,5,2,3,9,8,26  #   2
*edges,8,3,13,14,16,15,4,10,9  #   3
*edges,4,4,5,11,10  #   4
*edges,4,5,6,12,11  #   5
*edges,5,6,1,25,7,12  #   6
*edges,6,7,8,9,10,11,12  #   7
*edges,8,1,6,5,4,15,13,3,2  #   8
*edges,4,13,15,16,14  #   9
*edges,10,17,21,24,23,22,21,17,19,20,18  #  10
*edges,4,21,22,23,24  #  11
*edges,4,1,2,26,25  #  12
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_walk,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,22,009  #   1 ||< to_a3_bath:left_galery
*surf,to_hall_a,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,16,014  #   2 ||< to_bath_b:A3_hall
*surf,to_hall_b,VERT,-,-,-,interior_siporex,OPAQUE,ANOTHER,16,013  #   3 ||< to_bath_a:A3_hall
*surf,to_linen_a,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   4 ||< identical environment
*surf,to_linen_b,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   5 ||< identical environment
*surf,to_chase,VERT,-,-,-,interior_siporex,OPAQUE,SIMILAR,000,000  #   6 ||< similar+-  -1dC &   0W rad
*surf,A3_bath_ceil,CEIL,-,-,-,struc_ceil_to_floor,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
*surf,A3_bath_flr,FLOR,-,-,-,struc_floor_to_ceil,OPAQUE,SIMILAR,000,000  #   8 ||< identical environment
*surf,door_a,VERT,to_hall_b,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,16,019  #   9 ||< door_a:A3_hall
*surf,A3_ba_frame,VERT,to_walk,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,22,043  #  10 ||< A3_ba_frame:left_galery
*surf,A3_ba_glass,VERT,A3_ba_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,22,044  #  11 ||< A3_ba_glass:left_galery
*surf,A3_ba_noPIR,VERT,-,GRILL,EXTRACT,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,22,048  #  12 ||< A3_ba_noPIR:left_galery
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 8,     3.32 0  # zone base list
