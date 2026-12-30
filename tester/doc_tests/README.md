# Documentation tests

These tests check that the online ESP-r documentation (appdocs.esru.strath.ac.uk) still matches the program. Each test follows one tutorial step in prj text mode, using the exemplar models of an installed ESP-r. It then checks that every option the page names appears with the same key and text. CI runs them (`tester/ci_tests.sh`, part 4).

```bash
tester/doc_tests/run_doctests.sh <esp-r install> [tests file] [output folder]
```

- `doc_tests.txt` holds one line per test: `name|doc page|model|cfg|keys|labels`.
- **model:** a folder of the install (e.g. `training/basic`). `NONE` starts prj in an empty folder. `@<test>/<subfolder>` continues in the model made by an earlier test, so a tutorial can be split into steps.
- **keys:** the keys typed into prj, separated by `\n`.
- **labels:** texts separated by `;;` that must appear in prj's output, e.g. `c operational details` or `a) use it`. `FILE:<path>` checks that a file was written (e.g. a results file).
- **Results:** they go to `o/result.txt` (`OK name` or `FAIL name (page): missing "..."`). The folders of failed tests are kept with one log per test.

## Rules for every change
1. **A change that alters what a user sees or types** (a menu letter, option text, prompt, prompt order, default, or a new or removed option) must update, in the same PR:
   - the online documentation page(s) that describe it;
   - the line(s) of `doc_tests.txt` for that page.
2. **Before opening a PR**, run the tests on your build. All must pass.
3. **When a test fails**, a documented workflow changed:
   - if the change was unintended, fix the code;
   - if it was intended, update the page first, then the test, so the test always describes the page.
4. **A new or rewritten tutorial page** gets at least one test: the keys of the page and the labels it quotes.
5. **Never weaken a test to make it pass** (removing a label, adding keys the page does not mention) unless the page is changed the same way.
6. **The PR description lists** the documentation pages changed, or says "no documented workflow changed".

## Coverage
- **Covered:** the prj workflows of "Introduction to ESP-r" (thermal model, climate and controls, geometry and materials, new thermal model, airflow, contaminants, electrical, HVAC) and the prj pages of "Stand-alone tutorials".
- **Not covered yet:** res (results analysis) steps and the "res - Result Analyser guide", which need a results file first; the idealised-HVAC pages; installation and source-code pages.
