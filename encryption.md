sudo cryptsetup luksFormat \
  --type luks2 \
  --cipher aes-xts-plain64 \
  --key-size 256 \
  --sector-size 4096 \
  --pbkdf argon2id \
  /dev/nvme0n1pX

sudo cryptsetup open \
  --allow-discards \
  --perf-no_read_workqueue \
  --perf-no_write_workqueue \
  --persistent \
  /dev/nvme0n1pX luks2

sudo mkfs.btrfs -L luksie /dev/mapper/luks2