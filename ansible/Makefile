local:
	sudo -E ansible-playbook localhost.yml --connection=local

vault-local:
	sudo -E ansible-playbook vault.yml --connection=local

vars:
	sudo -E ansible-playbook vars.yml --connection=local | sed 's/\\n/\n/g; s/\\"/"/g'

telegraf:
	if test -n "$(SYSTEM)"; then sudo -E ansible-playbook telegraf.yml --connection=local --extra-vars "system_name=$(SYSTEM)"; else echo "ERROR: Must run 'make SYSTEM=<system name>' telegraf"; fi

tsdb:
	ansible-playbook tsdb.yml -i inventory.yml

grafana:
	ansible-playbook grafana.yml -i inventory.yml

vault:
	ansible-playbook vault.yml -i inventory.yml

nomad-server:
	ansible-playbook nomad-server.yml -i inventory.yml -bK

consul:
	ansible-playbook consul.yml -i inventory.yml -bK

service-data-volume:
	ansible-playbook service_data_volume.yml -i inventory.yml -bK

facts:
	sudo ansible localhost -m setup
