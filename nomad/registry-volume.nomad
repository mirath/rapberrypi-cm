id        = "nfs-registry"
name      = "nfs-registry"
plugin_id = "nfs"
type      = "csi"

capability {
  access_mode     = "single-node-writer"
  attachment_mode = "file-system"
}

mount_options {
  fs_type     = "nfs"
  mount_flags = ["noatime"]
}

context {
  server           = "service-data-volume.home"
  share            = "/opt/service_data/registry"
  mountPermissions = 0
}
