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

C---------------------------------------------------
      SUBROUTINE  INVERT
#include "viewer.h2"

      N = 0
      L1 = LIB
      DO 100 I = LIB,LIB1
      N = N + 1
      IF (ISIDOR(I) .GT. 0)  GOTO  100
      L2 = I - 1
      CALL  INV(N-1,L1,L2)
      N = 1
      L1 = I
  100 CONTINUE

      CALL  INV(N,L1,LIB1)

      RETURN
      END
C---------------------------------------------------
      SUBROUTINE  INV(N,L1,L2)
#include "viewer.h2"

      DO 100 I = 1,N/2
        J = L1 + I - 1
        K = L2 - I + 1
        IT = ISIDOR(J)
        ISIDOR(J) = ISIDOR(K)
        ISIDOR(K) = IT
  100 CONTINUE

      IF (ISIDOR(L2) .GT. 0)  RETURN

      ISIDOR(L1) = -ISIDOR(L1)
      ISIDOR(L2) = IABS(ISIDOR(L2))

      RETURN
      END
