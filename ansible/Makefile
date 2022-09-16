facts:
	ANSIBLE_NOCOWS=1 sudo ansible localhost -m setup

vars:
	ANSIBLE_NOCOWS=1 ansible-playbook vars.yml --connection=local | sed 's/\\n/\n/g; s/\\"/"/g'

local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook localhost.yml --connection=local

telegraf-local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook telegraf-local.yml --connection=local

telegraf:
	ANSIBLE_NOCOWS=1 ansible-playbook telegraf.yml -i inventory.yml -bK

service-data-volume:
	ANSIBLE_NOCOWS=1 ansible-playbook service_data_volume.yml -i inventory.yml -bK

influxdb:
	ANSIBLE_NOCOWS=1 ansible-playbook influxdb.yml -i inventory.yml -bK

consul:
	ANSIBLE_NOCOWS=1 ansible-playbook consul.yml -i inventory.yml -bK

vault:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook vault.yml -i inventory.yml -bK

nomad-server:
	ANSIBLE_NOCOWS=1 ansible-playbook nomad-server.yml -i inventory.yml -bK

nomad-clients:
	ANSIBLE_NOCOWS=1 ansible-playbook nomad-clients.yml -i inventory.yml -bK

grafana:
	ANSIBLE_NOCOWS=1 ansible-playbook grafana.yml -i inventory.yml
