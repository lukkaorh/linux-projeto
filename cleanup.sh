#!/bin/bash
# Script de limpeza para desfazer o que foi criado pelo iac_estrutura.sh
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "Por favor, execute como root (use sudo)." >&2
  exit 1
fi

USERS=(carlos maria joao debora sebastiana roberto josefina amanda rogerio)
DIRS=(/publico /adm /ven /sec)
GROUPS=(GRP_ADM GRP_VEN GRP_SEC)

echo ">> Removendo usuários..."
for u in "${USERS[@]}"; do
  if id -u "$u" >/dev/null 2>&1; then
    userdel -r "$u"
    echo "   - $u removido."
  fi
done

echo ">> Removendo diretórios..."
for d in "${DIRS[@]}"; do
  if [ -d "$d" ]; then
    rm -rf "$d"
    echo "   - $d removido."
  fi
done

echo ">> Removendo grupos..."
for g in "${GROUPS[@]}"; do
  if getent group "$g" >/dev/null 2>&1; then
    groupdel "$g"
    echo "   - $g removido."
  fi
done

echo "✅ Limpeza concluída."
