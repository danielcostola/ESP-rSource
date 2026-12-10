*Geometry 1.1,GEN,A6_balc # tag version, format, zone name
*date Thu Oct 19 15:41:30 2023  # latest file modification 
A6_balc describes balcony for A6
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,43.10000,8.10000,0.00000  #   1
*vertex,43.60000,8.10000,0.00000  #   2
*vertex,43.60000,8.10000,2.10000  #   3
*vertex,43.10000,8.10000,2.10000  #   4
*vertex,43.70000,8.10000,0.00000  #   5
*vertex,43.70000,8.10000,2.51500  #   6
*vertex,42.90000,8.10000,2.51500  #   7
*vertex,42.90000,8.10000,0.00000  #   8
*vertex,43.70000,4.60000,0.00000  #   9
*vertex,43.70000,4.60000,2.51500  #  10
*vertex,42.90000,7.50000,0.00000  #  11
*vertex,42.90000,7.50000,2.51500  #  12
*vertex,42.90000,5.20000,0.00000  #  13
*vertex,42.90000,5.20000,2.51500  #  14
*vertex,42.90000,5.70000,2.13600  #  15
*vertex,42.90000,6.90000,2.13600  #  16
*vertex,42.90000,6.90000,1.06800  #  17
*vertex,42.90000,5.70000,1.06800  #  18
*vertex,42.90000,4.60000,0.00000  #  19
*vertex,42.90000,4.60000,2.51500  #  20
*vertex,42.90000,5.86000,1.22800  #  21
*vertex,42.90000,5.86000,1.97600  #  22
*vertex,42.90000,6.74000,1.97600  #  23
*vertex,42.90000,6.74000,1.22800  #  24
*vertex,43.70000,8.10000,1.06800  #  25
*vertex,43.70000,4.60000,1.06800  #  26
*vertex,43.70000,4.76000,1.22800  #  27
*vertex,43.70000,7.94000,1.22800  #  28
*vertex,43.70000,7.94000,2.35500  #  29
*vertex,43.70000,4.76000,2.35500  #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,4,3  #   1
*edges,9,5,2,3,4,1,8,7,6,25  #   2
*edges,5,19,9,26,10,20  #   3
*edges,4,8,11,12,7  #   4
*edges,10,11,13,14,15,18,17,16,15,14,12  #   5
*edges,4,13,19,20,14  #   6
*edges,10,21,18,15,16,17,18,21,24,23,22  #   7
*edges,4,24,21,22,23  #   8
*edges,6,14,20,10,6,7,12  #   9
*edges,8,11,8,1,2,5,9,19,13  #  10
*edges,4,9,5,25,26  #  11
*edges,10,26,27,30,29,28,27,26,25,6,10  #  12
*edges,4,27,28,29,30  #  13
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,door_c,VERT,to_balc,DOOR,UNDERCUT,dbl_glz,DCF7671_06nb,ANOTHER,37,015  #   1 ||< door_c:A6_living
*surf,to_balc,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,37,009  #   2 ||< to_balc:A6_living
*surf,to_balcony,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,010,010  #   3 ||< to_balcony:A6_bed2
*surf,fac_struc,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,32,002  #   4 ||< fac_struc:A6_bed1
*surf,facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,32,003  #   5 ||< facade:A6_bed1
*surf,facade_strb,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,32,004  #   6 ||< facade_strb:A6_bed1
*surf,A6_be_frame,VERT,facade,FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,32,013  #   7 ||< A6_be_frame:A6_bed1
*surf,A6_be_glass,VERT,A6_be_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,32,014  #   8 ||< A6_be_glass:A6_bed1
*surf,A6_bal_top,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #   9 ||< identical environment
*surf,A6_bal_base,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #  10 ||< identical environment
*surf,A6_spandrel,VERT,-,-,-,PVC_fr_1.8u,OPAQUE,EXTERIOR,00,000  #  11 ||< external
*surf,A6_frame,VERT,-,-,-,PVC_fr_1.8u,OPAQUE,EXTERIOR,00,000  #  12 ||< external
*surf,A6_glass,VERT,A6_frame,C-WINDOW,SASH,dbl_glz,DCF7671_06nb,EXTERIOR,00,000  #  13 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 2.80 0  # zone base
