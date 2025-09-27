# OSINT Workspace

This directory contains your OSINT investigation workspace.

## Directory Structure
- `investigations/` - Active and completed investigations
- `tools/` - Custom scripts and tools
- `resources/` - Reference materials and datasets
- `reports/` - Investigation reports and findings
- `vms/` - Virtual machine images and configs

## Useful Commands
- `exiftool image.jpg` - Extract metadata from images
- `nmap -sn 192.168.1.0/24` - Network discovery
- `whois domain.com` - Domain information
- `dig domain.com` - DNS lookup

## Python OSINT Libraries
Run `python3 -c "import requests, bs4, pandas; print('OSINT Python environment ready!')"` to test your setup.

## Virtual Machines
- Store Kali Linux and other VM images in the `vms/` directory
- UTM configuration files are typically stored in ~/Library/Containers/com.utmapp.UTM/
