#!/bin/bash

sudo dnf -y update
sudo dnf -y install net-snmp-utils

sudo snmpget -V

