#!/bin/bash
export PATH=$PATH:/usr/share/openvswitch/scripts
export DB_SOCK=/var/run/openvswitch/db.sock
export LD_LIBRARY_PATH=/usr/lib64/dpdk-pmds-22.0

# DPDK SETUP AND OVS STARTUP
ovs-ctl --no-ovs-vswitchd start
ovs-vsctl --no-wait set Open_vSwitch . other_config:dpdk-init=true
ovs-ctl --no-ovsdb-server --db-sock="$DB_SOCK" start

# OVS CHECKS
ovs-vsctl get Open_vSwitch . dpdk_initialized
ovs-vswitchd --version
ovs-vsctl get Open_vSwitch . dpdk_version

# DPDK BRIDGE SETUP
DPDK_BR0=dpdk-br0
DPDK_BR0_IF0=dpdk-test0-if0
DPDK_BR0_IF1=dpdk-test1-if0
ovs-vsctl add-br $DPDK_BR0 -- set bridge $DPDK_BR0 datapath_type=netdev
ovs-vsctl add-port $DPDK_BR0 $DPDK_BR0_IF0 -- set Interface $DPDK_BR0_IF0 type=dpdkvhostuserclient options:vhost-server-path=/tmp/$DPDK_BR0_IF0
ovs-vsctl add-port $DPDK_BR0 $DPDK_BR0_IF1 -- set Interface $DPDK_BR0_IF1 type=dpdkvhostuserclient options:vhost-server-path=/tmp/$DPDK_BR0_IF1

# BRIDGE / PORT CHECKS
ovs-vsctl list Bridge $DPDK_BR0
ovs-vsctl list Interface $DPDK_BR0_IF0
ovs-vsctl list Interface $DPDK_BR0_IF1
