local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook localhost.yml --connection=local

vault-local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook vault.yml --connection=local

vars:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook vars.yml --connection=local | sed 's/\\n/\n/g; s/\\"/"/g'

telegraf:
	ANSIBLE_NOCOWS=1 if test -n "$(SYSTEM)"; then sudo -E ansible-playbook telegraf.yml --connection=local --extra-vars "system_name=$(SYSTEM)"; else echo "ERROR: Must run 'make SYSTEM=<system name>' telegraf"; fi

influxdb:
	ANSIBLE_NOCOWS=1 ansible-playbook influxdb.yml -i inventory.yml -bK

grafana:
	ANSIBLE_NOCOWS=1 ansible-playbook grafana.yml -i inventory.yml

vault:
	ANSIBLE_NOCOWS=1 ansible-playbook vault.yml -i inventory.yml

nomad-server:
	ANSIBLE_NOCOWS=1 ansible-playbook nomad-server.yml -i inventory.yml -bK

nomad-client:
	ANSIBLE_NOCOWS=1 ansible-playbook nomad-client.yml -i inventory.yml -bK

consul:
	ANSIBLE_NOCOWS=1 ansible-playbook consul.yml -i inventory.yml -bK

service-data-volume:
	ANSIBLE_NOCOWS=1 ansible-playbook service_data_volume.yml -i inventory.yml -bK

facts:
	ANSIBLE_NOCOWS=1 sudo ansible localhost -m setup
