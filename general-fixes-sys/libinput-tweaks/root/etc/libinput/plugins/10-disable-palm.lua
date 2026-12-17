libinput:register({1})

libinput:connect("new-evdev-device", function(device)
    local udev = device:udev_properties()
    if udev["ID_INPUT_TOUCHPAD"] then
        libinput:log_info("Disabling touchpad palm detection on " .. device:name())
        device:disable_feature("touchpad-palm-detection")
    end
end)
