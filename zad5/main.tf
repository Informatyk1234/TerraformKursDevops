terraform {
  required_providers {
    local = {
      source = "hashicorp/local"
    }
  }
}

provider "local" {}

variable "name" {
  type    = string
  #default = "kamil"
}

variable "topic" {
  type    = string
  #default = "kurs"
}

resource "local_file" "files" {
  filename = "${path.module}/raport.txt"
  
  content  = templatefile("${path.module}/raport.tftpl", 
						    { "name" = "${var.name}",
						      "topic" = "${var.topic}" 
						    }
						 )
}