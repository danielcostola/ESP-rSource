*Geometry 1.1,GEN,A1_balc # tag version, format, zone name
*date Mon Aug  5 17:45:03 2024  # latest file modification 
A1_balc describes balcony adj A1 bedrooms & lounge
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,0.30000,4.60000,0.00000  #   1
*vertex,0.30000,4.60000,2.51500  #   2
*vertex,1.10000,8.10000,0.00000  #   3
*vertex,1.10000,7.50000,0.00000  #   4
*vertex,1.10000,7.50000,2.51500  #   5
*vertex,1.10000,8.10000,2.51500  #   6
*vertex,1.10000,5.20000,0.00000  #   7
*vertex,1.10000,5.20000,2.51500  #   8
*vertex,1.10000,5.70000,2.13600  #   9
*vertex,1.10000,5.70000,1.06800  #  10
*vertex,1.10000,6.90000,1.06800  #  11
*vertex,1.10000,6.90000,2.13600  #  12
*vertex,1.10000,4.60000,0.00000  #  13
*vertex,1.10000,4.60000,2.51500  #  14
*vertex,1.10000,6.74000,1.22800  #  15
*vertex,1.10000,6.74000,1.97600  #  16
*vertex,1.10000,5.86000,1.97600  #  17
*vertex,1.10000,5.86000,1.22800  #  18
*vertex,0.30000,8.10000,0.00000  #  19
*vertex,0.40000,8.10000,0.00000  #  20
*vertex,0.40000,8.10000,2.10000  #  21
*vertex,0.90000,8.10000,2.10000  #  22
*vertex,0.90000,8.10000,0.00000  #  23
*vertex,0.30000,8.10000,2.51500  #  24
*vertex,0.30000,4.60000,1.06800  #  25
*vertex,0.30000,8.10000,1.06800  #  26
*vertex,0.30000,7.94000,1.22800  #  27
*vertex,0.30000,4.76000,1.22800  #  28
*vertex,0.30000,4.76000,2.35500  #  29
*vertex,0.30000,7.94000,2.35500  #  30
# 
# tag, number of vertices followed by list of associated vert
*edges,5,1,13,14,2,25  #   1
*edges,4,4,3,6,5  #   2
*edges,10,7,4,5,8,9,12,11,10,9,8  #   3
*edges,4,13,7,8,14  #   4
*edges,10,15,11,12,9,10,11,15,18,17,16  #   5
*edges,4,18,15,16,17  #   6
*edges,9,20,19,26,24,6,3,23,22,21  #   7
*edges,4,23,20,21,22  #   8
*edges,8,1,19,20,23,3,4,7,13  #   9
*edges,6,24,2,14,8,5,6  #  10
*edges,4,19,1,25,26  #  11
*edges,10,26,27,30,29,28,27,26,25,2,24  #  12
*edges,4,27,28,29,30  #  13
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,to_balcony,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,02,010  #   1 to to_balcony:A1_bed2
*surf,fac_struc,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,03,002  #   2 to fac_struc:A1_bed1
*surf,facade,VERT,-,-,-,MSF_cavity_wall_no_PIR,OPAQUE,ANOTHER,03,003  #   3 to facade:A1_bed1
*surf,facade_strb,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,03,004  #   4 to facade_strb:A1_bed1
*surf,frame,VERT,facade,F-FRAME,VENT,sash_fr55mm,OPAQUE,ANOTHER,03,013  #   5 to frame:A1_bed1
*surf,glaze,VERT,frame,C-WINDOW,CRACK,single_glaz,SCF8783_06nb,ANOTHER,03,014  #   6 to glaze:A1_bed1
*surf,to_balc,VERT,-,-,-,MSF_cav_wall_no_PIR_inv,OPAQUE,ANOTHER,08,009  #   7 to to_balc:A1_liv
*surf,door_c,VERT,to_balc,DOOR,UNDERCUT,single_glaz,SCF8783_06nb,ANOTHER,08,015  #   8 to door_c:A1_liv
*surf,A1_bal_floor,FLOR,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #   9 identical environment
*surf,A1_bal_ceil,CEIL,-,-,-,stair_and_steps,OPAQUE,SIMILAR,00,000  #  10 identical environment
*surf,spandrel,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,000,000  #  11 external
*surf,bal_frame,VERT,-,-,-,sash_fr55mm,OPAQUE,EXTERIOR,000,000  #  12 external
*surf,bal_glass,VERT,bal_frame,C-WINDOW,SASH,single_glaz,SCF8783_06nb,EXTERIOR,000,000  #  13 external
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 2.80 0  # zone base
