C This file is part of the ESP-r system.
C Viewer code originally written at the ABACUS unit, University of
C Strathclyde (R. P. Parkins, 1977-78; HS 1981-87), distributed with
C ESP-r under the same licence:
C ESP-r is free software.  You can redistribute it and/or
C modify it under the terms of the GNU General Public
C License as published by the Free Software Foundation
C (version 2 or later).
C ESP-r is distributed in the hope that it will be useful
C but WITHOUT ANY WARRANTY; without even the implied
C warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR
C PURPOSE. See the GNU General Public License for more
C details.

C ROUTINES FOR TERMINAL COMMUNICATION VIA SCRATCH PAD

      SUBROUTINE PUT(X,Y,ICH)
C PUT CHARACTER ICH AT (X, Y) IN SCALED UNITS IF ON SCREEN

#include "viewer.h"
      integer ifs,itfs,imfs
      COMMON/GFONT/IFS,ITFS,IMFS
      character a*1
#ifdef OSI
      integer ipos,isize      ! for use with etlabel
      integer iupdown,isym    ! passed to etplot
#else
      integer*8 ipos,isize      ! for use with etlabel
      integer*8 iupdown,isym    ! passed to etplot
#endif

      IF(IPLN.EQ.0)RETURN
          IF(ABS(X*SCAL-XORG).GT.390.0.OR.
     &       ABS(Y*SCAL-YORG).GT.390.)RETURN
      iupdown=0
      isym=0
      CALL etplot(X,Y,iupdown,isym)
      a=char(ICH)
      ipos=0
      isize=ifs
      call etlabel(a,X,Y,ipos,isize)
      RETURN
      END

C--------------------------------------------------------------------
          SUBROUTINE SPD(A,N,X)
#include "viewer.h"
      
      integer lnblnk  ! function definition

      COMMON/OUTIN/IUOUT,IUIN,IEOUT

      character*(*) A
      character outs*80

      IF(IPLN.EQ.1)CALL PLAN
      write(outs,'(A,2x,F8.2)')A(1:lnblnk(A)),X
      call edisp(iuout,outs)

      RETURN
      END

C--------------------------------------------------------------

      SUBROUTINE SPS(A,N)
C   TO OUTPUT STRING ON SPAD2 WITH CONTROL

#include "viewer.h"
      COMMON/OUTIN/IUOUT,IUIN,IEOUT

      character*(*) A

      IF(IPLN.EQ.1)CALL PLAN
      call edisp(iuout,A)
      RETURN
      END
