## B2 Packet Tracer simulation

<img
src="e70dc4c3b0131a6ca9d260dde069b707ec226e52.png"
style="width:5.625in;height:3.16667in" />

Figure 2: Model to build (design diagram, not a simulator screenshot).

| **Segment (VLAN)** | **Network**     | **Gateway**  | **Hosts**                 |
|--------------------|-----------------|--------------|---------------------------|
| Lab (10)           | 192.168.10.0/24 | 192.168.10.1 | PC1 .25, PC2 .26, PC3 .27 |
| Admin (20)         | 192.168.20.0/24 | 192.168.20.1 | PC4 .25, Printer .50      |
| Library (30)       | 192.168.30.0/24 | 192.168.30.1 | Laptop .25, AP            |
| Servers (40)       | 192.168.40.0/24 | 192.168.40.1 | DNS/File .10              |

The assignment’s A4.2 example places DNS at 192.168.10.10; this model
puts servers in their own VLAN at 192.168.40.10, so set DNS to that
address here. On the 3560, create VLANs 10–40, give each access switch’s
access ports its VLAN, and configure:

ip routing

vlan 10,20,30,40

interface vlan 10

ip address 192.168.10.1 255.255.255.0

no shutdown

! repeat for vlan 20, 30, 40

! uplink to each access switch (example, lab):

interface g0/1

switchport mode access

switchport access vlan 10

The router 2911 is the campus edge: give the link to the 3560 a routed
/30 (10.0.0.1 and 10.0.0.2, using “no switchport” on the 3560) and add a
default route. Fibre links need the fibre port modules in each switch;
if unavailable, use copper and state that. For the comparison, build a
second model with 4 PCs on one hub to represent the shared bus.

| **Test**                             | **Expected**                                                  | **Observed** |
|--------------------------------------|---------------------------------------------------------------|--------------|
| PC1 → gateway                        | Success                                                       | Not tested   |
| PC1 → Printer (inter-VLAN)           | Success (first ping may time out for ARP)                     | Not tested   |
| PC1 → server                         | Success                                                       | Not tested   |
| Disconnect PC1 cable                 | Only PC1 fails                                                | Not tested   |
| Power off lab switch                 | All lab PCs fail; others work                                 | Not tested   |
| Disconnect lab uplink                | Lab reaches itself only                                       | Not tested   |
| Power off hub (shared model)         | All PCs fail                                                  | Not tested   |
| Simulation-mode PDU on hub vs switch | Hub repeats to all; switch sends to target after learning MAC | Not tested   |

Star versus shared segment: the switch isolates host-link faults, shows
fault location through port status and avoids collisions. The hub floods
every frame and shares bandwidth, so it scales poorly. Limitations:
Packet Tracer does not reproduce real optical power budget, EMI, cable
certification, radio propagation or true throughput, so results are not
field measurements.
