# Healthcheck

The broker does not allow anonymous connections (`allow_anonymous false`).
A probe like `mosquitto_sub -t '$SYS/#' ...` without username and password is refused,
so the container would always be `unhealthy`.

## Current solution

`docker-compose.yml` checks only whether the broker accepts TCP connections on port 1883.
`nc` (BusyBox) is part of the Alpine image:

```yml
healthcheck:
  test: ["CMD-SHELL", "nc -z localhost 1883 || exit 1"]
  interval: 30s
  timeout: 10s
  retries: 5
  start_period: 20s
```

Check the result:

```sh
docker inspect mqtt-server --format '{{.State.Health.Status}}'
```

## Alternative: MQTT probe on a local listener

A real MQTT probe needs a second listener that only listens on localhost and allows anonymous
access, while port 1883 still requires authentication (untested):

```conf
per_listener_settings true

listener 1883 0.0.0.0
allow_anonymous false
password_file /mosquitto/config/mosquitto.passwd

listener 1880 127.0.0.1
allow_anonymous true
```

Probe: `mosquitto_sub -p 1880 -t '$SYS/#' -C 1 -i healthcheck -W 3`

<https://github.com/eclipse/mosquitto/issues/1270>
