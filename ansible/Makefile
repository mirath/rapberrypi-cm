facts:
	ANSIBLE_NOCOWS=1 sudo ansible localhost -m setup

vars:
	ANSIBLE_NOCOWS=1 ansible-playbook vars.yml --connection=local | sed 's/\\n/\n/g; s/\\"/"/g'

local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook localhost.yml --connection=local

telegraf-local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook telegraf-local.yml --connection=local

consul-local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook consul-local.yml --connection=local

nomad-local:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook nomad-local.yml --connection=local

telegraf:
	ANSIBLE_NOCOWS=1 ansible-playbook telegraf.yml -i inventory.yml -b

service-data-volume:
	ANSIBLE_NOCOWS=1 ansible-playbook service_data_volume.yml -i inventory.yml -b

influxdb:
	ANSIBLE_NOCOWS=1 ansible-playbook influxdb.yml -i inventory.yml -b

elasticsearch:
	ANSIBLE_NOCOWS=1 ansible-playbook elasticsearch.yml -i inventory.yml -b

consul-server:
	ANSIBLE_NOCOWS=1 ansible-playbook consul-server.yml -i inventory.yml -b

vault:
	ANSIBLE_NOCOWS=1 sudo -E ansible-playbook vault.yml -i inventory.yml -b

nomad-server:
	ANSIBLE_NOCOWS=1 ansible-playbook nomad-server.yml -i inventory.yml -b

nomad-clients:
	ANSIBLE_NOCOWS=1 ansible-playbook nomad-clients.yml -i inventory.yml -b

consul-clients:
	ANSIBLE_NOCOWS=1 ansible-playbook consul-clients.yml -i inventory.yml -b
