#!/bin/bash

DIRECTORIES=("/publico" "/adm" "/ven" "/sec")

declare -A GROUPS=(
    ["GRP_ADM"]="carlos maria joao"
    ["GRP_VEN"]="debora sebastiana roberto"
    ["GRP_SEC"]="josefina amanda rogerio"
)

TEMP_PASS="Senha123"

echo "---"
echo "Iniciando a configuração do sistema..."
echo "---"

echo "  > Criando os diretórios..."
for dir in "${DIRECTORIES[@]}"; do
    mkdir -p "${dir}"
    echo "    - Diretório ${dir} criado com sucesso."
done

echo "---"

echo "  > Criando os grupos de usuários..."
for group in "${!GROUPS[@]}"; do
    groupadd "${group}"
    echo "    - Grupo ${group} criado com sucesso."
done

echo "---"

echo "  > Criando os usuários e atribuindo-os aos grupos..."
for group in "${!GROUPS[@]}"; do
    members=(${GROUPS[${group}]})
    for user in "${members[@]}"; do
        echo "    - Criando o usuário ${user} no grupo ${group}..."
        
       
        useradd -m -s /bin/bash -p $(openssl passwd -crypt ${TEMP_PASS}) -G "${group}" "${user}"
        
        passwd -e "${user}"
    done
done

echo "---"


echo "  > Definindo as permissões dos diretórios..."

chmod 777 /publico
echo "    - Permissões de 777 aplicadas ao diretório /publico."

for group in "${!GROUPS[@]}"; do
    dir="/${group/GRP_/}"
    chown "root:${group}" "${dir}"
    chmod 770 "${dir}"
    echo "    - Permissões de 770 aplicadas ao diretório ${dir} para o grupo ${group}."
done

echo "---"
echo "Configuração do sistema concluída com sucesso! 🎉"
echo "---"