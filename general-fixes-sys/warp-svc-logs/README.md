# Cloudflare Warp Service too much log info in journal

Thankfully warp-svc implement log levels properly so you can do this:

```
sudo systemctl edit warp-svc.service
```

Add the following in the proper place (as indicated by comments) and save:

```
[Service]
LogLevelMax=3
```

0 logs nothing, 7 (the default) logs everything.

Make sure that the new configuration is loaded:

```
sudo systemctl daemon-reload
sudo systemctl restart warp-svc.service
```
