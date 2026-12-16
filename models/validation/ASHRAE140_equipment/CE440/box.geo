*Geometry 1.1,GEN,box # tag version, format, zone name
*date Tue Dec 15 12:00:00 2026  # latest file modification
HVAC BESTEST E300 near-adiabatic zone 14x14x3 m
*vertex,0.0,0.0,0.0  #   1
*vertex,14.0,0.0,0.0  #   2
*vertex,14.0,14.0,0.0  #   3
*vertex,0.0,14.0,0.0  #   4
*vertex,0.0,0.0,3.0  #   5
*vertex,14.0,0.0,3.0  #   6
*vertex,14.0,14.0,3.0  #   7
*vertex,0.0,14.0,3.0  #   8
*edges,4,1,2,6,5  #  1
*edges,4,2,3,7,6  #  2
*edges,4,3,4,8,7  #  3
*edges,4,4,1,5,8  #  4
*edges,4,5,6,7,8  #  5
*edges,4,1,4,3,2  #  6
*surf,South,VERT,-,-,-,adiab_wall,OPAQUE,EXTERIOR,0,0  #   1
*surf,East,VERT,-,-,-,adiab_wall,OPAQUE,EXTERIOR,0,0  #   2
*surf,North,VERT,-,-,-,adiab_wall,OPAQUE,EXTERIOR,0,0  #   3
*surf,West,VERT,-,-,-,adiab_wall,OPAQUE,EXTERIOR,0,0  #   4
*surf,Roof,CEIL,-,-,-,adiab_roof,OPAQUE,EXTERIOR,0,0  #   5
*surf,Floor,FLOR,-,-,-,adiab_flor,OPAQUE,EXTERIOR,0,0  #   6
*insol,3,0,0,0  # default insolation distribution
*shad_calc,none  # no temporal shading requested
*insol_calc,none  # no insolation requested
*base_list,1,6,   196.00 0  # zone base list
