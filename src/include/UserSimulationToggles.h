
C.....Flags indicating which toggles are active.
      
      logical bUserGAM   ! User-specified building solution implicitness
      logical bUserSolar ! User-specified solar parameter                    
      logical bUserSky   ! User-specified sky diffuse model
      logical bUserDifShd ! User-specified obstruction diffuse shading

      logical bUserPltSolvConfig ! Flag for custom plant 
                                 ! solution variables
                     
C.....Values of user-specified variables
      real fUserGAM  
      integer iUserSolar       
      integer iUserSky    ! -1 isotropic, 0 Klucher, 1 Muneer, 2/3 Perez
      integer iUserDifShd ! 0 diffuse shading on, 1 off (as BESTEST 1993)
      
C.....Plant solution variables 
      
      integer iUserMAXITP    ! Max number of iterations
      integer iUserITRCLP    ! Max number of control iterations 
      real    fUserPERREL    ! Relative error (-)
      real    fUserPERTMP    ! Absolute temp error (oC)
      real    fUserPERFLX    ! Absolute heat flux error (W) 
      real    fUserPERMFL    ! Absolute mass flow error (kg/s)
      real    fUserH2iterTol ! Absolute errror in H2 mass flow (kg/s)
      
                        
C.....Common containing user flags, values 
      COMMON/UserSpecSimToggles/
     &           bUserGAM, fUserGAM,
     &           bUserSolar, iUserSolar,
     &           bUserSky, iUserSky, bUserDifShd, iUserDifShd,
     &           bUserPltSolvConfig
     
C.....Common containing plant solution data
      COMMON/UserPltSolnParams/
     &           iUserMAXITP    ,
     &           iUserITRCLP    ,
     &           fUserPERREL    ,
     &           fUserPERTMP    ,
     &           fUserPERFLX    ,
     &           fUserPERMFL    ,
     &           fUserH2iterTol

C.....Further simulation options settable from the cfg file (*sim-toggle).
C     Applied by bps (USRTOG2) before the simulation options menu.
      logical bUserAvg      ! bld-timestep-averaging
      logical bUserClmInt   ! weather-interpolation
      logical bUserExtLW    ! ext-longwave-model
      logical bUserTinit    ! bld-initial-temperature
      logical bUserPEqu     ! plt-equations
      logical bUserPsMod    ! mfs-stack-pressure
      logical bUserMSlv     ! mfs-solver
      logical bUserMfTs     ! mfs-timestep
      logical bUserMfTrc    ! mfs-trace
      integer iUserAvg      ! 0 averaging on, 1 off (IDAVER)
      integer iUserClmInt   ! 0 interpolation on, 1 off (ICLMFL)
      integer iUserExtLW    ! 0-5 external longwave model (iExt_longwave_flg)
      real    fUserTinit    ! building initial temperature (C)
      integer iUserPEqu     ! 1 implicit, 2 mixed, 3 time-constant, 4 steady state
      integer iUserPsMod    ! 1 sending node, 2 average of nodes
      integer iUserMSlv     ! 1 Gaussian, 2 LU decomposition
      integer iUserMfTs     ! 0 one per hour, 1 one per zone time step
      integer iUserMfTrc    ! -1 silent ... 3 all nodes + solver
      COMMON/UserSpecSimToggles2/
     &           bUserAvg, bUserClmInt, bUserExtLW,
     &           bUserTinit, bUserPEqu, bUserPsMod, bUserMSlv,
     &           bUserMfTs, bUserMfTrc,
     &           iUserAvg, iUserClmInt, iUserExtLW, fUserTinit,
     &           iUserPEqu, iUserPsMod, iUserMSlv, iUserMfTs, iUserMfTrc
