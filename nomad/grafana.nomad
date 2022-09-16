job "grafana" {
  datacenters = ["home"]

  type = "service"

  # group "grafana.ingressgw" {
  #   network {
  #     mode = "bridge"
  #     port "inbound" {
  #     }
  #   }
    
  #   service {
  #     name = "grafana.home"
  #     port = ""

  #     connect {
  # 	gateway {
  # 	  ingress {
  # 	    listener {
  # 	      port = 80
  # 	      protocol = "tcp"
  # 	      service {
  # 		name = "grafana"
  # 	      }
  # 	    }
  # 	    tls {
  # 	      enabled = false
  # 	    }
  # 	  }
  # 	}
  #     }
  #   }
  # }

  group "grafana.server" {
    count = 1
    service {
      name = "grafana"
    }

    task "grafana.server" {
      driver = "docker"

      vault {
	policies = ["nomad-grafana-secrets"]
      }

      template {
	data = <<EOT
{{ with secret "secret/data/grafana"}}
      GF_SECURITY_ADMIN_PASSWORD = {{.Data.data.admin_pass}}
{{end}}
EOT
	env = true
      }

      env {
	GF_SECURITY_ADMIN_USER = "admin"
	GF_AUTH_ANONYMOUS_ENABLED = "true"
	GF_AUTH_ANONYMOUS_ORG_NAME = "House"
	GF_AUTH_ANONYMOUS_ORG_ROLE = "Editor"
      }
      
      config {
	image = "grafana/grafana:9.1.5"
      }
    }
  }
}
