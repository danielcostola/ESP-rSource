# Microsoft Store listing

What to enter in Partner Center for ESP-r for Windows (X11 Edition), Store ID 9N1NKKPVB02R. The package
is made as `../README.md` says. Texts in boxes are copied as they are.

## Properties

| Field | Value |
|---|---|
| Category | Education |
| Website | https://www.esru.strath.ac.uk/applications/ |
| Support contact info | https://appdocs.esru.strath.ac.uk/ |
| Accesses, collects or transmits personal information | No |

The Store does not allow links in the description, so the source code and the documentation are linked from
the Website and Support fields. The license is in its own field.

If the Store asks for a privacy policy, it takes a text as well as a link:

```text
ESP-r does not collect personal information. Models, results and session logs stay on your computer. When it starts, ESP-r downloads its list of updates from the website of the Energy Systems Research Unit (www.esru.strath.ac.uk); it sends no information about you or your models, but, as with any website, the server sees the internet address of your computer. If ESP-r stops unexpectedly, it writes a report on your computer and can prepare a public issue on GitHub with the name of the program, the error and the version of the system. Nothing is sent unless you submit it yourself.
```

## Description

```text
DISCLAIMER
ESP-r is a Linux application. This Windows version may have limited capabilities. For the best experience, use the Windows Subsystem for Linux (WSL) with Ubuntu and install the Linux version there.

This is a pre-release version for testing purposes. ESP-r's window shows "V13.3.19-pre.1".

DESCRIPTION
ESP-r is a suite for building performance simulation, compliant with ASHRAE 140 (2023) and extensively validated. It models heat, air, moisture, light and electrical power flows together, at the level of detail in space and time that you choose, so that you can see how the parts of a building affect one another: how the sun warms a room, how the air moves between rooms, how the heating system responds, and what this means for comfort and energy use.

It is made by researchers, for researchers, and builds on decades of work in the field. It is also used for teaching: example models, from a single room to complete buildings with their systems, are included and ready to open, run and change.

DOCUMENTATION
The online documentation is collaborative: see the support link on this page.
```

## Short description

```text
Open-source building performance simulation: heat, air, moisture, light and electrical power, modelled together. For research and teaching. Pre-release for testing; ESP-r is a Linux application, and this Windows version may have limited capabilities.
```

## What's new in this version

Leave it empty in the first submission.

## Product features

One per line; the Store adds the bullets.

```text
Heat, air, moisture and electrical power flows solved together
Buildings of any shape, with explicit constructions, furniture and thermal mass
Air and water flow networks, also coupled with computational fluid dynamics (CFD)
Heating, cooling and ventilation plant, component by component
Electrical networks and solar panels, linked to their temperature
Thermal comfort, local discomfort and mould growth risk
Materials whose properties change over time, including phase change materials
Sensitivity and uncertainty analysis
Example and validation models included
Text mode and scripts to automate repeated work
Free and open source (GNU General Public License)
```

## Search terms

At most seven.

```text
building simulation
building performance
energy simulation
thermal comfort
HVAC
airflow
CFD
```

## Copyright and trademark info

```text
Copyright Energy Systems Research Unit, University of Strathclyde, and contributors
```

## Developed by

```text
Energy Systems Research Unit (ESRU), University of Strathclyde, and contributors. See the full list of contributors at: http://www.esru.strath.ac.uk/Downloads/ESP-r/Contributors/list.html
```

## Additional license terms

```text
ESP-r is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 2 of the License or (at your option) any later version. It is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY, without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. License: https://www.gnu.org/licenses/old-licenses/gpl-2.0.html

Source code: https://www.esru.strath.ac.uk/applications/

The package also contains programs and libraries from Cygwin (https://www.cygwin.com), each under its own free software license. Their source code is available from the Cygwin mirrors.
Nothing in the terms of the Microsoft Store limits the rights that these licenses give you.
```

## Images

| File | Field | Caption |
|---|---|---|
| `screenshot-1-house.png` | Desktop screenshot | A detailed model of a house, with its furniture, stairs, radiators and hot water tank |
| `screenshot-2-offices.png` | Desktop screenshot | Two offices with external shading, desks, chairs and shelves |
| `screenshot-3-results.png` | Desktop screenshot | Results Analyser: temperatures of three zones during a week in winter |
| `screenshot-4-basic-model.png` | Desktop screenshot | Project Manager with a basic model of three zones, a good place to start |
| `icon-300x300.png` | Store logos, 1:1 app tile icon | |

Screenshots: PNG, at least 1366 x 768, one to ten; Microsoft recommends four or more. Captions have at most
200 characters.

## Submission options

Why the product needs `runFullTrust`:

```text
ESP-r is a classic desktop application, not a UWP app. Its launcher starts the ESP-r modules (Win32 programs) and a local X server that draws their windows, and the modules read and write the model files that the user keeps in their own folders. This needs the normal rights of a desktop program. ESP-r runs as the signed-in user, never asks for administrator rights, and installs no services or drivers.
```

Notes for certification:

```text
No account is needed. Open "ESP-r for Windows (X11 Edition)" from the Start menu; the first start can take some seconds. The window of the Project Manager opens. To load an example: choose "open existing" in the menu on the right, then "exemplar", and pick a model from the list. To close ESP-r, choose "quit module" at the end of the menu. The second entry in the Start menu opens a terminal for text mode and scripts. The window shows "V13.3.19-pre.1": this is a pre-release, and the description says so.
```
