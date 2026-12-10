*Geometry 1.1,GEN,A4_balc # tag version, format, zone name
*date Mon Oct 16 09:22:17 2023  # latest file modification 
A4_balc describes balcony for A4
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,26.50000,9.80000,0.00000  #   1
*vertex,24.20000,9.80000,0.00000  #   2
*vertex,24.20000,9.80000,2.51500  #   3
*vertex,26.50000,9.80000,2.51500  #   4
*vertex,26.10000,9.80000,2.13600  #   5
*vertex,24.90000,9.80000,2.13600  #   6
*vertex,24.90000,9.80000,1.06800  #   7
*vertex,26.10000,9.80000,1.06800  #   8
*vertex,25.94000,9.80000,1.22800  #   9
*vertex,25.94000,9.80000,1.97600  #  10
*vertex,25.06000,9.80000,1.97600  #  11
*vertex,25.06000,9.80000,1.22800  #  12
*vertex,26.90000,10.70000,0.00000  #  13
*vertex,26.90000,10.60000,0.00000  #  14
*vertex,26.90000,10.60000,2.10000  #  15
*vertex,26.90000,10.00000,2.10000  #  16
*vertex,26.90000,10.00000,0.00000  #  17
*vertex,26.90000,9.80000,0.00000  #  18
*vertex,26.90000,9.80000,2.51500  #  19
*vertex,26.90000,10.70000,2.51500  #  20
*vertex,24.00000,9.80000,0.00000  #  21
*vertex,24.00000,10.70000,0.00000  #  22
*vertex,24.00000,10.70000,2.51500  #  23
*vertex,24.00000,9.80000,2.51500  #  24
*vertex,26.90000,10.70000,1.06800  #  25
*vertex,24.00000,10.70000,1.06800  #  26
*vertex,26.74000,10.70000,1.22800  #  27
*vertex,24.16000,10.70000,1.22800  #  28
*vertex,24.16000,10.70000,2.35500  #  29
*vertex,26.74000,10.70000,2.35500  #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,10,2,1,4,5,8,7,6,5,4,3  #   1
*edges,10,9,8,5,6,7,8,9,12,11,10  #   2
*edges,4,12,9,10,11  #   3
*edges,9,14,13,25,20,19,18,17,16,15  #   4
*edges,4,17,14,15,16  #   5
*edges,5,22,21,24,23,26  #   6
*edges,4,21,2,3,24  #   7
*edges,4,1,18,19,4  #   8
*edges,8,22,13,14,17,18,1,2,21  #   9
*edges,7,20,23,24,3,4,19,19  #  10
*edges,4,13,22,26,25  #  11
*edges,10,25,27,30,29,28,27,25,26,23,20  #  12
*edges,4,27,28,29,30  #  13
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,27,006  #   1 ||< facade:A4_bedroom
*surf,A4_be_frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,27,014  #   2 ||< A4_be_frame:A4_bedroom
*surf,A4_be_glass,VERT,A4_be_frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,27,015  #   3 ||< A4_be_glass:A4_bedroom
*surf,to_balc,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,28,006  #   4 ||< to_balc:A4_lounge
*surf,door_a,VERT,to_balc,DOOR,UNDERCUT,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,28,011  #   5 ||< door_a:A4_lounge
*surf,to_balc_a4,VERT,-,-,-,struc wall between flats,OPAQUE,ANOTHER,19,004  #   6 ||< to_balc_a4:drying
*surf,fill_a,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,SIMILAR,00,000  #   7 ||< identical environment
*surf,fill_b,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,SIMILAR,00,000  #   8 ||< identical environment
*surf,A4_bal_base,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #   9 ||< identical environment
*surf,A4_bal_top,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  10 ||< identical environment
*surf,A4_spandrel,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  11 ||< external
*surf,A4_frame,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,00,000  #  12 ||< external
*surf,A4_glass,VERT,A4_frame,C-WINDOW,SASH,single_glaz,SCF8783_06nb,EXTERIOR,00,000  #  13 ||< external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 2.61 0  # zone base
