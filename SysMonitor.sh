DEPENDENCIES=("bc" "notify-send" "sensors" "mako")

for cmd in "${DEPENDENCIES[@]}"; do
	if ! command -v "$cmd" &> /dev/null; then
		echo "Error: '$cmd' is not installed. Please install it to run this script."
		#err exit
		exit 1
	fi
done


#System Info

DISK_INFO=$(df -h | grep -E "nvme|sd" | awk '{print $1, $4}')

RAM_INFO=$(free -m | grep Mem | awk '{print $4}')

echo "----- SYSTEM STATUS -----"
echo " "
echo "Disks:"
echo "$DISK_INFO free"
echo " "
echo " Mem:"
echo "           $RAM_INFO MB free"
echo "-------------------------"

#Thresholds
CPU_LIMIT=75
MEM_LIMIT=28

#CPU=?
#I not use sed, it's too hard for me. awk more easy
CPU_LOAD=$( top -bn1 | grep "Cpu(s)" | awk '{print 100 - $8}')

#Text Out
echo " "
echo "------ SYSTEM LOAD ------"
echo " "
echo "CPU: $CPU_LOAD%"

#CPU Sys Alert
if (( $(echo "$CPU_LOAD > $CPU_LIMIT" | bc -l) )); then
	if command -v notify-send >/dev/null; then
		notify-send "CPU ALERT" "Load: $CPU_LOAD%"
	else
		echo "ALARM: CPU Load is $CPU_LOAD%"
	fi
fi

