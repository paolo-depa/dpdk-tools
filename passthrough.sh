#!/bin/bash
#

# The following can be taken from the output of:
# lshw -c network -businfo
#
NIC_PCI_ADDR='0000:00:1f.6'
NIC_DRIVER='e1000e'
#output of cat /sys/bus/pci/devices/$NIC_PCI_ADDR/vendor
NIC_VENDOR='8086'

#output of cat /sys/bus/pci/devices/$NIC_PCI_ADDR/device
NIC_DEVICE='0d4c'

echo $NIC_PCI_ADDR > /sys/bus/pci/drivers/$NIC_DRIVER/unbind

modprobe vfio-pci
# The following path will be available provided that vfio-pci loaded correctly
ls /sys/bus/pci/drivers/vfio-pci
#lsmod | grep vfio

echo $NIC_VENDOR $NIC_DEVICE > /sys/bus/pci/drivers/vfio-pci/new_id


# Detach from Virsh devices belonging to the same IOMMU group of the NIC
# virsh nodedev-detach pci_0000_00_1f_0
# virsh nodedev-detach pci_0000_00_1f_3
# virsh nodedev-detach pci_0000_00_1f_4
# virsh nodedev-detach pci_0000_00_1f_5


# ROLLBACK
# echo 1 > /sys/bus/pci/devices/$NIC_PCI_ADDR/remove
# echo 1 > /sys/bus/pci/rescan
