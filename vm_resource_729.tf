/*
This is a Terraform configuration file generated on 2025-10-11.
It defines a resource for a virtual machine instance.
The filename is randomly generated as part of the request.
*/

# Define a virtual machine resource
# The specific resource type (e.g., aws_instance, google_compute_instance) depends on the target cloud provider.
# This example uses a generic placeholder. A real configuration would require specific provider setup.

resource "libvirt_domain" "vm_example" {
  name   = "my-vm-instance"
  memory = 512
  vcpu   = 2

  disk {
    volume_id = libvirt_volume.vm_disk.id
  }

  network_interface {
    network_name = "default"
  }
}

resource "libvirt_volume" "vm_disk" {
  name   = "vm-disk.qcow2"
  source = "/var/lib/libvirt/images/base_image.qcow2" # Example base image
  format = "qcow2"
}