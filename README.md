# Infraestrutura como Código (IaC) — Estrutura de Diretórios, Usuários, Grupos e Permissões

Este projeto automatiza, via **Bash**, a criação de:
- Diretórios: `/publico`, `/adm`, `/ven`, `/sec`
- Grupos: `GRP_ADM`, `GRP_VEN`, `GRP_SEC`
- Usuários e vinculações aos grupos
- Permissões:
  - `/publico`: `777`
  - `/adm`, `/ven`, `/sec`: `770` com **root** como owner e o grupo correspondente

> Compatível com Debian/Ubuntu e CentOS/RHEL (usa `apt` ou `yum` se disponíveis).

---

## Como executar

> **Pré-requisitos**: acesso sudo (root).

1. Copie os arquivos para a VM (ou crie-os nela).
2. Torne os scripts executáveis:
   ```bash
   chmod +x iac_estrutura.sh cleanup.sh
   ```
3. Execute o script principal:
   ```bash
   sudo ./iac_estrutura.sh
   ```

Senha padrão criada para todos os usuários: **`Senha123`** (o script força a troca no primeiro login quando suportado).

---

## Como validar

```bash
# Diretórios e permissões
ls -ld /publico /adm /ven /sec

# Grupos
getent group GRP_ADM GRP_VEN GRP_SEC

# Usuários criados
getent passwd | egrep 'carlos|maria|joao|debora|sebastiana|roberto|josefina|amanda|rogerio'
```

Esperado:
- `/publico` com `drwxrwxrwx` (777)
- `/adm`, `/ven`, `/sec` com `drwxrwx---` (770) e grupo correspondente
- Usuários presentes e associados a seus grupos

---

## Como entregar o projeto (GitHub)

1. **Crie um repositório** no GitHub (ex.: `iac-linux-estrutura`).
2. Dentro do diretório do projeto, rode:
   ```bash
   git init
   git add iac_estrutura.sh cleanup.sh README.md
   git commit -m "IaC Linux: diretórios, grupos, usuários e permissões"
   git branch -M main
   git remote add origin https://github.com/<seu-usuario>/iac-linux-estrutura.git
   git push -u origin main
   ```
3. Inclua no README:
   - Objetivo do projeto
   - Como executar
   - Como validar
   - Observações de segurança (alterar senha padrão no 1º login)

4. **Entrega**: compartilhe o link do repositório.

---

## Dicas e observações
- Execute em **ambiente de testes** (VM) — o script cria usuários e altera permissões em `/`.
- Após validar, é possível desfazer tudo rodando:
  ```bash
  sudo ./cleanup.sh
  ```
- Para tornar o script **idempotente**, ele verifica existência de grupos/usuários antes de criar.
