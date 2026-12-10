*Geometry 1.1,GEN,A2_balc # tag version, format, zone name
*date Mon Oct 16 09:20:01 2023  # latest file modification 
A2_balc describes balcony for A2
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,7.80000,9.90000,0.00000  #   1
*vertex,7.80000,11.50000,0.00000  #   2
*vertex,7.80000,11.50000,2.51500  #   3
*vertex,7.80000,9.90000,2.51500  #   4
*vertex,8.00000,9.90000,0.00000  #   5
*vertex,8.00000,9.90000,2.51500  #   6
*vertex,8.70000,9.90000,2.13600  #   7
*vertex,8.70000,9.90000,1.06800  #   8
*vertex,9.90000,9.90000,1.06800  #   9
*vertex,9.90000,9.90000,2.13600  #  10
*vertex,9.74000,9.90000,1.22800  #  11
*vertex,9.74000,9.90000,1.97600  #  12
*vertex,8.86000,9.90000,1.97600  #  13
*vertex,8.86000,9.90000,1.22800  #  14
*vertex,10.50000,10.80000,0.00000  #  15
*vertex,10.50000,10.70000,0.00000  #  16
*vertex,10.50000,10.70000,2.10000  #  17
*vertex,10.50000,10.10000,2.10000  #  18
*vertex,10.50000,10.10000,0.00000  #  19
*vertex,10.50000,9.90000,0.00000  #  20
*vertex,10.50000,9.90000,2.51500  #  21
*vertex,10.50000,10.80000,2.51500  #  22
*vertex,7.80000,11.50000,1.06800  #  23
*vertex,10.50000,10.80000,1.06800  #  24
*vertex,10.34512,10.84015,1.22800  #  25
*vertex,7.95488,11.45985,1.22800  #  26
*vertex,7.95488,11.45985,2.35500  #  27
*vertex,10.34512,10.84015,2.35500  #  28
# 
# tag, number of vertices followed by list of associated vert
*edges,5,2,1,4,3,23  #   1
*edges,10,5,20,21,6,7,10,9,8,7,6  #   2
*edges,10,11,9,10,7,8,9,11,14,13,12  #   3
*edges,4,14,11,12,13  #   4
*edges,9,16,15,24,22,21,20,19,18,17  #   5
*edges,4,19,16,17,18  #   6
*edges,4,1,5,6,4  #   7
*edges,7,20,5,1,2,15,16,19  #   8
*edges,5,4,6,21,22,3  #   9
*edges,10,24,25,28,27,26,25,24,23,3,22  #  10
*edges,4,15,2,23,24  #  11
*edges,4,25,26,27,28  #  12
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_balc,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,07,004  #   1 ||< to_balc:A1_kitchen
*surf,facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,12,005  #   2 ||< facade:A2_bed
*surf,A2_be_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,12,014  #   3 ||< A2_be_frame:A2_bed
*surf,A2_be_glass,VERT,A2_be_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,12,015  #   4 ||< A2_be_glass:A2_bed
*surf,liv_to_balc,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,13,007  #   5 ||< to_balc:A2_living
*surf,door_b,VERT,liv_to_balc,DOOR,UNDERCUT,single_glaz,SCF8783_06nb,ANOTHER,13,012  #   6 ||< door_b:A2_living
*surf,filler,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,00,000  #   7 ||< identical environment
*surf,A2_bal_floor,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #   8 ||< identical environment
*surf,A2_bal_ceil,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #   9 ||< identical environment
*surf,bal_frame,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  10 ||< external
*surf,bal_spandr,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  11 ||< external
*surf,bal_glass,VERT,bal_frame,C-WINDOW,SASH,single_glaz,SCF8783_06nb,EXTERIOR,00,000  #  12 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 3.38 0  # zone base
