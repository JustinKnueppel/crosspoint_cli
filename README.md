# Crosspoint CLI

This tool is intended to be used to work with files on an [Xteink](https://www.xteink.com/) e-reader using the [Crosspoint](https://github.com/crosspoint-reader/crosspoint-reader) firmware. This firmware exposes a webserver when either connecting to a wifi network or hosting its own access point. The webserver spec is described [here](https://github.com/crosspoint-reader/crosspoint-reader/blob/master/docs/webserver-endpoints.md). This CLI uses that webserver to manage files on the device.

## Dependencies

`Piaf` requires the following dependencies

`sudo apt-get install libssl-dev pkg-config`
