# MQTT Server

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)  
![Mosquitto](https://img.shields.io/badge/mosquitto-2.1.4-orange?logo=eclipsemosquitto)

- [MQTT Server](#mqtt-server)
  - [General](#general)
  - [Setup](#setup)
    - [Environment](#environment)
  - [Docker Start](#docker-start)
    - [1. Set user and password](#1-set-user-and-password)
    - [2. Config File](#2-config-file)
      - [Listeners](#listeners)
      - [Logging](#logging)
  - [Clients](#clients)

## General

[MQTT Server](#mqtt-server) > [This section](#general)

Running [eclipse mosquitto](https://hub.docker.com/_/eclipse-mosquitto) in docker container.

The image version is pinned in `docker-compose.yml` (`eclipse-mosquitto:2.1.4-alpine`). To update, change the tag on purpose and run `docker compose pull && docker compose up -d`.

## Setup

[MQTT Server](#mqtt-server) > [This section](#setup)

### Environment

[MQTT Server](#mqtt-server) > [Setup](#setup) > [This section](#environment)

Copy the example `.env-example` file and rename to `.env`. Adjust the File Content to your environment.
The paths are only used by Docker Compose for the volume mounts, they are not passed into the container.

## Docker Start

[MQTT Server](#mqtt-server) > [This section](#docker-start)

First run `docker compose up -d` to start MQTT Server.

### 1. Set user and password

[MQTT Server](#mqtt-server) > [Docker Start](#docker-start) > [This section](#1-set-user-and-password)

Set Username & Password for secure Connections to MQTT-Server. Anonymous Connections were disabled.

Create empty file _mosquitto.passwd_ in mqtt/config/

```bash
docker compose exec mosquitto sh -c "mosquitto_passwd /mosquitto/config/mosquitto.passwd [YOUR_USER]"
```

Restart docker Container:

```sh
docker compose restart
```

### 2. Config File

[MQTT Server](#mqtt-server) > [Docker Start](#docker-start) > [This section](#2-config-file)

Set the configuration in the mosquitto.conf file.

#### Listeners

[MQTT Server](#mqtt-server) > [Docker Start](#docker-start) > [Config File](#2-config-file) > [This section](#listeners)

Since version ^2 you have to define listener in the mosquitto.conf.

```sh
listener 1883 # all
listener 1883 127.0.0.1 # explicit ip address
```

#### Logging

[MQTT Server](#mqtt-server) > [Docker Start](#docker-start) > [Config File](#2-config-file) > [This section](#logging)

Logs go to stdout and are rotated by Docker (max. 3 × 10 MB, see `logging` in `docker-compose.yml`):

```sh
docker compose logs -f mosquitto
```

``` sh
log_dest stdout
log_type error
log_type warning
# log_type notice  # --> no logging
# log_type information # --> no logging
log_type subscribe
log_type unsubscribe
```

> [!NOTE]
> In case of troubleshooting look at the logs. See [Troubleshooting](doc/Troubleshooting.md).

## Clients

[MQTT Server](#mqtt-server) > [This section](#clients)

You can use a client like [MQTT Explorer](http://mqtt-explorer.com) for test.

Use protocol and IP: _mqtt://0.0.0.0:1883_

or if configured:
Use protocol and IP: _mqtt://127.0.0.1:1883_
