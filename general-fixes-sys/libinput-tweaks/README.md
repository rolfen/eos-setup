Rebuild libinput with plugin autoload


```
pkgctl repo clone --protocol=https libinput
cd libinput/
subl PKGBUILD
```

add `-D autoload-plugins=true` to meson_options

```
makepkg -si
```
