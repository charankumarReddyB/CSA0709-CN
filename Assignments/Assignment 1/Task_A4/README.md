## A4.1 Campus design

<img
src="bed28e0f29ce31fa02544130dfe609b3aea4c41b.png"
style="width:6.45833in;height:3.52083in" />

Figure 1: Proposed logical and physical design. Orange = single-mode
fibre; grey = copper; Wi-Fi from the access points.

- Fibre: core to every building distribution switch, and to the server
  farm.

- Cat 6 copper: access switches to PCs, printers and PoE access points
  (under 100 m).

- Wi-Fi 6: library, hostels, digital-learning centre and common areas.

- Fault isolation: one VLAN and subnet per building and function;
  redundant core; second fibre path to critical blocks.

- Expansion and management: at least 25% spare ports and fibre cores;
  central SNMP monitoring and a Wi-Fi controller.

## A4.2 Addressing

PC 192.168.10.25/24 is in network 192.168.10.0; printer 192.168.20.50/24
is in 192.168.20.0. They are in different subnets and need a router or
L3 switch. The mask 255.255.255.0 marks the network portion; the default
gateway carries traffic to other subnets; DNS translates names to IP
addresses. A gateway of 192.168.20.1 is outside the PC’s subnet, so it
is unreachable: local traffic works but printing to the other subnet and
internet access fail. The correct gateway is 192.168.10.1.

Completed code (Task_A4/subnet_check.py):

"""Basic IPv4 subnet membership check."""

import ipaddress

def same_subnet(ip1, prefix1, ip2, prefix2):

\# TODO 1: Create IPv4 network objects for both addresses using

\# strict=False, then return True only when both addresses belong

\# to the same network. Do not compare only the first three octets.

n1 = ipaddress.ip_network(f"{ip1}/{prefix1}", strict=False)

n2 = ipaddress.ip_network(f"{ip2}/{prefix2}", strict=False)

return n1 == n2

tests = \[("192.168.10.25", 24, "192.168.10.50", 24),

("192.168.10.25", 24, "192.168.20.50", 24),

("10.1.4.8", 16, "10.1.9.2", 16)\]

for a, p, b, q in tests:

print(f"{a}/{p} and {b}/{q} -\> {same_subnet(a,p,b,q)}")

Output on my Windows laptop:

<img
src="7e588ce516b1019225b2efa43d62a7301179df4a.png"
style="width:6.25in;height:1.92708in" />

With the second address of test 1 changed to 192.168.11.50:

<img
src="2d053104c312a2a4c16981fdebf712d493e69fc3.png"
style="width:6.25in;height:1.23958in" />

Prefix-based comparison is reliable because the network boundary depends
on the prefix, not on the dots. In a /23, 192.168.10.25 and
192.168.11.50 are the same network although their third octets differ.

Static versus DHCP for 600 PCs: static needs 600 manual entries, risks
duplicates and is hard to change. DHCP is central and fast and avoids
conflicts, but depends on the server, so run two servers or failover and
DHCP relay on each VLAN. Use DHCP for PCs, laptops and phones;
reservations for printers and lab equipment; static addresses for
routers, switches, APs’ management where preferred, and servers.
