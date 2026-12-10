set -xe

if [ -e /.expanded ]
then
	exit 0
fi

BOOT_START=32768
BOOT_SIZE=$((100 * 1024 * 1024 / 512))

root_device=$(df / | grep /dev | awk '{print $1}' | sed -E 's#(/dev/mmcblk[0-9]+)p*[0-9]+#\1#')

if [ -z "$root_device" ]
then
	echo root device not found
fi

sfdisk --delete --force $root_device
printf "start=${BOOT_START}, size=${BOOT_SIZE}, bootable, type=EBD0A0A2-B9E5-4433-87C0-68B6B72699C7, name=system\n start=$((BOOT_START + BOOT_SIZE)), type=L\n" | sfdisk -a --force $root_device
partprobe $root_device
btrfs filesystem resize max /

touch /.expanded
