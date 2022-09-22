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
	  path      = "/api/status"
	  interval  = "30s"
	  timeout   = "30s"
	  port      = "web"

	  check_restart {
	    limit = 0
	    grace = "30s"
	  }
	}
      }

      # Kibana config
      template {
	data = <<EOT
server.host: 0.0.0.0
server.shutdownTimeout: 5s
elasticsearch.hosts: ['http://elasticsearch.home:9200']
monitoring.ui.container.elasticsearch.enabled: true
EOT
	destination = "config/kibana.yml"
      }

      # NodeJS config
      template {
	data = <<EOT
## Node command line options
## See `node --help` and `node --v8-options` for available options
## Please note you should specify one option per line

## max size of old space in megabytes
#--max-old-space-size=4096

## do not terminate process on unhandled promise rejection
 --unhandled-rejections=warn
EOT
	destination = "config/node.options"
      }

      env = {
	"sever.name"                        = "house"
	"server.ssl.enabled"                = "false"
	"xpack.security.authc.http.enabled" = "false"
      }

      config {
	image = "kibana:8.4.1"
	ports = ["web"]
	mount {
	  type = "bind"
	  source = "config"
	  target = "/usr/share/kibana/config"
	}
      }

      volume_mount {
	volume      = "kibana.data"
	destination = "/usr/share/kibana/data"
      }
    }
  }
}
