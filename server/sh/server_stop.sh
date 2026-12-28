#!/bin/sh
echo "shutdown" > /data/sh/monitor/game_web_state
echo "shutdown" > /data/sh/monitor/server_state
echo "shutdown" > /data/sh/monitor/center_state
echo "shutdown" > /data/sh/monitor/gateway_state
NODE=0
COOKIE=yxddzandroid
##Get the IP Address.
IPADDR=`ifconfig eth0 | grep -m 1 'inet' | awk '{print $2}' | sed -e "s/addr\://"`
NODE_NAME=server_manager@${IPADDR}

NODE_GATEWAY=yxddz_gateway@${IPADDR}

ulimit -SHn 102400

# define default configuration
POLL=true
SMP=auto
ERL_MAX_PORTS=32000
ERL_PROCESSES=500000
ERL_MAX_ETS_TABLES=1400

export ERL_MAX_PORTS
export ERL_MAX_ETS_TABLES

cd ../config
/usr/local/erlang/bin/erl -pa ../ebin \
    -detached \
    -name $NODE_NAME \
    -setcookie $COOKIE \
    -s server_manager stop $NODE_GATEWAY

echo "yxddz_server stopping..."
echo "wait for 30s..."

sleep 30

. /data/save/role.txt
##server_gateway状态 
sleep 30
while true;do
        gateway_process_num=`ps axu | grep "/usr/local/erlang/lib/erlang/erts-7.3/bin/beam.smp " | grep gateway | grep test | grep -v grep | wc -l`
        gateway_port_num=`echo ${Pub_IP} 7788 | xargs telnet | wc -l`
        if [[ ${gateway_process_num} -lt 1 && ${gateway_port_num} -lt 3 ]];then
                break
        else
                sleep 30
                continue
        fi
done
