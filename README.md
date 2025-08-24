# mini-DSB (dataset: ai-lab/MBD-mini)

Repositório leve para trabalhar localmente com o dataset MBD-mini e manter uma receita reprodutível
(sem versionar os arquivos grandes no Git).

Este repo **não** armazena os `.tar.gz`; eles são baixados sob demanda via CLI.

Pré-requisitos:
- Python 3.12+
- pipx
- Hugging Face CLI (instale com: pipx install "huggingface_hub[cli]" && pipx inject huggingface-hub hf_transfer)

Como baixar (retomável):
  export HF_HUB_ENABLE_HF_TRANSFER=1
  hf download ai-lab/MBD-mini --repo-type dataset --local-dir .

Baixar por partes (útil em rede instável):
  hf download ai-lab/MBD-mini --repo-type dataset --include "README.md" ".gitattributes" "client_split.tar.gz" "targets.tar.gz" --local-dir .
  hf download ai-lab/MBD-mini --repo-type dataset --include "detail.tar.gz" --local-dir .
  hf download ai-lab/MBD-mini --repo-type dataset --include "ptls.tar.gz"   --local-dir .

Verificação rápida:
  for f in client_split.tar.gz targets.tar.gz detail.tar.gz ptls.tar.gz; do
    echo "Testando $f ..."
    tar -tzf "$f" >/dev/null || echo "ERRO: $f corrompido"
  done

Estrutura esperada:
  client_split.tar.gz  (~4 MB)
  targets.tar.gz       (~8 MB)
  detail.tar.gz        (≈1.9 GB)
  ptls.tar.gz          (≈1.4 GB)

Git (repo leve) — ignorados por padrão:
  .cache/
  *.tar.gz
  *.zip
  *.7z

Fonte do dataset:
  https://huggingface.co/datasets/ai-lab/MBD-mini
