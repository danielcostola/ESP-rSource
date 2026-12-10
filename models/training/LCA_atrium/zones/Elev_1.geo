*Geometry 1.1,GEN,Elev_1 # tag version, format, zone name
*date Tue Jan 16 13:57:10 2024  # latest file modification 
Elev_1 describes a...
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,1.20000,7.20000,3.80000  #   1
*vertex,1.20000,11.30000,3.80000  #   2
*vertex,-0.10000,11.30000,3.80000  #   3
*vertex,-0.10000,7.20000,3.80000  #   4
*vertex,1.20000,7.20000,6.65000  #   5
*vertex,1.20000,11.30000,6.65000  #   6
*vertex,-0.10000,11.30000,6.65000  #   7
*vertex,-0.10000,7.20000,6.65000  #   8
*vertex,1.20000,7.20000,6.40000  #   9
*vertex,1.20000,11.30000,6.40000  #  10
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
*surf,l1_to_atria,VERT,-,-,-,Int_wall,OPAQUE,ANOTHER,004,020  #   1 ||< F1_west:F1_hall
*surf,l1_back,VERT,-,-,-,Facade_vent,OPAQUE,EXTERIOR,000,000  #   2 ||< external
*surf,l1_left,VERT,-,-,-,Facade_vent,OPAQUE,EXTERIOR,000,000  #   3 ||< external
*surf,l1_front,VERT,-,-,-,Facade_vent,OPAQUE,EXTERIOR,000,000  #   4 ||< external
*surf,l1-l2,CEIL,-,-,-,fictious,SC_8985_04nb,ANOTHER,08,06  #   5 ||< l1-l2:Elev_2
*surf,gr_l1,FLOR,-,-,-,fictious,SC_8985_04nb,ANOTHER,06,05  #   6 ||< Surf-5:Elev_0
*surf,fill_l1-l2,VERT,-,-,-,Int_wall,OPAQUE,SIMILAR,000,000  #   7 ||< identical environment
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,none  # no insolation requested
# 
*base_list 1 6,     5.33 0  # zone base list
