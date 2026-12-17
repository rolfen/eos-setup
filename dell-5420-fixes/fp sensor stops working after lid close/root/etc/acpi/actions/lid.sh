state=$(echo "$1" | cut -d " " -f 3)
case "$state" in
    open)
		systemctl restart fprintd.service
		echo "lid opened, fprintd restarted" | systemd-cat
        ;;
    close)
		# systemctl kill -s SIGKILL fprintd.service    
		systemctl stop fprintd.service
		# systemctl mask fprintd.service
		echo "lid closed, fprintd stopped" | systemd-cat
        ;;
    *)
		echo "unknown state: $state" | systemd-cat
        # panic: not a state I know about!
esac


