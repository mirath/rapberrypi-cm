local:
	sudo ansible-playbook localhost.yml --connection=local

tsdb:
	ansible-playbook tsdb.yml -i inventory.yml --ask-pass

facts:
	sudo ansible localhost -m setup
