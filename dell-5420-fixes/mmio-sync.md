Set Intel intel-rapl-mmio constraits to the intel-rapl defaults.

This would give the CPU a much larger thermal envelope, similar to Windows performance.

```
sudo mkdir -p /opt/rapl-mmio-sync
```

-----
```
sudo tee /etc/systemd/system/sync-rapl-mmio.service >/dev/null <<'EOF'
[Unit]
Description=Copy intel-rapl:0 constraints to intel-rapl-mmio:0
DefaultDependencies=no
After=systemd-modules-load.service local-fs.target
Before=sysinit.target shutdown.target
Conflicts=shutdown.target

[Service]
Type=oneshot
ExecStart=/opt/rapl-mmio-sync/sync-rapl-mmio.sh
RemainAfterExit=yes

[Install]
WantedBy=sysinit.target
EOF

sudo systemctl daemon-reload
sudo systemctl enable --now sync-rapl-mmio.service
```


-----------

```
sudo tee /opt/rapl-mmio-sync/sync-rapl-mmio.sh >/dev/null <<'EOF'
#!/bin/sh
for i in 0 1; do
    for attr in power_limit_uw time_window_us; do
        src="/sys/class/powercap/intel-rapl:0/constraint_${i}_${attr}"
        dst="/sys/class/powercap/intel-rapl-mmio:0/constraint_${i}_${attr}"
        if [ -r "$src" ] && [ -w "$dst" ]; then
            val=$(cat "$src" 2>/dev/null) || continue
            [ -n "$val" ] && printf '%s\n' "$val" > "$dst" 2>/dev/null || true
        fi
    done
done
EOF

sudo chmod +x /opt/rapl-mmio-sync/sync-rapl-mmio.sh
```


---------------

```
sudo tee /etc/modules-load.d/rapl-mmio-sync.conf >/dev/null <<'EOF'
intel_rapl_common
intel_rapl_msr
processor_thermal_rapl
EOF
```
