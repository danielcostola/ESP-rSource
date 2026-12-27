#!/usr/bin/env python3
"""make_notes.py <out dir> <version> : write the four S140outNotes files (ASHRAE 140-2023
Annex A2 structure, blocks A to G) for the ESP-r results in this folder."""
import os, sys, textwrap
out, VER = sys.argv[1:3]
bar = '=' * 79
W = lambda s, ind=4: '\n'.join(textwrap.fill(p, 79, initial_indent=' ' * ind, subsequent_indent=' ' * ind) for p in s.split('\n'))
def block(l, title, notes):
    s = '%s\n%s. %s\n%s\n' % (bar, l, title, bar)
    if not notes: return s + '\nNONE\n\n'
    for n, (t, items) in enumerate(notes, 1):
        s += '\nNOTE %d - %s\n%s\n' % (n, t, '-' * 79)
        for k, (h, txt) in enumerate(items, 1): s += '%d.%d %s\n%s\n\n' % (n, k, h, W(txt))
    return s
A = '''1. SOFTWARE VENDOR: Energy Systems Research Unit (ESRU), University of
   Strathclyde, Glasgow, United Kingdom (open source, GPL)

2. SOFTWARE NAME: ESP-r

3. SOFTWARE VERSION (unique software version identifier): %s

4. OPERATING SYSTEM REQUIREMENTS: Linux (used for these results: Ubuntu,
   x86-64, gfortran build, double precision)

5. APPROX HARD DISK SPACE REQUIRED FOR INSTALLATION: 0.6 GB

6. MINIMUM RAM REQUIRED FOR SOFTWARE OPERATION: 1 GB

7. MINIMUM DISPLAY MONITOR REQUIREMENTS: none for simulation in text mode

8. OTHER HARDWARE OR SOFTWARE-RELATED REQUIREMENTS: none
''' % VER
eq = lambda t, e, s, i, j: (t, [('Describe the Effect Being Simulated:', e), ('Section(s) of the Standard where Relevant Inputs are Specified:', s),
                                ('Equivalent Input(s) Used:', i), ('Physical, Mathematical or Logical Justification of the Equivalent Input(s):', j)])
alt = lambda t, e, o, u: (t, [('Describe the Effect Being Simulated:', e), ('Optional Settings or Modeling Capabilities:', o), ('Setting or Capability Used:', u)])
om = lambda t, c, x: (t, [('List the Case(s) where Results Were Omitted, and which Results Were Omitted for the Case(s):', c), ('Explanation for Omitting the Test Case(s) Results:', x)])
src = lambda t, c, k, x: (t, [('List the Change(s) to the Source Code:', c), ('List the Test Case(s) Relevant to the Change(s) in the Source Code:', k),
                              ('Explanation of Why the Change is Not Included in the Publicly Released Version of the Software:', x)])
REL = 'The change was made after public release 13.3.18. It is in the public development branch and is planned for the next release.'
post = lambda e, o, u: alt('Outputs that are Not Direct Program Outputs', e, o, u)
N = {}
N['S140outNotes_7.txt'] = ('building thermal envelope and fabric load tests (Section 7)', dict(
B=[alt('Exterior Surface Convection', 'Convective heat transfer at exterior surfaces.',
       'McAdams: coefficient calculated each time step from wind speed and direction relative to the surface.\nMoWiTT: coefficient calculated each time step from wind speed and surface-to-air temperature difference.\nFixed: coefficients given by the user for each surface.',
       'McAdams for all cases except 450 and 470, which use the fixed coefficients specified in the Standard.'),
   alt('Interior Surface Convection', 'Convective heat transfer at interior surfaces.',
       'Alamdari and Hammond: buoyancy correlation evaluated each time step from surface-to-air temperature difference, surface height and direction of heat flow.\nFixed: coefficients given by the user for each surface.',
       'Alamdari and Hammond for all cases except 450 and 460, which use the fixed coefficients specified in the Standard.'),
   alt('Longwave Radiation Exchange', 'Longwave exchange between interior surfaces, and between exterior surfaces and sky, ground and surroundings.',
       'Interior: exchange calculated each time step from surface temperatures, emissivities and view factors.\nExterior: exchange with sky, ground and surroundings calculated each time step; the sky temperature can be calculated with one of several models (default: Martin and Berdahl, 1984).',
       'Time-step calculation inside and outside; Martin and Berdahl sky temperature.'),
   alt('Diffuse Sky Radiation', 'Diffuse solar radiation on tilted surfaces.', 'Isotropic; Klucher; Muneer; Perez 1987; Perez 1990.', 'Perez 1990 (default).'),
   alt('Interior Solar Distribution', 'Distribution of solar radiation transmitted by the windows.',
       'Beam radiation given to user-named surfaces or spread over all surfaces.\nInsolation analysis: the sunlit part of each interior surface is calculated for each hour of a typical day of each month and stored in a file.',
       'Insolation analysis for the cases with windows. Reflected and diffuse radiation is distributed by area and absorptivity.'),
   alt('Window Thermal Model', 'Heat transfer and solar transmission of the windows.',
       'Glazing layers modelled as separate conducting and solar-absorbing layers with a gap resistance; transmission and absorption given at five incidence angles.\nComplex fenestration (layer-by-layer convection and radiation in the gaps).',
       'Separate layers with a gap resistance and optical data at five incidence angles.'),
   post('Quantities of the output form not reported directly in the units or at the interval required.',
        'Results are saved at four time steps per hour (hourly averages for Case 610) and averaged to hourly values by the ESP-r results program.',
        'Annual and monthly sums, peaks, and mean, minimum and maximum temperatures were taken from the hourly averages with a script (scripts/tf_extract.py). For Cases 620 and 630 the solar radiation transmitted by the west window was taken from an additional run with the east window opaque (scripts/west_window.sh). Sky temperature is the hourly average of the ESP-r output of Case 600.')],
C=[eq('Raised Floor Exposed to Air', 'Thermal decoupling of the floor from the ground.', '7.2.1.4 and 7.2.1.5',
      'The floor is an external surface facing outdoor air. Its insulation is 1.003 m thick (conductivity 0.04 W/mK) with density 10 kg/m3 and specific heat 100 J/kgK, and the exterior solar absorptivity is 0.001.',
      'The Standard specifies underfloor insulation without density or specific heat; the values used are small and give a negligible heat capacity. ESP-r does not accept a zero absorptivity, so the smallest practical value is used.'),
   eq('Combined Surface Coefficients', 'Constant combined (convective and radiative) surface coefficients.', '7.2.3.21, 7.2.3.22 and 7.2.3.23',
      'Cases 450, 460 and 470: the combined coefficient is entered as a fixed convection coefficient, and the emissivity of the same side of the surfaces is 0.001.',
      'ESP-r treats convection and longwave radiation separately. With an emissivity near zero, all heat transfer at the surface follows the specified combined coefficient.')],
D=[], E=[], F=[],
G=[('Difference Between Cases 900 and 910, Annual Heating', [('Test Case(s) and Specific Results from the Case(s) that are Anomalous:',
    'Annual heating of Case 900 minus Case 910 is @900-910@ MWh. The range of the Standard is -0.52 to -0.02 MWh, so the result is inside it. The narrower range of Addendum c is -0.40 to -0.17 MWh, and the result is outside it.'),
    ('Explanation of Reason for the Anomalous Results:', 'Not known. The sensitivity of heating to the south overhang in winter is larger than the Addendum c range. No input error was found.')])]))
CEF = [src('Unit Type 5: User-Defined Performance Curves', 'The idealized air-conditioner model accepts performance curves and a part-load curve given by the user.', 'CE300 to CE440.', REL),
       src('Economizer Enthalpy Limit', 'The enthalpy limit of the economizer was compared in different units (kJ/kg and J/kg); both are now in kJ/kg.', 'CE430 and CE440.', REL),
       src('Economizer Minimum Outdoor Air', 'The minimum outdoor air is now supplied in all hours, including hours without cooling load.', 'CE400 to CE440.', REL),
       src('Economizer Cooling Counted Once', 'Outdoor air cooling that was already in the zone energy balance is no longer subtracted again from the compressor load.', 'CE400 to CE440.', REL)]
N['S140outNotes_9B.txt'] = ('space-cooling equipment performance comparative tests (Sections 9.2.3 and 9.2.4)', dict(
B=[alt('Air-Conditioner Model', 'Performance of the cooling system at full and part load.',
       'Idealized HVAC model: capacity, coefficient of performance and sensible heat ratio from curves, solved with the zone energy balance.\nExplicit plant network: components connected in an air and refrigerant network.',
       'Idealized HVAC model with user-defined curves (unit type 5).'),
   post('Quantities of the output form not reported directly in the units or at the interval required.',
        'Time-step results written by ESP-r to a text file; hourly zone temperature and relative humidity from the ESP-r results program.',
        'Sums, means, maxima and minima were calculated from hourly averages with a script (scripts/ce_extract.py). Zone and outdoor humidity ratio were calculated from dry-bulb temperature, relative humidity and pressure. For CE300 on June 28, the entering (mixed) air state was calculated from the zone and outdoor states with 15 % outdoor air, and its wet-bulb temperature from the adiabatic saturation relation. Hours with a coil load below 1 % of the annual maximum were left out of the COP2 maxima and minima, as Section 9.3.2.1.4 suggests.')],
C=[eq('Near-Adiabatic Envelope', 'A zone envelope with very low conductance and no heat capacity.', '9.2.3.4',
      'One layer 0.5 m thick with conductivity 0.00154 W/mK, density 10 kg/m3 and specific heat 840 J/kgK, instead of 1 m with 0.00308 W/mK.',
      'Thickness divided by conductivity is the same, so the conductance is the same. The density and specific heat are the smallest values that gave a stable solution.'),
   eq('Indoor Fan Heat', 'Heat of the continuously operating draw-through indoor fan added to the supply air.', '9.2.3.10.5.1',
      'The fan heat (1242 W) is a constant convective gain in the zone air.',
      'The fan operates in all hours and all its heat goes to the supply air, which enters the zone. The heat added to the zone energy balance is the same.'),
   eq('Performance Map', 'Full-load capacity, efficiency and sensible heat ratio as functions of outdoor and entering air conditions.', '9.2.3.10.3',
      'Curves fitted to the performance map supplied with the Standard (scripts/ce_mapfit.py of the ASHRAE140_equipment folder).',
      'The model accepts curves, not tables. The curves are fitted to the points of the map.')],
D=[], F=CEF, G=[],
E=[om('Analytical Verification Cases', 'CE100 to CE200: all results.', 'These cases belong to a separate test suite (Sections 9.2.1 and 9.2.2) and were not modelled.'),
   om('Cases CE500 to CE545', 'CE500, CE510, CE520, CE522, CE525, CE530, CE540 and CE545: all results.', 'Not modelled. These cases have no acceptance range in Annex A3.')]))
N['S140outNotes_10.txt'] = ('space-heating equipment performance tests (Section 10)', dict(
B=[alt('Furnace Model', 'Performance of the gas furnace at full and part load.',
       'Idealized HVAC model: furnace types with a part-load efficiency curve, solved with the zone energy balance.\nExplicit plant network: components connected in an air or water network.',
       'Idealized HVAC model, condensing furnace type, whose part-load curve is the one specified in the Standard.'),
   post('Quantities of the output form not reported directly in the units or at the interval required.',
        'Time-step results written by ESP-r to a text file; hourly zone temperature from the ESP-r results program.',
        'Sums and means for January to March were calculated with a script (scripts/ce_extract.py). Fan energy is the sum of the circulating fan and the draft fan.')],
C=[eq('Surface Heat Transfer', 'Heat loss only through the roof, with the combined coefficient specified for the roof.', '10.2.1.4, 10.2.1.7 and 10.2.1.8',
      'Fixed convection coefficients of 20 W/m2K on both sides of the roof and 0.1 W/m2K on both sides of the other surfaces. Emissivities and solar absorptivities are 0.01. Density and specific heat of the materials are 0.1 kg/m3 and 0.1 J/kgK.',
      'ESP-r does not accept zero for these inputs. The values used are small enough to make the related heat flows negligible.')],
D=[], F=[], G=[],
E=[om('Analytical Verification Cases', 'HE100, HE110, HE120, HE130, HE140, HE150, HE160 and HE170: all results.', 'Not modelled. These cases have no acceptance range in Annex A3.')]))
N['S140outNotes_11.txt'] = ('air-side HVAC equipment performance tests (Section 11)', dict(
B=[alt('Air System Model', 'Air flows, coils and fans of the air systems.', 'Idealized HVAC model.\nExplicit plant network: ducts, mixing boxes, coils and fans connected in an air network and solved with the zone energy balance.', 'Explicit plant network.'),
   alt('Coil Control', 'Coil duty needed to hold the specified zone and supply air temperatures.',
       'Feedback control of the coil heat flux during the simulation.\nFixed coil heat flux.',
       'Fixed coil heat flux. The flux of each coil was found by repeating the simulation until the specified temperatures were met in the steady state (Section 11.2.1.1.6.3 permits adjusting the set point for each case).'),
   post('Quantities of the output form that ESP-r does not report directly.',
        'ESP-r reports temperature, air flow and moisture flow at each component.',
        'Calculated with a script (scripts/ae_extract.py) from the last hour: humidity ratio = moisture flow / dry air flow; specific volume (L/kg) = 0.287042 (T + 273.15) (1 + 1.607858 W) / 101.325 x 1000; enthalpy (J/g) = 1.006 T + W (2501 + 1.86 T); coil loads = air flow x enthalpy difference between coil inlet and outlet, with the sensible part at constant humidity ratio; coil outlet relative humidity from temperature and humidity ratio, limited to 100 %. Zone loads are the specified loads, entered as inputs.')],
C=[eq('Zone Loads', 'Specified sensible and latent zone loads.', '11.2.2.1.4 and the related sections of the other cases',
      'Adiabatic zones without solar radiation or infiltration. The specified loads are constant convective gains (negative for heating loads) and latent gains.',
      'With no other heat flow in the zone, the load on the system equals the specified load.'),
   eq('Economizer Operation with Full Outdoor Air', 'Economizer fully open, with no return air in the supply.', 'Sections of Cases AE226, AE245, AE326, AE345, AE426 and AE445',
      'Outdoor air fraction of 99.9 %. The return fan is not in the path of the supply air.',
      'The mixing component needs a flow in each of its inlets. At 0.1 % return air the mixed air differs from outdoor air by less than 0.01 K.'),
   eq('Fan Heat', 'Heat added to the air by supply and return fans.', '11.2.2.1.1 and the related sections of the other cases',
      'Fan power as calculated from the specified pressure rise, efficiency and flow, added to the air in the supply fan component and, for the return fan, in a heating component.',
      'All fan heat goes to the air stream, as specified.')],
D=[],
F=[src('Condensation in the Flux-Controlled Cooling Coil', 'The condensation term of the plant cooling coil with flux control is now solved implicitly, which removed an oscillation of the outlet state.', 'Cases with a wet coil: AE206, AE226, AE306, AE326, AE406 and AE426.', REL)],
G=[],
E=[om('Fan-Coil Cases and Cases without Acceptance Range', 'AE101, AE103, AE104, AE203, AE204, AE303, AE304, AE403 and AE404: all results.', 'Not modelled. These cases have no acceptance range in Annex A3.'),
   om('Return Fan States', 'AE226, AE245, AE326, AE345, AE401, AE426 and AE445: return fan inlet (rfi) and outlet (rfo) states.', 'In these cases the air leaving through the return fan does not reach the supply air. Its flow is not represented in the model, so there is no result to report.')]))
T = [('B', 'REPORT BLOCK FOR ALTERNATIVE MODELING METHODS'), ('C', 'REPORT BLOCK FOR EQUIVALENT MODELING METHODS'), ('D', 'REPORT BLOCK FOR USE OF NON-SPECIFIED INPUTS'),
     ('E', 'REPORT BLOCK FOR OMITTED TEST CASES AND RESULTS'), ('F', 'REPORT BLOCK FOR CHANGES TO SOURCE CODE FOR THE PURPOSE OF RUNNING THE\n   TESTS, WHERE SUCH CHANGES ARE NOT AVAILABLE IN PUBLICLY RELEASED VERSIONS\n   OF THE SOFTWARE'),
     ('G', 'REPORT BLOCK FOR ANOMALOUS RESULTS')]
sub = dict(a.split('=') for a in sys.argv[3:])
for f, (title, b) in N.items():
    s = 'MODELING NOTES FOR ANSI/ASHRAE STANDARD 140-2023\n%s\n\n' % textwrap.fill('Tests: ' + title, 79) + '%s\nA. SOFTWARE INFORMATION\n%s\n\n%s\n' % (bar, bar, A)
    for l, t in T: s += block(l, t, b[l])
    s += '%s\n<END OF DOCUMENT>\n%s\n' % (bar, bar)
    for k, v in sub.items(): s = s.replace('@%s@' % k, v)
    assert s.isascii(), f
    open(os.path.join(out, f), 'w').write(s); print(f, len(s), 'open markers:', s.count('@'))
