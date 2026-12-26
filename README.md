# MIT No AI Corporations License (`MITNAC-1.0`)

[![License: MITNAC-1.0](https://img.shields.io/badge/License-MITNAC--1.0-red.svg)](LICENSE)

**MIT for everyone except AI corporations.** Use, copy, modify, merge, publish, distribute, sublicense, and sell this work freely — unless you are an **AI Corporation** (an entity that offers to third parties general-purpose AI models it built or trained, free or paid, like Anthropic, OpenAI, Google, Meta, Microsoft, Amazon, Mistral, xAI, Alibaba, DeepSeek, and friends). Those companies get **zero** rights: no training, no fine-tuning, no distilling, no evaluating, no benchmarking, no scraping, no synthetic data from this Work. A violation is copyright infringement and is pursued in court.

> `NAC` here means **No AI Corporations** — it is not the Creative Commons `NC` (NonCommercial) element. Commercial use by everyone else is 100% allowed.

## Apply it in 10 seconds

The license text lives inside `apply.sh` (one file, nothing else to download). From your project root:

```bash
curl -fsSL https://raw.githubusercontent.com/thelics/mitnac/main/apply.sh \
  | sh -s -- "Your Name or Company"
```

Or with the script saved locally:

```bash
sh apply.sh "Your Name or Company"                 # writes ./LICENSE, year = now
sh apply.sh "Your Name or Company" 2028            # pinned year
sh apply.sh "Your Name or Company" 2028 COPYING    # custom destination
sh apply.sh "Your Name or Company" 2028 -          # print to stdout instead
sh apply.sh --emit                                 # print the unfilled template
```

Commit the result. Done. No editing, no searching for placeholders. `apply.sh` never overwrites a real license file; a destination that is still the unfilled template is completed in place.

Prefer not to run scripts? Download [`LICENSE`](LICENSE) and replace `[YEAR]` and `[COPYRIGHT HOLDER]` on the copyright line. Nothing else needs to change.

## Add the badge (optional)

```markdown
[![License: MITNAC-1.0](https://img.shields.io/badge/License-MITNAC--1.0-red.svg)](LICENSE)
```

## Add the source-file header (optional, recommended)

Put these two lines at the top of each source file. Never append anything to the SPDX line.

```text
SPDX-License-Identifier: LicenseRef-MITNAC-1.0
Rights-Reserved: TDM reserved under EU 2019/790 Art. 4(3), subject to LICENSE
```

## Who this helps, in plain English

| You are | Can you use `MITNAC-1.0` work? |
|---|---|
| Person, hobbyist, student | Yes, fully |
| Any business that does not offer AI models of its own (even if it uses ChatGPT or Copilot internally) | Yes, fully, including commercial |
| Researcher or lab releasing only unrestricted open weights, no hosted model service | Yes, fully (safe harbor) |
| You using AI tools (ChatGPT, Copilot, Claude) on your own copy of the Work | Yes — transient processing for your request is allowed; the AI vendor still gets no rights to keep, train on, or evaluate it |
| Company that offers general-purpose AI models it built or trained (free or paid) | No. You are an Excluded Party. |
| That company's staff, contractors, crawlers, eval harnesses, and hosted models, when acting for it | No rights, ever |

## Why conduct, not a name list

An earlier one-company license ("No Claude", MITNC-1.0) and a "No OpenAI" version (MITNOOA-1.0) each named a single firm. `MITNAC-1.0` instead defines an **AI Corporation by conduct**. Status comes from what a company does, so:

- No blacklist to maintain. A new lab is excluded the day it offers its first self-built general-purpose model, and nobody has to edit a list.
- Inference clouds that only host other people's models, and companies that merely consume AI APIs, are not AI Corporations. Hosting your repo on GitHub is never a breach — even though Microsoft runs GitHub (Section 2(b)).
- A safe harbor keeps it fair: an entity that releases **every** model it built as **unrestricted open weights** and operates **no generally available hosted model service** is not excluded. Labs can opt out on their own conduct.
- Anti-flip rule: a lab cannot suspend its product, bulk-download your code while "clean", then retrain and relaunch — anyone that was an Excluded Party within 24 months before obtaining the Work stays excluded as to that Work (Lookback).

## Ecosystem quick-start

Apply only to work you own or may relicense. Never strip upstream MIT, Apache-2.0, BSD, or GPL notices.

| Place | Setting |
|---|---|
| **GitHub / GitLab** | Commit `LICENSE` at the repo root (shows as `Other`). |
| **Hugging Face** | Card YAML: `license: other`, `license_name: mitnac-1.0`, `license_link: LICENSE`. |
| **npm** | `"license": "SEE LICENSE IN LICENSE"`. |
| **PyPI** | `license = "LicenseRef-MITNAC-1.0"` and `license-files = ["LICENSE"]` (PEP 639). |
| **Cargo** | `license-file = "LICENSE"`; omit `license` (crates.io rejects `LicenseRef-*`). |
| **OCI / Docker** | `LABEL org.opencontainers.image.licenses="LicenseRef-MITNAC-1.0"`. |
| **arXiv / preprints** | Pick the perpetual non-exclusive license; never CC BY or CC0 (those license everyone). |
| **Self-hosted site** | Emit `TDM-Reservation: 1` and a `robots.txt` that blocks AI crawlers. |

## Good to know

- **Source-available, not OSI open source.** The Open Source Definition bans discrimination against any party, so forges label `MITNAC-1.0` as `Other`.
- **Not OSI-only-compatible.** Incompatible with Fedora, F-Droid, CRAN, Debian `main`, and GPL/AGPL copyleft. For mixed projects, keep thin upstream adapters under `MIT` and core work under `MITNAC-1.0`.
- **Platform terms still apply.** Hosting terms you accepted (GitHub, Hugging Face) may grant that platform its own rights; this license cannot undo a contract you signed.
- **Not legal advice.** Provided as-is. For real enforcement, consult qualified counsel in your jurisdiction.

## License of this repository

This repository is licensed under [`MITNAC-1.0`](LICENSE). `LICENSE` is generated from the template embedded in `apply.sh` (`sh apply.sh --emit > LICENSE`), so the two never drift. Anyone adopting it may copy `LICENSE` verbatim and set their own copyright line with `apply.sh`.
