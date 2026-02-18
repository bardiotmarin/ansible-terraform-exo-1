packer {
  required_plugins {
    docker = {
      version = ">= 1.0.8"
      source  = "github.com/hashicorp/docker"
    }
    ansible = {
      version = ">= 1.1.0"
      source  = "github.com/hashicorp/ansible"
    }
  }
}

source "docker" "ubuntu" {
  image  = "ubuntu:22.04"
  commit = true
  run_command = ["-d", "-i", "-t", "--name", "packer-build", "{{.Image}}", "/bin/bash"]
  changes = [
    "ENTRYPOINT [\"/entrypoint.sh\"]"
  ]
}

build {
  name    = "lamp-stack-docker"
  sources = ["source.docker.ubuntu"]

  # Standard minimal Ubuntu doesn't have Python/Sudo, required for Ansible
  # We also install Ansible inside the container to use "ansible-local" provisioner
  # We set DEBIAN_FRONTEND=noninteractive to avoid timezone prompts hanging the build
  provisioner "shell" {
    environment_vars = [
      "DEBIAN_FRONTEND=noninteractive"
    ]
    inline = [
      "apt-get update",
      "apt-get install -y python3 sudo ansible"
    ]
  }

  # Provisioning with Ansible Local (runs inside the container)
  provisioner "ansible-local" {
    playbook_file = "../ansible/playbook.yml"
    playbook_dir  = "../ansible"
  }

  # Copy entrypoint script
  provisioner "file" {
    source      = "../ansible/entrypoint.sh"
    destination = "/entrypoint.sh"
  }

  # Make entrypoint executable and set CMD
  provisioner "shell" {
    inline = [
      "chmod +x /entrypoint.sh"
    ]
  }

  post-processor "docker-tag" {
    repository = "lamp-stack-image"
    tag        = ["latest"]
  }
}
