*Geometry 1.1,GEN,plenum # tag version, format, zone name
*date Mon Dec  4 16:39:46 2023  # latest file modification 
plenum is over the one bed 400 zone
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,7.20000,4.30000,2.70000  #   1
*vertex,0.00000,0.00000,3.25000  #   2
*vertex,7.20000,0.00000,3.25000  #   3
*vertex,7.20000,4.30000,3.25000  #   4
*vertex,0.00000,4.30000,3.25000  #   5
*vertex,7.20000,0.60000,2.70000  #   6
*vertex,0.40000,0.40000,2.70000  #   7
*vertex,0.40000,4.30000,2.70000  #   8
*vertex,3.60000,0.40000,2.70000  #   9
*vertex,3.60000,4.30000,2.70000  #  10
*vertex,3.60000,0.60000,2.70000  #  11
*vertex,3.60000,0.40000,2.75000  #  12
*vertex,3.60000,0.00000,2.75000  #  13
*vertex,0.40000,0.40000,2.75000  #  14
*vertex,0.40000,4.30000,2.75000  #  15
*vertex,0.00000,0.00000,2.75000  #  16
*vertex,0.00000,4.30000,2.75000  #  17
*vertex,3.60000,0.60000,2.75000  #  18
*vertex,7.20000,0.60000,2.75000  #  19
*vertex,7.20000,0.00000,2.75000  #  20
*vertex,7.20000,0.00000,2.70000  #  21
*vertex,10.80000,0.00000,2.70000  #  22
*vertex,10.80000,0.60000,2.70000  #  23
*vertex,7.20000,0.40000,2.70000  #  24
*vertex,7.20000,1.20000,2.70000  #  25
*vertex,10.80000,1.20000,2.70000  #  26
*vertex,10.80000,4.30000,2.70000  #  27
*vertex,10.80000,0.60000,2.75000  #  28
*vertex,10.80000,1.20000,2.75000  #  29
*vertex,7.20000,1.20000,2.75000  #  30
*vertex,7.20000,1.00000,2.75000  #  31
*vertex,7.20000,1.00000,2.70000  #  32
*vertex,10.80000,0.00000,3.25000  #  33
*vertex,10.80000,4.30000,3.25000  #  34
# 
# tag, number of vertices followed by list of associated vert
*edges,5,16,13,20,3,2  #   1
*edges,7,1,10,8,15,17,5,4  #   2
*edges,4,17,16,2,5  #   3
*edges,4,2,3,4,5  #   4
*edges,5,9,7,8,10,11  #   5
*edges,6,6,11,10,1,25,32  #   6
*edges,4,7,9,12,14  #   7
*edges,4,8,7,14,15  #   8
*edges,6,13,16,17,15,14,12  #   9
*edges,4,11,6,19,18  #  10
*edges,4,9,11,18,12  #  11
*edges,5,20,13,12,18,19  #  12
*edges,5,22,21,24,6,23  #  13
*edges,4,26,25,1,27  #  14
*edges,5,28,19,31,30,29  #  15
*edges,4,23,6,19,28  #  16
*edges,4,25,26,29,30  #  17
*edges,6,32,25,30,31,19,6  #  18
*edges,5,21,22,33,3,20  #  19
*edges,8,22,23,28,29,26,27,34,33  #  20
*edges,4,27,1,4,34  #  21
*edges,4,3,33,34,4  #  22
*edges,5,24,21,20,19,6  #  23
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,exterior,VERT,-,-,-,ext_wall_a,OPAQUE,EXTERIOR,00,000  #   1 ||< external
*surf,to_passage,VERT,-,-,-,alum_insu,OPAQUE,SIMILAR,00,00  #   2 ||< identical environment
*surf,side_other_b,VERT,-,-,-,ptn_type_d,OPAQUE,SIMILAR,00,00  #   3 ||< identical environment
*surf,upper_main,CEIL,-,-,-,struc_ceil,OPAQUE,SIMILAR,00,00  #   4 ||< identical environment
*surf,ceiling,FLOR,-,-,-,susp_ceil,OPAQUE,ANOTHER,01,005  #   5 ||< ceiling:one_bed_400
*surf,ceil_600,FLOR,-,-,-,susp_ceil,OPAQUE,ANOTHER,04,012  #   6 ||< ceil_600:one_bed_600
*surf,back_a_edge,VERT,-,-,-,alum_insu,OPAQUE,ANOTHER,05,003  #   7 ||< back_a_edge:rad_400
*surf,back_b_edge,VERT,-,-,-,alum_insu,OPAQUE,ANOTHER,05,004  #   8 ||< back_b_edge:rad_400
*surf,upper,FLOR,-,-,-,alum_insu,OPAQUE,ANOTHER,05,007  #   9 ||< upper:rad_400
*surf,back_edge,VERT,-,-,-,alum_insu,OPAQUE,ANOTHER,06,003  #  10 ||< back_edge:rad_600
*surf,left_edge,VERT,-,-,-,alum_insu,OPAQUE,SIMILAR,000,000  #  11 ||< identical environment
*surf,upper,FLOR,-,-,-,alum_insu,OPAQUE,ANOTHER,06,006  #  12 ||< upper:rad_600
*surf,facade_ceil,FLOR,-,-,-,susp_ceil,OPAQUE,ANOTHER,07,038  #  13 ||< facade_ceil:alt_rm_600
*surf,back_ceiling,FLOR,-,-,-,susp_ceil,OPAQUE,ANOTHER,07,039  #  14 ||< back_ceiling:alt_rm_600
*surf,upper_alt,FLOR,-,-,-,alum_insu,OPAQUE,ANOTHER,08,006  #  15 ||< upper:alt_rad_600
*surf,front_edge,VERT,-,-,-,alum_insu,OPAQUE,SIMILAR,000,000  #  16 ||< identical environment
*surf,back_edge_al,VERT,-,-,-,alum_insu,OPAQUE,ANOTHER,08,003  #  17 ||< back_edge:alt_rad_600
*surf,left_edge_al,VERT,-,-,-,alum_insu_i,OPAQUE,SIMILAR,00,000  #  18 ||< identical environment
*surf,alt_facade,VERT,-,-,-,ext_wall_a,OPAQUE,EXTERIOR,00,000  #  19 ||< external
*surf,to_other,VERT,-,-,-,ptn_type_d,OPAQUE,SIMILAR,000,000  #  20 ||< identical environment
*surf,alt_back,VERT,-,-,-,ptn_type_d,OPAQUE,SIMILAR,000,000  #  21 ||< identical environment
*surf,alt_upper,CEIL,-,-,-,struc_ceil,OPAQUE,SIMILAR,000,000  #  22 ||< identical environment
*surf,end_of_600,VERT,-,-,-,alum_insu,OPAQUE,SIMILAR,000,000  #  23 ||< identical environment
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 15.48 1  # zone base
