facts:
	sudo ansible localhost -m setup

vars:
	ansible-playbook vars.yml --connection=local | sed 's/\\n/\n/g; s/\\"/"/g'

local:
	sudo -E ansible-playbook localhost.yml --connection=local

telegraf-local:
	sudo -E ansible-playbook telegraf-local.yml --connection=local

consul-local:
	sudo -E ansible-playbook consul-local.yml --connection=local

nomad-local:
	sudo -E ansible-playbook nomad-local.yml --connection=local

telegraf:
	ansible-playbook telegraf.yml -i inventory.yml -b

service-data-volume:
	ansible-playbook service_data_volume.yml -i inventory.yml -b

influxdb:
	ansible-playbook influxdb.yml -i inventory.yml -b

elasticsearch:
	ansible-playbook elasticsearch.yml -i inventory.yml -b

consul-server:
	ansible-playbook consul-server.yml -i inventory.yml -b

registry:
	ansible-playbook registry.yml -i inventory.yml -b

vault:
	sudo -E ansible-playbook vault.yml -i inventory.yml -b

nomad-server:
	ansible-playbook nomad-server.yml -i inventory.yml -b

nomad-clients:
	ansible-playbook nomad-clients.yml -i inventory.yml -b

consul-clients:
	ansible-playbook consul-clients.yml -i inventory.yml -b
