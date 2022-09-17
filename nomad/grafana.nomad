job "grafana" {
  meta {
    # https://github.com/hashicorp/nomad/issues/3093
    force_restart = "a"
  }

  type = "service"

  datacenters = ["home"]

  constraint {
    attribute = "${node.unique.name}"
    value     = "raspter03.home"
  }

  group "grafana.server" {
    count = 1

    network {
      mode = "host"
      port "web" {
	static = "3000"
	to     = "3000"
      }
    }

    volume "grafana.data" {
      type            = "csi"
      source          = "nfs-grafana"
      access_mode     = "single-node-writer"
      attachment_mode = "file-system"
    }

    task "grafana.server" {
      driver = "docker"

      service {
	name = "grafana"
      }

      vault {
	policies = ["nomad-grafana-secrets"]
      }

      template {
	data = <<EOT
{{ with secret "secret/data/grafana"}}
      GF_SECURITY_ADMIN_PASSWORD = {{.Data.data.admin_pass}}
{{end}}
EOT
	destination = "secrets.txt"
	env = true
      }

      env {
	GF_SECURITY_ADMIN_USER     = "admin"
	GF_AUTH_ANONYMOUS_ENABLED  = "true"
	GF_AUTH_ANONYMOUS_ORG_NAME = "Main Org."
	GF_AUTH_ANONYMOUS_ORG_ROLE = "Editor"
      }

      config {
	image = "grafana/grafana:9.1.5"
	ports = ["web"]
      }

      volume_mount {
	volume      = "grafana.data"
	destination = "/var/lib/grafana"
      }
    }
  }
}
