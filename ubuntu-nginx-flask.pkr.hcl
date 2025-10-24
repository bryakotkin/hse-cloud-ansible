packer {
  required_plugins {
    yandex = {
      version = "~> 1"
      source  = "github.com/hashicorp/yandex"
    }
    ansible = {
      version = "~> 1"
      source = "github.com/hashicorp/ansible"
    }
  }
}

source "yandex" "ubuntu-nginx-flask" {
  folder_id           = "<your folder_id>"
  source_image_family = "ubuntu-2204-lts"
  ssh_username        = "ubuntu"
  use_ipv4_nat        = "true"
  image_description   = "ubuntu nginx flask"
  image_family        = "ubuntu-2204-lts"
  image_name          = "ubuntu-nginx-flask"
  subnet_id           = "<your subnet_id>"
  disk_type           = "network-ssd"
  zone                = "ru-central1-a"
}

build {
  sources = ["source.yandex.ubuntu-nginx-flask"]

  provisioner "ansible" {
    playbook_file = "./site.yml"
    user = "ubuntu"
    extra_arguments = [
      "--verbose"
    ]
  }
}