# Systemd Services for Bob Display

Auto-start Sway and Bob Display on your Pi 5.

## Install

```bash
# Copy services to systemd user directory
mkdir -p ~/.config/systemd/user
cp systemd/*.service ~/.config/systemd/user/

# Reload and enable
systemctl --user daemon-reload
systemctl --user enable sway.service
systemctl --user enable bob-display.service

# Enable lingering so services run without login
sudo loginctl enable-linger $USER
```

## Start/Stop

```bash
systemctl --user start sway.service
systemctl --user start bob-display.service

systemctl --user stop bob-display.service
systemctl --user stop sway.service
```

## View Logs

```bash
journalctl --user -u sway.service -f
journalctl --user -u bob-display.service -f
```

## Prerequisites

- `sway` installed: `sudo apt install sway`
- `bob-server-config` cloned to `~/bob-server-config`
- Docker installed and user in `docker` group
- User in `video` and `render` groups for GPU access
