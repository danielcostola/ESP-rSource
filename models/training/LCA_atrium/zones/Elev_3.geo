*Geometry 1.1,GEN,Elev_3 # tag version, format, zone name
*date Tue Jan 16 14:00:52 2024  # latest file modification 
Elev_3 describes a...
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,1.20000,7.20000,9.50000  #   1
*vertex,1.20000,11.30000,9.50000  #   2
*vertex,-0.10000,11.30000,9.50000  #   3
*vertex,-0.10000,7.20000,9.50000  #   4
*vertex,1.20000,7.20000,12.35000  #   5
*vertex,1.20000,11.30000,12.35000  #   6
*vertex,-0.10000,11.30000,12.35000  #   7
*vertex,-0.10000,7.20000,12.35000  #   8
*vertex,1.20000,7.20000,12.10000  #   9
*vertex,1.20000,11.30000,12.10000  #  10
# 
# tag, number of vertices followed by list of associated vert
*edges,4,1,2,10,9  #   1
*edges,5,2,3,7,6,10  #   2
*edges,4,3,4,8,7  #   3
*edges,5,4,1,9,5,8  #   4
*edges,4,5,6,7,8  #   5
*edges,4,1,4,3,2  #   6
*edges,4,9,10,6,5  #   7
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,l3_to_atria,VERT,-,-,-,Int_wall,OPAQUE,ANOTHER,002,020  #   1 ||< F3_west:F3_hall
*surf,l3_back,VERT,-,-,-,Facade_vent,OPAQUE,EXTERIOR,000,000  #   2 ||< external
*surf,l3_left,VERT,-,-,-,Facade_vent,OPAQUE,EXTERIOR,000,000  #   3 ||< external
*surf,l3_front,VERT,-,-,-,Facade_vent,OPAQUE,EXTERIOR,000,000  #   4 ||< external
*surf,l3-l4,CEIL,-,-,-,fictious,SC_8985_04nb,ANOTHER,10,06  #   5 ||< l3-l4:Elev_4
*surf,l2-l3,FLOR,-,-,-,fictious,SC_8985_04nb,ANOTHER,08,05  #   6 ||< l2-l3:Elev_2
*surf,fill_l3-l4,VERT,-,-,-,Int_wall,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 6,     5.33 0  # zone base list
