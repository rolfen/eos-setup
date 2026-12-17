Yet another hard to trace issue:

Hibernate works when triggered via menu or terminal

When KDE maps the power button to "hibernate" then it would start hibernating then wake up again.

Sometimes it wakes up immediately, sometimes after a few seconds.

Sometimes if I press again and again eventually it will hibernate.

This shows devices which trigger wakeup:

```
for d in /sys/class/wakeup/wakeup*; do printf "%12s | %-10s | count=%-4s | %s\n"
    "$(cat "$d/last_change_ms")"
    "$(basename "$d")"
    "$(cat "$d/wakeup_count")"
    "$(cat "$d/name")"; 
done | sort -n|tail -9
```

mmc0 triggers wakeups (sd card reader).

Let's disable it.

```
sudo rmmod  rtsx_pci_sdmmc
sudo rmmod  rtsx_pci
sudo rmmod  mmc_core
```

Now it shows the LID sensor triggering wakeups instead!

We can disable that too

```
echo LID0|sudo tee  /proc/acpi/wakeup
```

Now hibernate works when I press the power button!

It's weird because when the button is un-mapped (does nothing) and it is pressed, these wakeups are not triggered.

The wakeups seem to be triggered when hibernating throught menu as well but they dont interrupt hibernation.
