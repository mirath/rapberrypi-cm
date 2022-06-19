ui = true

listener "tcp" {
  address     = "vault.home:8200"
  tls_disable = 1
}

storage "dynamodb" {
  ha_enabled = "false"
  region = "us-east-1"
  table = "home.vault"
  read_capacity = 5
  write_capacity = 5
}
