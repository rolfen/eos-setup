Fingerprint sensor silently fails and stops working until reboot, after lid is closed and reopened - in particular when closing the lid only turns off the display.

Suspect fact: when this happens sometimes the palmrest area where the CV3 would be located feels warm.

Fix is two parts.

1. Systemd override that inhibits fprintd from starting when lid is closed
2. acpid rule that stops frpintd when the lid is closed and restarts it when it is opened.

How to apply fix:

install acpid

Apply configs
