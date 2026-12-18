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

### Pages showing the graphic area (Features list)
- (PR #84) images: the Features list is now "Features:" with "  - " entries, no boxes.

### Pages showing yes / no dialogs
- (PR #81) images: yes / no / ? buttons have the same size, text centred.

### Introduction to ESP-r / text feedback area (where described)
- (PR #68) select text with the mouse to copy it.
- (PR #79) the mouse wheel scrolls the text feedback area.

### Changing climate data and HVAC controls
- (PR #60, #61) image of the weather list: shows the old list; new entries are TMYx (e.g. `q USA, Chicago IL, TMYx 2009-2023`).

## Released

- (PR #69) Changing climate data and HVAC controls: "select u Chicago" -> "select q USA, Chicago IL, TMYx 2009-2023" (applied 18 Dec 2026, revision 36).
