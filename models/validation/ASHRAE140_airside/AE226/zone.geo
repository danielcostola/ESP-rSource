*Geometry 1.1,GEN,zone # tag version, format, zone name
*date Tue Dec 15 12:00:00 2026  # latest file modification
AE zone 8x6x2.7 m adiabatic
*vertex,0.0,0.0,0.0  #   1
*vertex,8.0,0.0,0.0  #   2
*vertex,8.0,6.0,0.0  #   3
*vertex,0.0,6.0,0.0  #   4
*vertex,0.0,0.0,2.7  #   5
*vertex,8.0,0.0,2.7  #   6
*vertex,8.0,6.0,2.7  #   7
*vertex,0.0,6.0,2.7  #   8
*edges,4,1,2,6,5  #  1
*edges,4,2,3,7,6  #  2
*edges,4,3,4,8,7  #  3
*edges,4,4,1,5,8  #  4
*edges,4,5,6,7,8  #  5
*edges,4,1,4,3,2  #  6
*surf,S1,VERT,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   1
*surf,S2,VERT,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   2
*surf,S3,VERT,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   3
*surf,S4,VERT,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   4
*surf,S5,CEIL,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   5
*surf,S6,FLOR,-,-,-,adiab,OPAQUE,ADIABATIC,0,0  #   6
*insol,3,0,0,0  # default insolation distribution
*shad_calc,none  # no temporal shading requested
*insol_calc,none  # no insolation requested
*base_list,1,6,    48.00 0  # zone base list
