DISK_INFO=$(df -h | grep -E "nvme|sd" | awk '{print $1, $4}')

RAM_INFO=$(free -m | grep Mem | awk '{print $4}')

echo "----- SYSTEM STATUS -----"
echo "Disks:"
echo "$DISK_INFO free"
echo " "
echo " Mem:"
echo "           $RAM_INFO MB free"
echo "-------------------------"
