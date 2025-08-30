#!/bin/bash
# Infraestrutura como Código - Criação de diretórios, grupos, usuários e permissões
# Compatível com Debian/Ubuntu e CentOS/RHEL (usa apt ou yum conforme disponível)
set -euo pipefail

if [ "$EUID" -ne 0 ]; then
  echo "Por favor, execute como root (use sudo)." >&2
  exit 1
fi

echo ">> Atualizando repositórios do sistema..."
if command -v apt-get >/dev/null 2>&1; then
  apt-get update -y
elif command -v yum >/dev/null 2>&1; then
  yum update -y
fi

echo ">> Criando diretórios..."
mkdir -p /publico /adm /ven /sec

echo ">> Criando grupos..."
for group in GRP_ADM GRP_VEN GRP_SEC; do
  if ! getent group "$group" >/dev/null 2>&1; then
    groupadd "$group"
  else
    echo "   - Grupo $group já existe."
  fi
done

create_user() {
  local user="$1"
  local group="$2"
  if id -u "$user" >/dev/null 2>&1; then
    echo "   - Usuário $user já existe."
    usermod -aG "$group" "$user"
  else
    useradd -m -s /bin/bash -G "$group" "$user"
    echo "${user}:Senha123" | chpasswd
    passwd -e "$user" >/dev/null 2>&1 || true   # força troca de senha no 1º login (se suportado)
    echo "   + Usuário $user criado e adicionado ao grupo $group."
  fi
}

echo ">> Criando usuários e vinculando aos grupos..."
# ADM
create_user carlos GRP_ADM
create_user maria GRP_ADM
create_user joao GRP_ADM

# VENDAS
create_user debora GRP_VEN
create_user sebastiana GRP_VEN
create_user roberto GRP_VEN

# SECRETARIA
create_user josefina GRP_SEC
create_user amanda GRP_SEC
create_user rogerio GRP_SEC

echo ">> Ajustando proprietários e permissões dos diretórios..."
chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm /ven /sec
chmod 777 /publico

echo "✅ Concluído com sucesso!"
