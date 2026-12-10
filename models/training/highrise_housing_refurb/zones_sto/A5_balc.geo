*Geometry 1.1,GEN,A5_balc # tag version, format, zone name
*date Thu Oct 19 16:39:27 2023  # latest file modification 
A5_balc describes balcony for A5
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,36.00000,9.90000,0.00000  #   1
*vertex,36.00000,9.90000,2.51500  #   2
*vertex,35.30000,9.90000,2.13600  #   3
*vertex,34.10000,9.90000,2.13600  #   4
*vertex,34.10000,9.90000,1.06800  #   5
*vertex,35.30000,9.90000,1.06800  #   6
*vertex,35.14000,9.90000,1.22800  #   7
*vertex,35.14000,9.90000,1.97600  #   8
*vertex,34.26000,9.90000,1.97600  #   9
*vertex,34.26000,9.90000,1.22800  #  10
*vertex,33.50000,10.70000,0.00000  #  11
*vertex,33.50000,10.80000,0.00000  #  12
*vertex,33.50000,10.80000,2.51500  #  13
*vertex,33.50000,9.90000,2.51500  #  14
*vertex,33.50000,9.90000,0.00000  #  15
*vertex,33.50000,10.10000,0.00000  #  16
*vertex,33.50000,10.10000,2.10000  #  17
*vertex,33.50000,10.70000,2.10000  #  18
*vertex,36.20000,11.50000,0.00000  #  19
*vertex,36.20000,9.90000,0.00000  #  20
*vertex,36.20000,9.90000,2.51500  #  21
*vertex,36.20000,11.50000,2.51500  #  22
*vertex,33.50000,10.80000,1.06800  #  23
*vertex,36.20000,11.50000,1.06800  #  24
*vertex,36.04512,11.45985,1.22800  #  25
*vertex,33.65488,10.84016,1.22800  #  26
*vertex,33.65488,10.84016,2.35500  #  27
*vertex,36.04512,11.45985,2.35500  #  28
# 
# tag, number of vertices followed by list of associated vert
*edges,10,15,1,2,3,6,5,4,3,2,14  #   1
*edges,10,7,6,3,4,5,6,7,10,9,8  #   2
*edges,4,10,7,8,9  #   3
*edges,9,12,11,18,17,16,15,14,13,23  #   4
*edges,4,11,16,17,18  #   5
*edges,5,20,19,24,22,21  #   6
*edges,4,1,20,21,2  #   7
*edges,5,14,2,21,22,13  #   8
*edges,7,20,1,15,16,11,12,19  #   9
*edges,4,19,12,23,24  #  10
*edges,10,24,25,28,27,26,25,24,23,13,22  #  11
*edges,4,25,26,27,28  #  12
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,facade,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,041,005  #   1 ||< facade:A5_bed
*surf,A5_be_frame,VERT,facade,F-FRAME,VENT,PVC_fr_1.8u,OPAQUE,ANOTHER,41,014  #   2 ||< A5_be_frame:A5_bed
*surf,A5_be_glass,VERT,A5_be_frame,C-WINDOW,CRACK,dbl_glz,DCF7671_06nb,ANOTHER,41,015  #   3 ||< A5_be_glass:A5_bed
*surf,to_balc,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,42,007  #   4 ||< to_balc:A5_living
*surf,door_b,VERT,to_balc,DOOR,UNDERCUT,dbl_glz,DCF7671_06nb,ANOTHER,42,012  #   5 ||< door_b:A5_living
*surf,A6_to_balc,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,ANOTHER,36,004  #   6 ||< to_balc:A6_kitchen
*surf,fill_a,VERT,-,-,-,MSF_cavity_wall_unfilled,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
*surf,A5_bal_top,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #   8 ||< identical environment
*surf,A5_bal_base,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,000,000  #   9 ||< identical environment
*surf,A5_spandr,VERT,-,-,-,PVC_fr_1.8u,OPAQUE,EXTERIOR,00,000  #  10 ||< external
*surf,A5_bal_frame,VERT,-,-,-,PVC_fr_1.8u,OPAQUE,EXTERIOR,00,000  #  11 ||< external
*surf,A5_bal_glas,VERT,A5_bal_frame,C-WINDOW,SASH,dbl_glz,DCF7671_06nb,EXTERIOR,00,000  #  12 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 3.38 0  # zone base
