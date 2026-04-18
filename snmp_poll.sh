#!/bin/bash
source ./snmp_config.sh
while true; do 
timestamp=$(date "+%Y-%m-%d %H-%M-%S")
sysname=$(snmpget -v 2c -c $com $targ $oidname | awk -F': ' '{print $2}')
sysloc=$(snmpget -v 2c -c $com $targ $oidloc | awk -F': ' '{print $2}')
sysuptime=$(snmpget -v 2c -c $com $targ $oiduptime | awk -F'Timeticks: ' '{print $2}')
sysdesc=$(snmpget -v 2c -c $com $targ $oiddesc | awk -F'STRING: ' '{print $2}')
if [ -z "$sysname" -o -z "$sysloc" -o -z "$sysuptime" -o -z "$sysdesc" ]; then 
echo " [$timestamp] [alerte] $targ  doesn't answer !" | tee -a $logfile
else
echo "[$timestamp] [ok] $sysname $sysloc $sysuptime $sysdesc" | tee -a $logfile
fi
sleep $int
done
