# Raspberrypi Cm

Configuration management for the Raspberry Pi cluster

## Authentication
You need to setup Vault credentials via the env vars `ANSIBLE_HASHI_VAULT_ROLE_ID` and `ANSIBLE_HASHI_VAULT_SECRET_ID`. Values should be KeePass.

## Instance directory
### Raspter 1
MAC: e4:5f:01:cd:8e:71
IP: 192.168.100.101
DNS: raspter01.home
Functions:
- Storage (service-data-volume.home)
- InfluxDB (influxdb.home)
- ElasticSearch (elasticsearch.home)

### Raspter 2
MAC: e4:5f:01:57:85:5d
IP: 192.168.100.102
DNS: raspter02.home
Functions:
- Vault server (vault.home)
- Docker registry (registry.home)
- Consul server (consul.home)

### Raspter 3
MAC: e4:5f:01:53:17:e6
IP: 192.168.100.103
DNS: raspter03.home
Functions:
- Nomad server (nomad-server.home)

### Raspter 4
MAC: e4:5f:01:53:0f:b6
IP: 192.168.100.104
DNS: raspter04.home
Functions:
- General Purpose Node
