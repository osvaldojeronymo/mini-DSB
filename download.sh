#!/usr/bin/env bash
set -euo pipefail
export HF_HUB_ENABLE_HF_TRANSFER=1
hf download ai-lab/MBD-mini --repo-type dataset --local-dir .
