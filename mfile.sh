#!/bin/bash

cat << 'EOF' > Makefile
TARGET_IP := 192.168.56.101

.PHONY: help up down status shell-attacker scan evidence-hash clean

help: 
      @echo "Commandos disponibles para practica Metaspoitable3:"
      @echo "  make up                   - levanta la VM Metaspoitable3 y los contenedores (attacker y localStack)"
      @echo "  make status               - Verifica conectividad ICMP hacia $(TARGET_IP) y esdao de sercicios"
      @echo "  make  shell-attacker      - Abre una terminal interactiva dentro del contenedor atacante"
      @echo "  make scan                 - Ejecuta escaneo inicial Nmap y guarda evidencia en ./evidencias/raw_scans"
      @echo "  make evidence-hash        - Genera/actualiza hashes SHA-256 de todas las evidencias"
      @echo "  make down                 - Apaga la VM y detiene los contenedores sin destruir datos"
      @echo "  make clean                - Destruye por completo la VM y los contenedores"


up: 
     vagrant up
     docker compose up -d

status:
     @echo " -- Verificando conectividad con Metasploitable3 ($(TARGET_IP)) ---"
     ping -c 3 $(TARGET_IP)
     @echo "--- Estado de contenedores ---"
     docker compose ps

shell-attacker:
     docker exec -it secops-attacker bash

scan:
     docker exec secops-attacker bash -c "mkdir -p /evidencias/raw_scans && namp -sC -sV -p -T4 -oA /evidencias/raw_scans/nmap_initial $(TARGET_IP)"
     $(MAKE) evidence-hash

evidence-hash:
     find evidencias -type f ! -name "hashes_evidencias.sha256" -exec sha256sum {} + > evidencias/hashes_evidencias.sha256
     @echo "Hashes SHA-256 actualizados en evidencias/hashes_evidencias.sha256"

down:
    vagrant halt
    docker compose stop

clean:
    vagrant destroy -f
    docker compose down -v

EOF

git add .gitignore Vagrantfile docker-compose.yml Makefile maquinas.sh mfile.sh
git commit -m "inicializacion de estructuras base DevSecOps para Metasploitable3"
