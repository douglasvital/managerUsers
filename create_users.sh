#!/bin/bash


USERS=("guest10" "guest11" "guest12" "guest13")
PASSWORD="Senha123"
COMMENT="Usuário Convidado"

echo "---"
echo "Iniciando a criação de usuários do sistema..."
echo "---"

# Loop através da lista de usuários
for USERNAME in "${USERS[@]}"; do
    echo "  > Criando usuário: ${USERNAME}..."

    # Cria o usuário com o comentário e shell padrão
    useradd -c "${COMMENT}" -s /bin/bash -m "${USERNAME}"

    # Define a senha de forma segura e força a troca no primeiro login
    echo "${USERNAME}:${PASSWORD}" | chpasswd
    passwd -e "${USERNAME}"

    echo "    - Usuário ${USERNAME} criado com sucesso."
done

echo "---"
echo "Todos os usuários foram criados com sucesso!"
echo "---"