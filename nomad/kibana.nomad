job "kibana" {
  meta {
    # https://github.com/hashicorp/nomad/issues/3093
    force_restart = "a"
  }

  type = "service"

  datacenters = ["home"]

  constraint {
    attribute = "${node.unique.name}"
    value     = "raspter04.home"
  }

  group "kibana.server" {
    count = 1

    network {
      mode = "host"
      port "web" {
	static = "5601"
	to     = "5601"
      }
    }

    volume "kibana.data" {
      type            = "csi"
      source          = "nfs-kibana"
      access_mode     = "single-node-writer"
      attachment_mode = "file-system"
    }

    task "kibana.server" {
      driver = "docker"

      restart {
	attempts = 5
	delay    = "30s"
	mode     = "delay"
      }

      service {
	name = "kibana"
	address = "kibana.home"
	port    = "web"

	check {
	  type      = "http"
	  name      = "kibana.health"
	  path      = "/status"
	  interval  = "30s"
	  timeout   = "30s"
	  port      = "web"

	  check_restart {
	    limit = 0
	    grace = "30s"
	  }
	}
      }

      env {
	"sever.name"                        = "house"
	"server.ssl.enabled"                = "false"
	"xpack.security.authc.http.enabled" = "false"
      }

      config {
	image = "kibana/kibana:8.4.1"
	ports = ["web"]
      }
    }
  }
}
