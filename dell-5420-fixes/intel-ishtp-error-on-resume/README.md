On resume from hibernate I can see error (todo: attach screenshot) "ISHTP: Protocol init failed."

Presumably the device is not shut down on hibernate and initrd is finding it in an unexpected state. Or something like that. Maybe unloading the module pre-hibernate would fix it.

However since this was traced to the driver in initrd which I don't really need, I elected to remove it from initrd.



