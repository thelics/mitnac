#!/bin/sh
# apply.sh - put the MIT No AI Corporations License (MITNAC-1.0) in your project.
#
# The license text lives inside this script (single source of truth).
# ./LICENSE in this repo is generated from it: sh apply.sh --emit > LICENSE
#
# Usage:
#   sh apply.sh "Your Name or Company"                  # writes ./LICENSE, year = now
#   sh apply.sh "Your Name or Company" 2028             # pinned year
#   sh apply.sh "Your Name or Company" 2028 COPYING.md  # custom destination
#   sh apply.sh "Your Name or Company" 2028 -           # print to stdout
#   sh apply.sh --emit                                  # print the unfilled template
#
# One-liner adoption:
#   curl -fsSL https://raw.githubusercontent.com/<owner>/mitnac/main/apply.sh \
#     | sh -s -- "Your Name or Company"
#
# Behavior:
#   - A destination that is still an unfilled MITNAC template is completed in place.
#   - A destination that is a real, different license file is never overwritten.
#   - Writes nothing on any error.
set -eu

emit_template() {
  cat <<'MITNAC_TEMPLATE_EOF'
MIT No AI Corporations License (MITNAC-1.0)
SPDX-License-Identifier: LicenseRef-MITNAC-1.0

Source-available license; its terms cover all content of the Work (code,
prose, data, benchmarks). Not OSI-approved open source (the Open Source
Definition bars discrimination against any party). Commercial use, forks,
and resale stay free for everyone who is not an Excluded Party.

Copyright (c) [YEAR] [COPYRIGHT HOLDER] ("Licensor")

1. GRANT.
Permission is hereby granted, free of charge, to any person or entity
other than an Excluded Party (defined in Section 2(a)) obtaining a copy of
this software, source code, research, prose, documentation, benchmarks,
datasets, weights, configurations, and associated files (the "Work"), to
use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Work, and to permit persons to whom the Work is furnished to
do so, subject to the conditions below.

2. NO AI CORPORATION EXCLUSION AND RESERVATION OF RIGHTS.
This Section limits the scope of the grant. All text and data mining
rights are expressly reserved (including under Article 4(3) of EU
Directive 2019/790 and equivalent laws worldwide). No copyright, patent,
database, contract, or other right of any kind is granted to any Excluded
Party.

(a) Excluded Party. An "Excluded Party" is:
    (i)   any entity that, alone or through its Affiliates, offers to
          third parties one or more general-purpose AI models that it or
          its Affiliates developed or trained (models capable of
          performing a wide range of tasks; compare "general-purpose AI
          model" in Article 3(63) EU AI Act), whether free or paid, and
          whether through an API, a hosted service or application, or
          model downloads ("AI Corporation"). "Affiliates" means parents,
          subsidiaries, predecessors, successors, assigns, and any entity
          controlling, controlled by, or under common control with the
          entity (majority voting rights, or the power to direct
          management or policies);
    (ii)  any officer, director, employee, contractor, or agent of an
          AI Corporation, solely while acting for it; and
    (iii) any crawler, scraper, bot, training pipeline, evaluation
          harness, AI model, product, service, or automated system owned,
          operated, or controlled by an AI Corporation, or acting under
          its direction or for its benefit.

    For illustration only, and subject always to the definition and the
    safe harbor below, Examples of AI Corporations include: Anthropic
    (Claude), OpenAI (ChatGPT, GPT, Codex, Sora), Google and DeepMind
    (Gemini), Microsoft (Copilot, MAI), Amazon (Nova), Meta (Llama,
    Meta AI), xAI (Grok), Mistral AI, Cohere, Alibaba (Qwen), Baidu
    (Ernie), ByteDance, DeepSeek, Tencent, and Zhipu AI (GLM). Status
    comes from conduct, not from names: an entity becomes an Excluded
    Party when it fits the definition and stops being one when it no
    longer fits it. No list, registry, or authority ever decides status.

    Safe harbor. An entity is not an Excluded Party to the extent every
    general-purpose AI model it has developed or trained is made
    available only as unrestricted open weights (weights released under
    terms that permit use, modification, and redistribution without
    field-of-use restrictions), and it operates no generally available
    hosted model service; limited research demos are not such a service.

    Lookback. An entity that was an Excluded Party at any time within the
    24 months before it obtained the Work remains an Excluded Party as to
    that Work.

(b) Hosting Is Safe. Publicly hosting or distributing the Work as
    ordinary infrastructure (for example GitHub, GitLab, a package
    registry, or a CDN) is not a breach by the host, and does not make the
    host an Excluded Party. A host becomes an Excluded Party only while
    and to the extent it hosts, processes, fine-tunes, or commercially
    distributes the Work for the benefit of an Excluded Party's Excluded
    Uses, or supplies an Excluded Party training or evaluation data. An
    entity that is an Excluded Party under Section 2(a) may still rely on
    this Section for its own ordinary infrastructure hosting of the Work;
    its Excluded Party status otherwise continues.

(c) Excluded Uses. All rights are reserved against any Excluded Party,
    and against any crawler, pipeline, harness, model, or service it
    runs, with respect to: accessing, copying, crawling, scraping,
    indexing, ingesting, training on, pretraining on, post-training on,
    fine-tuning on, reinforcing on, distilling from, evaluating on,
    benchmarking on, generating synthetic data from, modifying,
    distributing, or otherwise using the Work, in whole or in part, for
    any purpose (each, an "Excluded Use"); except that transient
    processing of the Work by a third-party AI service to answer a
    licensee's own request is not an Excluded Use where Section 2(d)
    permits it.

(d) No Pass-Through; Users Keep Their Tools. No licensee may knowingly
    sublicense, transfer, sell, or provide the Work (or any dataset,
    benchmark, or weights derived from it) to an Excluded Party for an
    Excluded Use. Mere public hosting or publication of the Work is not
    a breach. A licensee who is not an Excluded Party may keep using the
    Work together with third-party AI services for its own purposes;
    such use grants no AI service any right to retain the Work beyond
    the transient processing needed to answer that licensee, and any
    retention, training, evaluation, or distillation by the service is an
    Excluded Use by that service, whatever its terms of service say.

(e) Flow-Down. Every copy or substantial portion of the Work must carry
    the Licensor's copyright notice, this license in full, and its SPDX
    identifier. Datasets, synthetic corpora, benchmarks, and weights that
    reproduce or incorporate any protected portion of the Work remain
    subject to this license. Any purported sublicense to an Excluded
    Party is void.

(f) Termination, Cure, Severability. Any use of the Work outside the
    scope of Sections 1 and 2 ends the actor's rights under this license,
    without affecting compliant downstream recipients. A non-Excluded
    licensee whose use fell outside that scope by accident and who cures
    within 30 days of written notice is reinstated. If any term is
    unenforceable, the rest survives, and no right passes to any
    Excluded Party as far as law allows.

3. ENFORCEMENT.
The exclusions and conditions in Sections 1 and 2 limit the scope of the
copyright grant. Any use of the Work outside the scope of the grant,
including any Excluded Use by an Excluded Party, is infringement of the
copyright in the Work. The Licensor may pursue every remedy available at
law or in equity to the maximum extent permitted by law, including
damages and injunctive relief. No permission, license, immunity, or
estoppel may be implied from any use, silence, or course of dealing, and
termination does not excuse past infringement.

4. DISCLAIMER.
THE WORK IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL
THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR
OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE,
ARISING FROM, OUT OF OR IN CONNECTION WITH THE WORK OR THE USE OR OTHER
DEALINGS IN THE WORK.
MITNAC_TEMPLATE_EOF
}

if [ "${1:-}" = "--emit" ]; then
  emit_template
  exit 0
fi

NAME="${1:-}"
if [ -z "$NAME" ]; then
  echo 'usage: sh apply.sh "Your Name or Company" [year] [destination]' >&2
  echo '       sh apply.sh --emit   # print the unfilled license template' >&2
  exit 2
fi
YEAR="${2:-$(date +%Y)}"
DEST="${3:-LICENSE}"

case "$YEAR" in
  *[!0-9]* | '') echo "apply.sh: year must be digits only: $YEAR" >&2; exit 2 ;;
esac

# Turn any path into an absolute one so no filename can be parsed as an option.
as_abs() {
  case "$1" in
    /*) printf '%s' "$1" ;;
    *)  printf '%s/%s' "$(pwd)" "$1" ;;
  esac
}

if [ "$DEST" != "-" ]; then
  DEST_ABS=$(as_abs "$DEST")
  if [ -e "$DEST_ABS" ] && ! grep -q '\[COPYRIGHT HOLDER\]' "$DEST_ABS"; then
    echo "apply.sh: refusing to overwrite existing $DEST (it is not the MITNAC template; move it away first)" >&2
    exit 1
  fi
fi

# Escape characters that are special inside a sed replacement.
NAME_ESC=$(printf '%s' "$NAME" | sed -e 's/[&|\\]/\\&/g')

TMP=$(mktemp "${TMPDIR:-/tmp}/mitnac.XXXXXX")
trap 'rm -f "$TMP"' EXIT INT TERM

emit_template | sed -e "s|\[YEAR\]|$YEAR|g" -e "s|\[COPYRIGHT HOLDER\]|$NAME_ESC|g" > "$TMP"

# Safety: refuse to ship text where a placeholder failed to be replaced.
if grep -q '\[COPYRIGHT HOLDER\]\|\[YEAR\]' "$TMP"; then
  echo "apply.sh: template placeholders were not replaced; wrote nothing" >&2
  exit 1
fi

if [ "$DEST" = "-" ]; then
  cat "$TMP"
  exit 0
fi

cat "$TMP" > "$DEST_ABS"
chmod 644 "$DEST_ABS"

echo "apply.sh: wrote $DEST for \"$NAME\" (year $YEAR). Commit it. Done."
echo "Optionally add this badge to your README:"
echo '  [![License: MITNAC-1.0](https://img.shields.io/badge/License-MITNAC--1.0-red.svg)](LICENSE)'
