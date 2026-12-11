# Changelog

## 0.2.0
- Install bashio 0.20.0 over the base image's older copy so the app calls the
  Supervisor over its Unix socket, and set `supervisor_api_tcp: false`. Fixes the
  Supervisor's "deprecated_tcp_api_request" repair.

## 0.1.0
- First version: SBFspot over Bluetooth every minute, MQTT only, no database.
