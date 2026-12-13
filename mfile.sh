#!/bin/bash

printf 'TARGET_IP := 192.168.56.101\n\n' > Makefile
printf '.PHONY: help up down status shell-attacker scan evidence-hash clean\n\n' >> Makefile
printf 'help:\n' >> Makefile
printf '\t@echo "Comandos disponibles del laboratorio DevSecOps (Metasploitable3):"\n' >> Makefile
printf '\t@echo "  make up              - Levanta la VM Metasploitable3 y los contenedores"\n' >> Makefile
printf '\t@echo "  make status          - Verifica conectividad ICMP hacia $(TARGET_IP)"\n' >> Makefile
printf '\t@echo "  make shell-attacker  - Abre terminal interactiva en el contenedor atacante"\n' >> Makefile
printf '\t@echo "  make scan            - Ejecuta escaneo Nmap y guarda evidencia"\n' >> Makefile
printf '\t@echo "  make evidence-hash   - Genera hashes SHA-256 de las evidencias"\n' >> Makefile
printf '\t@echo "  make down            - Apaga la VM y detiene los contenedores"\n' >> Makefile
printf '\t@echo "  make clean           - Destruye por completo la VM y los contenedores"\n\n' >> Makefile
printf 'up:\n\tvagrant up\n\tdocker compose up -d\n\n' >> Makefile
printf 'status:\n\t@echo "--- Verificando conectividad con Metasploitable3 ($(TARGET_IP)) ---"\n\tping -c 3 $(TARGET_IP)\n\t@echo "--- Estado de contenedores ---"\n\tdocker compose ps\n\n' >> Makefile
printf 'shell-attacker:\n\tdocker exec -it secops-attacker bash\n\n' >> Makefile
printf 'scan:\n\tdocker exec secops-attacker bash -c "mkdir -p /evidencias/raw_scans && nmap -sC -sV -p- -T4 -oA /evidencias/raw_scans/nmap_initial $(TARGET_IP)"\n\t$(MAKE) evidence-hash\n\n' >> Makefile
printf 'evidence-hash:\n\tfind evidencias -type f ! -name "hashes_evidencia.sha256" -exec sha256sum {} + > evidencias/hashes_evidencia.sha256\n\t@echo "Hashes SHA-256 actualizados en evidencias/hashes_evidencia.sha256"\n\n' >> Makefile
printf 'down:\n\tvagrant halt\n\tdocker compose stop\n\n' >> Makefile
printf 'clean:\n\tvagrant destroy -f\n\tdocker compose down -v\n' >> Makefile
