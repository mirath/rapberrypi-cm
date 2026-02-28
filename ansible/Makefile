facts:
	sudo ansible localhost -m setup

vars:
	ansible-playbook vars.yml --connection=local | sed 's/\\n/\n/g; s/\\"/"/g'

local:
	sudo -E ansible-playbook localhost.yml --connection=local

telegraf-local:
	sudo -E ansible-playbook telegraf-local.yml --connection=local -v

consul-local:
	sudo -E ansible-playbook consul-local.yml --connection=local -v

nomad-local:
	sudo -E ansible-playbook nomad-local.yml --connection=local -v

telegraf:
	ansible-playbook telegraf.yml -i inventory.yml -b -v

service-data-volume:
	ansible-playbook service_data_volume.yml -i inventory.yml -b -v

influxdb:
	ansible-playbook influxdb.yml -i inventory.yml -b -v

elasticsearch:
	ansible-playbook elasticsearch.yml -i inventory.yml -b -v

consul-server:
	ansible-playbook consul-server.yml -i inventory.yml -b -v

registry:
	ansible-playbook registry.yml -i inventory.yml -b -v

vault:
	ansible-playbook vault.yml -i inventory.yml -b -v

nomad-server:
	ansible-playbook nomad-server.yml -i inventory.yml -b -v

nomad-clients:
	ansible-playbook nomad-clients.yml -i inventory.yml -b -v

consul-clients:
	ansible-playbook consul-clients.yml -i inventory.yml -b -v
