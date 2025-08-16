#!/bin/bash

echo "Criando diretrórios.."

mkdir /publico
mkdir /adm
mkdir /ven
mkdir /sec

echo "Criando grupos de usuários.."

groupadd GRP_ADM
groupadd GRP_VEN
groupadd GRP_SEC

echo "Criando Usuários adicionando aos grupos.."

useradd carlos -c "Carlos ADM"  -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM
useradd maria -c "Maria ADM" -m -s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM
useradd joao -c "João ADM" -m s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_ADM

useradd debora -c "Debora VEN" -m s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN  
useradd sebastiana -c "Sebastiana VEN" -m s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN  
useradd roberto -c "Roberto VEN" -m s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_VEN

useradd josefina -c "Josefina SEC" -m s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC  
useradd paula -c "Paula SEC" -m s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC  
useradd rogerio -c "Rogerio SEC" -m s /bin/bash -p $(openssl passwd -crypt Senha123) -G GRP_SEC  

echo "Especificando permissões dos diretórios.."

chown root:GRP_ADM /adm
chown root:GRP_VEN /ven
chown root:GRP_SEC /sec

chmod 770 /adm
chmod 770 /ven
chmod 770 /sec
chmod 777 /publico

echo "Script realizado com sucesso..!"





