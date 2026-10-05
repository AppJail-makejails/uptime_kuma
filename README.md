# Uptime Kuma

Uptime Kuma is a self-hosted monitoring tool similar to "Uptime Robot".

Features include:
- Monitoring uptime for HTTP(s), TCP, HTTP(s) keyword, HTTP(s) JSON
  query, ping, DNS record, push, Steam game server, Docker containers
- Fancy, reactive, fast UI/UX
- Notifications via Telegram, Discord, Gotify, Slack, Pushover, email
  (SMTP), and 90+ notification services
- 20-second intervals
- Multi-language support
- Multiple status pages
- Map status pages to specific domains
- Ping chart
- Certificate info
- Proxy support
- 2FA support

<img src="https://camo.githubusercontent.com/de2d88ef868da1a51d23cf7c6479b6a6a0482f7617bc9f1669be61d16db0b374/68747470733a2f2f757074696d652e6b756d612e7065742f696d672f69636f6e2e737667" width="30%" height="auto" alt="Uptime Kuma logo">

## How to use this Makejail

```console
$ mkdir -p /var/appjail-volumes/uptime-kuma/data
$ appjail oci run -Pd \
    -o overwrite=force \
    -o virtualnet=":<random> default" \
    -o nat \
    -o expose=3001 \
    -o fstab="/var/appjail-volumes/uptime-kuma/data /var/db/uptime-kuma" \
    ghcr.io/appjail-makejails/uptime_kuma uptime-kuma
```

### Arguments (stage: build)

* `uptime_kuma_from` (default: `ghcr.io/appjail-makejails/uptime_kuma`): Location of OCI image. See also [OCI Configuration](#oci-configuration).
* `uptime_kuma_tag` (default: `latest`): OCI image tag. See also [OCI Configuration](#oci-configuration).

### Environment (OCI image)

* `PGID` (default: `1000`): Equivalent to `PUID` but for the Process Group ID.
* `PUID` (default: `1000`): Process User ID for the container's main process, allowing you to match the owner of files written to mounted host volumes to your host system's user. Writable volumes are changed based on this environment variable.
* `UMASK` (default: `0022`): Override default umask setting.

### Volumes

| Name | Owner | Group | Perm | Type | Mountpoint |
| --- | --- | --- | --- | --- | --- |
| appjail-8edbb97c66-var_db_uptime-kuma | `${PUID}` | `${PGID}` | - | - | /var/db/uptime-kuma |

## OCI Configuration

```yaml
build:
  variants:
    - tag: 15.1
      containerfile: Containerfile
      aliases: ["latest"]
      default: true
      args:
        FREEBSD_RELEASE: "15.1"
        NO_PKGCLEAN: "1"
      cache_dirs: ["pkgcache0:/var/cache/pkg"]
```
