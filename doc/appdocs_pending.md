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

### Introduction to ESP-r / Installing ESP-r
- New page "Ubuntu: install the package (recommended)": `sudo add-apt-repository ppa:esru/esp-r`,
  `sudo apt install esp-r`; start with `prj` or from the applications menu (#50, #163, #164).
  Once the PPA has the release.
- New page "Windows: install without WSL": the Windows installer (#73). Once it is released.
- "Before installing ESP-r" and "Install using the pre-compiled installer": point to these two pages.
- (PR #145) "Linux: Install compiling from source code": python3 is a dependency.

### Introduction to ESP-r / Validation
- (PR #144, #151) self testing: the test suite, ASHRAE 140-2023 and CIBSE TM33 run from prj, on a
  copy of the models, with the report in the text feedback.

### Introduction to ESP-r / Exploring a thermal model (new features to describe)
- (PR #106, #107, #108, #143) undo and redo of changes to the model files: buttons and Ctrl+Z / Ctrl+Y;
  right click for the list of changes.
- (PR #93, #94, #105, #158, #174) image control: right click on the image; restore default view; the blue
  arrow is North.
- (PR #100, #101) drag the bars to resize the image, text feedback and menu areas.
- (PR #109, #124) prompts for files have a browse button.
- (PR #133) saving a standard database offers a copy in the model folder.

### Introduction to ESP-r / Exploring results of a thermal model
- (PR #42, #43, #157) graph: right click on a line for its colour, style and markers; move and edit labels.

### All pages with images of ESP-r windows
- (PR #134, #135, #140, #141) images: new look of the windows, menu options in lower case.

## Released

- (PR #69) Changing climate data and HVAC controls: "select u Chicago" -> "select q USA, Chicago IL, TMYx 2009-2023" (applied 18 Dec 2026, revision 36).
- (PR #175) Tips for new Linux users: new section at the end, "More than one ESP-r on the same computer" (applied 30 Dec 2026).
