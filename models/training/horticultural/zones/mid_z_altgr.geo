*Geometry 1.1,GEN,mid_z # tag version, format, zone name
*date Tue Apr 30 16:46:35 2024  # latest file modification 
mid_z describes a centre zone of a polytunnel
# tag, X co-ord, Y co-ord, Z co-ord
*vertex,0.10000,4.00000,0.00000  #   1
*vertex,7.00000,4.00000,0.00000  #   2
*vertex,3.60000,4.00000,0.00000  #   3
*vertex,0.10000,4.00000,0.50000  #   4
*vertex,0.20000,4.00000,1.00000  #   5
*vertex,0.50000,4.00000,1.50000  #   6
*vertex,1.00000,4.00000,2.10000  #   7
*vertex,1.50000,4.00000,2.45000  #   8
*vertex,2.00000,4.00000,2.70000  #   9
*vertex,2.50000,4.00000,2.81000  #  10
*vertex,3.00000,4.00000,2.90000  #  11
*vertex,3.50000,4.00000,2.95000  #  12
*vertex,4.00000,4.00000,2.90000  #  13
*vertex,4.50000,4.00000,2.81000  #  14
*vertex,5.00000,4.00000,2.70000  #  15
*vertex,5.50000,4.00000,2.50000  #  16
*vertex,6.00000,4.00000,2.15000  #  17
*vertex,6.50000,4.00000,1.60000  #  18
*vertex,6.90000,4.00000,1.00000  #  19
*vertex,7.00000,4.00000,0.50000  #  20
*vertex,0.10000,10.28000,0.00000  #  21
*vertex,3.60000,10.28000,0.00000  #  22
*vertex,7.00000,10.28000,0.00000  #  23
*vertex,7.00000,10.28000,0.50000  #  24
*vertex,6.90000,10.28000,1.00000  #  25
*vertex,6.50000,10.28000,1.60000  #  26
*vertex,6.00000,10.28000,2.15000  #  27
*vertex,5.50000,10.28000,2.50000  #  28
*vertex,5.00000,10.28000,2.70000  #  29
*vertex,4.50000,10.28000,2.81000  #  30
*vertex,4.00000,10.28000,2.90000  #  31
*vertex,3.50000,10.28000,2.95000  #  32
*vertex,3.00000,10.28000,2.90000  #  33
*vertex,2.50000,10.28000,2.81000  #  34
*vertex,2.00000,10.28000,2.70000  #  35
*vertex,1.50000,10.28000,2.45000  #  36
*vertex,1.00000,10.28000,2.10000  #  37
*vertex,0.50000,10.28000,1.50000  #  38
*vertex,0.20000,10.28000,1.00000  #  39
*vertex,0.10000,10.28000,0.50000  #  40
*vertex,5.50000,4.00000,0.00000  #  41
*vertex,1.50000,4.00000,0.00000  #  42
*vertex,1.50000,4.00000,2.10000  #  43
*vertex,5.50000,4.00000,2.10000  #  44
*vertex,5.50000,10.28000,0.00000  #  45
*vertex,1.50000,10.28000,0.00000  #  46
*vertex,1.50000,10.28000,2.10000  #  47
*vertex,5.50000,10.28000,2.10000  #  48
# 
# tag, number of vertices followed by list of associated vert
*edges,23,1,42,43,44,41,2,20,19,18,17,16,15,14,13,12,11,10,9,8,7,6,5,4  #   1
*edges,23,40,39,38,37,36,35,34,33,32,31,30,29,28,27,26,25,24,23,45,48,47,46,21  #   2
*edges,4,4,5,39,40  #   3
*edges,4,5,6,38,39  #   4
*edges,4,6,7,37,38  #   5
*edges,4,7,8,36,37  #   6
*edges,4,8,9,35,36  #   7
*edges,4,9,10,34,35  #   8
*edges,4,10,11,33,34  #   9
*edges,4,11,12,32,33  #  10
*edges,4,12,13,31,32  #  11
*edges,4,13,14,30,31  #  12
*edges,4,14,15,29,30  #  13
*edges,4,15,16,28,29  #  14
*edges,4,16,17,27,28  #  15
*edges,4,17,18,26,27  #  16
*edges,4,18,19,25,26  #  17
*edges,4,19,20,24,25  #  18
*edges,4,20,2,23,24  #  19
*edges,6,2,41,3,22,45,23  #  20
*edges,6,3,42,1,21,46,22  #  21
*edges,4,1,4,40,21  #  22
*edges,5,3,41,44,43,42  #  23
*edges,5,45,22,46,47,48  #  24
# 
# surf attributes:
#  surf name, surf position VERT/CEIL/FLOR/SLOP/UNKN
#  child of (surface name), useage (pair of tags) 
#  construction name, optical name
#  boundary condition tag followed by two data items
*surf,end,VERT,-,-,-,fictitious,SC_fictit,ANOTHER,01,002  #   1 ||< separator:end_z
*surf,separator_b,VERT,-,-,-,fictitious,SC_fictit,ANOTHER,04,001  #   2 ||< fict_sep:other_end_z
*surf,edge_b,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #   3 ||< external
*surf,edge_c,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #   4 ||< external
*surf,edge_d,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #   5 ||< external
*surf,edge_e,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #   6 ||< external
*surf,edge_f,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #   7 ||< external
*surf,edge_g,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #   8 ||< external
*surf,edge_h,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #   9 ||< external
*surf,ridge_l,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  10 ||< external
*surf,ridge_r,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  11 ||< external
*surf,edge_r_h,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  12 ||< external
*surf,edge_r_g,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  13 ||< external
*surf,edge_r_f,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  14 ||< external
*surf,edge_r_e,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  15 ||< external
*surf,edge_r_d,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  16 ||< external
*surf,edge_r_c,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  17 ||< external
*surf,edge_r_b,SLOP,-,-,-,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  18 ||< external
*surf,edge_r_a,VERT,-,FRAME,CRACK,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  19 ||< external
*surf,base_r,FLOR,-,-,-,earthalt_0.5m,OPAQUE,ANOTHER,002,010  #  20 ||< upper_rc:heater
*surf,base_l,FLOR,-,-,-,earthalt_0.5m,OPAQUE,ANOTHER,002,008  #  21 ||< upper_lc:heater
*surf,edge_a,VERT,-,FRAME,CRACK,LDPE_double,Lexan_2mm,EXTERIOR,000,000  #  22 ||< external
*surf,access_mid,VERT,-,DOOR,BIDIR,fictitious,SC_fictit,ANOTHER,01,026  #  23 ||< open_core:end_z
*surf,access_b_mid,VERT,-,DOOR,BIDIR,fictitious,SC_fictit,ANOTHER,04,023  #  24 ||< access_b_mid:other_end_z
# 
*insol 3 0 0 0  # default insolation distribution
# 
# shading directives
*shad_calc,none  # no temporal shading requested
# 
*insol_calc,all_applicable  18 # insolation sources
3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 22
# 
*base_list 0 43.33 0  # zone base
