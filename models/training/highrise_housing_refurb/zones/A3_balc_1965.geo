*Geometry 1.1,GEN,A3_balc # tag version, format, zone name
*date Mon Oct 16 09:20:03 2023  # latest file modification 
A3_balc describes balcony for flat A3
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,17.10000,9.90000,0.00000  #   1
*vertex,17.10000,10.60000,0.00000  #   2
*vertex,17.10000,10.60000,2.10000  #   3
*vertex,17.10000,9.90000,2.10000  #   4
*vertex,17.10000,9.80000,0.00000  #   5
*vertex,17.10000,10.80000,0.00000  #   6
*vertex,17.10000,10.80000,2.51500  #   7
*vertex,17.10000,9.80000,2.51500  #   8
*vertex,19.00000,9.80000,1.06800  #   9
*vertex,18.84000,9.80000,1.22800  #  10
*vertex,18.84000,9.80000,1.97600  #  11
*vertex,17.86000,9.80000,1.97600  #  12
*vertex,17.86000,9.80000,1.22800  #  13
*vertex,17.70000,9.80000,1.06800  #  14
*vertex,17.70000,9.80000,2.13600  #  15
*vertex,19.00000,9.80000,2.13600  #  16
*vertex,19.80000,9.80000,0.00000  #  17
*vertex,19.80000,9.80000,2.51500  #  18
*vertex,20.00000,10.70000,0.00000  #  19
*vertex,20.00000,9.80000,0.00000  #  20
*vertex,20.00000,9.80000,2.51500  #  21
*vertex,20.00000,10.70000,2.51500  #  22
*vertex,20.00000,10.80000,0.00000  #  23
*vertex,20.00000,10.80000,2.51500  #  24
*vertex,17.10000,10.80000,1.06800  #  25
*vertex,20.00000,10.80000,1.06800  #  26
*vertex,19.84000,10.80000,1.22800  #  27
*vertex,17.26000,10.80000,1.22800  #  28
*vertex,17.26000,10.80000,2.35500  #  29
*vertex,19.84000,10.80000,2.35500  #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,4,2,1,4,3  #   1
*edges,9,1,5,8,7,25,6,2,3,4  #   2
*edges,10,10,9,16,15,14,9,10,13,12,11  #   3
*edges,4,13,10,11,12  #   4
*edges,10,5,17,18,8,15,16,9,14,15,8  #   5
*edges,4,20,19,22,21  #   6
*edges,4,17,20,21,18  #   7
*edges,8,20,17,5,1,2,6,23,19  #   8
*edges,6,8,18,21,22,24,7  #   9
*edges,5,19,23,26,24,22  #  10
*edges,10,26,27,30,29,28,27,26,25,7,24  #  11
*edges,4,23,6,25,26  #  12
*edges,4,27,28,29,30  #  13
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,balc_door,VERT,to_balc,DOOR,UNDERCUT,door,OPAQUE,ANOTHER,18,014  #   1 ||< balc_door:A3_living
*surf,to_balc,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,18,006  #   2 ||< to_balc:A3_living
*surf,A3_be_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,17,013  #   3 ||< A3_be_frame:A3_bedroom
*surf,A3_be_glass,VERT,A3_be_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,17,014  #   4 ||< A3_be_glass:A3_bedroom
*surf,facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,17,006  #   5 ||< facade:A3_bedroom
*surf,to_balc_a3,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,19,006  #   6 ||< to_balc_a3:drying
*surf,filler,VERT,-,-,-,struc wall between flats,OPAQUE,SIMILAR,00,000  #   7 ||< identical environment
*surf,A3_bal_base,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #   8 ||< identical environment
*surf,A3_bal_ceil,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #   9 ||< identical environment
*surf,fac_corner,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  10 ||< external
*surf,bal_frame,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  11 ||< external
*surf,bal_spand,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  12 ||< external
*surf,bal_glass,VERT,bal_frame,C-WINDOW,SASH,single_glaz,SCF8783_06nb,EXTERIOR,00,000  #  13 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 2.90 0  # zone base
