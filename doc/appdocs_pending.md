# Online documentation: pending changes

Changes to the online documentation (https://appdocs.esru.strath.ac.uk) needed by
features or fixes that are in the source but not yet released. Anyone can add lines.
At release time the "Pending" section is applied to the online pages and moved to
"Released". Changes that already apply to the current release are made online at once
and listed under "Released" with a note.

Format: one heading per online page; one line per change:
`- (PR #n) where on the page: current text or image -> new text or image`

## Pending (next release)

### Introduction to ESP-r / Exploring a thermal model (and any page showing the Model management menu)
- (PR #78) menu image: Model management now has `s save cfg file as` (was `s save model as`) and the new `u save whole model as`; `q archive model` works (tar.gz of the model folder).
- (PR #78) "open existing" offers `exemplar`, `other`, `archived`; a short note on opening an archived model.
- (PR #83) archive model: asks whether to keep shared databases or copy them into the model first.

### Pages showing yes / no dialogs
- (PR #81) images: yes / no / ? buttons have the same size, text centred.

### Introduction to ESP-r / text feedback area (where described)
- (PR #68) select text with the mouse to copy it.
- (PR #79) the mouse wheel scrolls the text feedback area.

### Changing climate data and HVAC controls
- (PR #60, #61) image of the weather list: shows the old list; new entries are TMYx (e.g. `q USA, Chicago IL, TMYx 2009-2023`).

### Introduction to ESP-r / Tips for new Linux users
- New section at the end, "More than one ESP-r on the same computer":
  If ESP-r was compiled from the source code before, and is now installed with the Ubuntu
  package, the commands prj, bps, res, ... may still start the old version: its links in
  /usr/local/bin come first. To see which one a command starts: `type -a prj` (the first line
  is the one used). To start the version of the package: `/usr/bin/esp-r prj`,
  `/usr/bin/esp-r bps`, ... (`esp-r prj` is enough if there is no old esp-r command). To use it
  always, remove the old links, e.g. `sudo rm /usr/local/bin/prj`; the end of the package
  installation lists them all. Then open a new terminal. If the first line of `type -a prj` is
  /opt/esp-r/bin/prj, remove that folder from the PATH in ~/.bashrc instead.

## Released

- (PR #69) Changing climate data and HVAC controls: "select u Chicago" -> "select q USA, Chicago IL, TMYx 2009-2023" (applied 18 Dec 2026, revision 36).
