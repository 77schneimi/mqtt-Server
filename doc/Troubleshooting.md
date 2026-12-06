# Troubleshooting

- [Troubleshooting](#troubleshooting)
  - [Permission](#permission)
    - [Password File](#password-file)
  - [Health Check](#health-check)
  - [Address](#address)
  - [Docker Shutdown](#docker-shutdown)

## Permission

[Troubleshooting](#troubleshooting) > [This section](#permission)

To fix these errors you can use the script `fix_permissions.sh` in the scripts directory.

### Password File

[Troubleshooting](#troubleshooting) > [Permission](#permission) > [This section](#password-file)

> [!WARNING]
> File /mosquitto/config/mosquitto.passwd has world readable permissions. Future versions
> will refuse to load this file.
> To fix this, use `chmod 0700 /mosquitto/config/mosquitto.passwd`.

Solution: run `scripts/fix_permissions.sh` (sets `0600`).

> [!WARNING]
> File /mosquitto/config/mosquitto.passwd owner is not root. Future versions will refuse to
> load this file. To fix this, use `chown root /mosquitto/config/mosquitto.passwd`.

Solution: Go to the File Directory where the mosquitto.passwd File is located. And run CMD

```sh
sudo chown root mosquitto.passwd
```

## Health Check

[Troubleshooting](#troubleshooting) > [This section](#health-check)

Check the status with `docker ps` or `docker inspect mqtt-server --format '{{.State.Health.Status}}'`.
The health check only tests whether port 1883 accepts connections, see [HealthCheck](HealthCheck.md).

## Address

[Troubleshooting](#troubleshooting) > [This section](#address)

```sh
1732031628: Error: Address in use
```

## Docker Shutdown

[Troubleshooting](#troubleshooting) > [This section](#docker-shutdown)

If you try to shutdown the docker the error occurs:

```sh
piUser@raspberrypi:~/develop/Blessed-Repository/projects/mqtt-Server $ docker compose down
[+] Running 1/0
 ! Network mosquitto-gateway  Resource is still in use  
```

All CMD like docker prune or network rm won't work. This is why the Compose File was changed. To solve this Issue execute CMD:

```sh
docker compose down --remove-orphans
```
