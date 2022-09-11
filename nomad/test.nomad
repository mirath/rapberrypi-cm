job "example" {
  datacenters = ["home"]

  type = "batch"

  group "test" {
    count = 1

    task "test" {
      driver = "raw_exec"

      template {
        data = <<EOF
{{ with secret "secret/data/kkoma" }}{{.Data.data.test}}{{end}}
EOF
        destination = "/home/raspter/test.txt"
      }

      config {
	command = "cat"
	args = ["test.txt"]
      }

      vault {
        policies = ["nomad-kkoma-secrets"]
      }
    }
  }
}
