#!/usr/bin/env python3
"""Solar optics of the ISO 13791:2012 test windows (section 8.3.4, Table 15),
replacing the former prebuilt 'glazing' binary. Prints the values used in
../databases/WM.opt (SG_CEN_shd and DG_CEN_shd).

Each layer has solar transmittance t and reflectance r (same both sides,
all incident angles); absorptance a = 1 - t - r. Multiple reflections
between layers are summed (net radiation method), outside to inside.
"""
SHADE = (0.2, 0.5)   # external shade: t, r (Table 15)
PANE = (0.84, 0.08)  # glass pane: t, r (Table 15)


def optics(layers):
    """Return system transmittance, outside reflectance and per-layer absorptance."""
    n = len(layers)
    # Iterate the forward (f) and backward (b) fluxes between layers.
    f = [0.0] * (n + 1)  # flux travelling inwards in gap i (0 = outside)
    b = [0.0] * (n + 1)  # flux travelling outwards in gap i
    f[0] = 1.0
    for _ in range(200):
        for i, (t, r) in enumerate(layers):
            f[i + 1] = t * f[i] + r * b[i + 1]
            b[i] = r * f[i] + t * b[i + 1]
        b[n] = 0.0
    absb = [(1 - t - r) * (f[i] + b[i + 1]) for i, (t, r) in enumerate(layers)]
    return f[n], b[0], absb


for name, layers in (('SG_CEN_shd', [SHADE, PANE]), ('DG_CEN_shd', [SHADE, PANE, PANE])):
    t, r, a = optics(layers)
    print(f'{name}: trn {t:.3f} refl {r:.3f} absor {sum(a):.3f}  layer absorptance',
          ' '.join(f'{x:.3f}' for x in a))
