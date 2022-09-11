job "plugin.storage.nfs" {
  datacenters = ["home"]

  type = "system"

  group "nfs.nodes" {
    task "nfs.plugin" {
      driver = "docker"

      config {
        image = "registry.k8s.io/sig-storage/nfsplugin:v4.1.0"
        args = [
	  "--endpoint=unix://csi/csi.sock",
	  "--v=5",
	  "--nodeid=${node.unique.name}",
	  "--drivername=nfs.csi.k8s.io",
	  "--mount-permissions=0777",
        ]
        privileged = true
      }

      csi_plugin {
        id             = "nfs"
        type           = "node"
        mount_dir      = "/csi"
        health_timeout = "30s"
      }
    }
  }
}
