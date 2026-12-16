c User-defined performance curves of air conditioners (isys_type 5):
c biquadratic in coil entering wet-bulb and outdoor dry-bulb (degC),
c capacity = ss_capacity*fcap, COP = ss_cop/feir. iac_cur is the
c system being simulated (0 = built-in curves). Needs hvac_parameters.h
      common/ac_user_curves/ucap(6,max_sys),ueir(6,max_sys),iac_cur
      REAL ucap,ueir
      INTEGER iac_cur
