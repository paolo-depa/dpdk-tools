#!/bin/bash
if [[ `id -u` != 0 ]]; then
	echo 'Must be run as root!'
	exit 1
fi

export PATH=$PATH:/usr/share/openvswitch/scripts
export DB_SOCK=/var/run/openvswitch/db.sock
export LD_LIBRARY_PATH=/usr/lib64/dpdk-pmds-22.0

# OVS STARTUP
ovs-ctl start
echo 4096 > /proc/sys/vm/nr_hugepages
