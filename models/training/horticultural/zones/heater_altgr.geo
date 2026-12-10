*Geometry 1.1,GEN,heater # tag version, format, zone name
*date Tue Apr 30 16:47:01 2024  # latest file modification 
heater describes a thin zone used for heat injection
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,0.10000,0.00000,-0.50000  #   1
*vertex,7.10000,0.00000,-0.50000  #   2
*vertex,7.10000,14.28000,-0.50000  #   3
*vertex,0.10000,14.28000,-0.50000  #   4
*vertex,0.10000,0.00000,-0.30000  #   5
*vertex,7.10000,0.00000,-0.30000  #   6
*vertex,7.10000,14.28000,-0.30000  #   7
*vertex,0.10000,14.28000,-0.30000  #   8
*vertex,3.60000,0.00000,-0.30000  #   9
*vertex,3.60000,14.28000,-0.30000  #  10
*vertex,7.10000,4.00000,-0.30000  #  11
*vertex,7.10000,10.28000,-0.30000  #  12
*vertex,0.10000,4.00000,-0.30000  #  13
*vertex,0.10000,10.28000,-0.30000  #  14
*vertex,3.60000,4.00000,-0.30000  #  15
*vertex,3.60000,10.28000,-0.30000  #  16
# 
# tag, number of vertices followed by list of associated vert
*edges,5,1,2,6,9,5  #   1
*edges,6,2,3,7,12,11,6  #   2
*edges,6,4,1,5,13,14,8  #   3
*edges,4,5,9,15,13  #   4
*edges,4,1,4,3,2  #   5
*edges,4,9,6,11,15  #   6
*edges,5,3,4,8,10,7  #   7
*edges,4,13,15,16,14  #   8
*edges,4,14,16,10,8  #   9
*edges,4,15,11,12,16  #  10
*edges,4,16,12,7,10  #  11
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,edge_front,VERT,-,FRAME,CRACK,insul_frame,OPAQUE,ADIABATIC,000,000  #   1 ||< adiabatic
*surf,edge_r,VERT,-,-,-,insul_frame,OPAQUE,ADIABATIC,000,000  #   2 ||< adiabatic
*surf,edge_left,VERT,-,-,-,insul_frame,OPAQUE,ADIABATIC,000,000  #   3 ||< adiabatic
*surf,upper_l,CEIL,-,-,-,earthalt_0.5m_inv,OPAQUE,ANOTHER,001,021  #   4 ||< base_l:end_z
*surf,Base,FLOR,-,-,-,earth1.0m,OPAQUE,GROUND,01,0  #   5 ||< ground profile  1
*surf,upper_r,CEIL,-,-,-,earthalt_0.5m_inv,OPAQUE,ANOTHER,001,020  #   6 ||< base_r:end_z
*surf,edge_back,VERT,-,-,-,insul_frame,OPAQUE,ADIABATIC,000,000  #   7 ||< adiabatic
*surf,upper_lc,CEIL,-,-,-,earthalt_0.5m_inv,OPAQUE,ANOTHER,003,021  #   8 ||< base_l:mid_z
*surf,upper_ld,CEIL,-,-,-,earthalt_0.5m_inv,OPAQUE,ANOTHER,004,021  #   9 ||< base_l:other_end_z
*surf,upper_rc,CEIL,-,-,-,earthalt_0.5m_inv,OPAQUE,ANOTHER,003,020  #  10 ||< base_r:mid_z
*surf,upper_rd,CEIL,-,-,-,earthalt_0.5m_inv,OPAQUE,ANOTHER,004,020  #  11 ||< base_r:other_end_z
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 0 99.96 0  # zone base
