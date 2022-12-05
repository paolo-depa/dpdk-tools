#!/bin/bash

# RUN AS ROOT!!
export LD_LIBRARY_PATH=/usr/lib64/dpdk-pmds-22.0
dpdk-testpmd  -l 0,2,3,4,5 --socket-mem=1024 -n 4     --vdev 'net_vhost0,iface=/tmp/vhost-user1'     --vdev 'net_vhost1,iface=/tmp/vhost-user2' --     --portmask=f -i --rxq=1 --txq=1     --nb-cores=4 --forward-mode=io
