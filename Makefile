TARGET_IP := 192.168.56.101

.PHONY: help up down status shell-attacker scan evidence-hash clean

help:
	@echo "Comandos disponibles del laboratorio DevSecOps (Metasploitable3):"
	@echo "  make up              - Levanta la VM Metasploitable3 y los contenedores"
	@echo "  make status          - Verifica conectividad ICMP hacia $(TARGET_IP)"
	@echo "  make shell-attacker  - Abre terminal interactiva en el contenedor atacante"
	@echo "  make scan            - Ejecuta escaneo Nmap y guarda evidencia"
	@echo "  make evidence-hash   - Genera hashes SHA-256 de las evidencias"
	@echo "  make down            - Apaga la VM y detiene los contenedores"
	@echo "  make clean           - Destruye por completo la VM y los contenedores"

up:
	vagrant up
	docker compose up -d

status:
	@echo "--- Verificando conectividad con Metasploitable3 ($(TARGET_IP)) ---"
	ping -c 3 $(TARGET_IP)
	@echo "--- Estado de contenedores ---"
	docker compose ps

shell-attacker:
	docker exec -it secops-attacker bash

scan:
	docker exec secops-attacker bash -c "mkdir -p /evidencias/raw_scans && nmap -sC -sV -p- -T4 -oA /evidencias/raw_scans/nmap_initial $(TARGET_IP)"
	$(MAKE) evidence-hash

evidence-hash:
	find evidencias -type f ! -name "hashes_evidencia.sha256" -exec sha256sum {} + > evidencias/hashes_evidencia.sha256
	@echo "Hashes SHA-256 actualizados en evidencias/hashes_evidencia.sha256"

down:
	vagrant halt
	docker compose stop

clean:
	vagrant destroy -f
	docker compose down -v
