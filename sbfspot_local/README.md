# SBFspot (local)

A small Home Assistant app (add-on) that reads an SMA inverter over Bluetooth
with [SBFspot](https://github.com/SBFspot/SBFspot) and publishes the readings
to MQTT with Home Assistant discovery. No database, no CSV.

It reuses the SBFspot binary from habuild's published `haos-sbfspot` image
(https://github.com/habuild/hassio-addons) and replaces its service and schedule:

- polls every minute by default (`PollCron`, standard cron syntax), not every 5 minutes
- runs SBFspot with `-nosql -nocsv`, so no MariaDB is needed
- takes MQTT credentials from the Mosquitto service automatically
- publishes discovery for `sensor.sbfspot_<plant>_*` (AC/DC power, energy today/total,
  grid frequency, voltages, currents, temperature, status, BT signal) plus
  diagnostic sensors for the last poll result, duration and last successful poll
- talks to the Supervisor only over its per-app Unix socket (`supervisor_api_tcp: false`)

## Options

| Option | Meaning |
| --- | --- |
| `BTAddress` | Inverter Bluetooth MAC address |
| `Password` | Inverter user password (default `0000`) |
| `Plantname` | Used in entity ids and MQTT topics (`sbfspot/<plant>/...`) |
| `Latitude` / `Longitude` | Used by SBFspot to skip polls at night |
| `Timezone` | e.g. `Australia/Melbourne` |
| `PollCron` | Cron schedule for polls, default `* 5-21 * * *` |
| `LogLevel` | `info` or `debug` |

The host needs a Bluetooth adapter that HA's own Bluetooth integration is
not using, since the inverter accepts only one Bluetooth connection.
amd64 only, because the base image is amd64.
