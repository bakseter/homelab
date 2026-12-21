# Networking

```
[Telia C1 Smart Router]
  Modem only; bridge mode
    |
    v
[Mikrotik RB5009UPr+S+IN]
  Main router; VLAN 10 management
    |
    +-- Ethernet (PoE) --> [Mikrotik hAP ax3]
    |                        Main WiFi AP; wireless clients use VLAN 50
    |
    +-- PoE --> [Media converter] -- fiber --> [Mikrotik hAP ax S]
    |                                         Extra WiFi AP; clients use VLAN 50
    |
    +--------> [Media devices / players]
    |            VLAN 80; DHCP; no VPN
    |
    +-- fiber --> [CRS310-8G+2S+IN]
                  Managed 2.5GbE switch; VLAN 10 management
                     |
                     +-- [m715q]    Proxmox host
                     +-- [m715q2]   Proxmox host
                     +-- [m720q]    Proxmox host
                     +-- [m920q]    Proxmox host
                     +-- [m70qg3]   Proxmox host
                     +-- [infra]    VLAN 60 management machine
                     +-- [NAS]      VLAN 70 storage
                     +-- [Netgear switch]
                                |
                                +-- [Desktop]
                                    VLAN 40 gaming; DHCP; no VPN

VLANs
  10  management  Router, Proxmox hosts, and CRS310 management
  20  cluster     Proxmox cluster (corosync)
  30  talos       Talos VMs
  40  gaming      DHCP; reserved for gaming desktop; no VPN
  50  wifi        DHCP; WiFi clients: laptops, phones, etc.
  60  infra       DHCP; single management machine; access to all VLANs
  70  storage     DHCP; NAS
  80  media       DHCP; media players; no VPN

Router or switch access:
  SSH to the VLAN 60 infra node first, then access the router from there.
```
