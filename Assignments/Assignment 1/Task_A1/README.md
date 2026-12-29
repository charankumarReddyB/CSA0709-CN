## A1.1 Network components

| **Component**                                                               | **Class**         | **Role**                                                                        |
|-----------------------------------------------------------------------------|-------------------|---------------------------------------------------------------------------------|
| Desktops, laptops, printers, servers, monitoring sensors                    | End device        | Create or consume data                                                          |
| Network interface card (NIC)                                                | Host interface    | Connects a device to the medium; holds the MAC address; frames and signals data |
| Access / distribution switch                                                | Intermediary      | Forwards frames by MAC address within a LAN or VLAN                             |
| Router / L3 switch                                                          | Intermediary      | Forwards packets between subnets by IP address                                  |
| Wireless access point                                                       | Intermediary      | Bridges Wi-Fi clients to the wired LAN                                          |
| UTP, optical fibre, radio                                                   | Transmission link | Carries electrical, optical or radio signals                                    |
| OS network stack, drivers, DNS/DHCP, file server software, monitoring tools | Network software  | Implements protocols and services                                               |

File access: the student opens a file; the client application sends a
request (for example SMB or HTTPS). DNS resolves the server name. TCP
splits the data into segments, IP adds source and destination addresses,
and Ethernet or Wi-Fi adds a frame. The NIC and driver transmit the
bits. Switches forward by MAC address and the L3 switch routes between
subnets. The server removes each header in reverse order, reads the file
and replies the same way.

Laboratory LAN to backbone: 40 PCs on two 24-port Gigabit managed
switches (or one 48-port) using Cat 6, with a 10 Gbps fibre uplink to
the building distribution switch, a separate lab VLAN, and a second
uplink aggregated with LACP for resilience.

## A1.2 Networks and connections

By coverage: PAN is a few metres around a person (phone to earbuds); LAN
covers a room, building or campus; MAN covers a city; WAN covers
countries. The campus network is a campus LAN owned by the university.
Its internet service reaches it over the provider’s MAN/WAN, which the
provider owns. A point-to-point link joins exactly two devices (building
fibre, PC to switch port). A multipoint link is shared by several (a
Wi-Fi cell, a bus).

| **Location** | **Recommendation**                       | **Mobility** | **Bandwidth and reliability**     | **Cost and density**                              |
|--------------|------------------------------------------|--------------|-----------------------------------|---------------------------------------------------|
| Laboratories | Wired, switched Ethernet                 | Not needed   | Dedicated 1 Gbps, stable          | Higher cabling cost justified by fixed, dense PCs |
| Library      | Wi-Fi 6, plus wired catalogue PCs        | High         | Shared, adequate with planned APs | Less cabling; many users at peak                  |
| Hostels      | Wi-Fi 6 per floor, wired backhaul to APs | High         | Shared, varies with interference  | Cheaper than cabling every bed; dense in evenings |

## A1.3 Link capacity

- Active systems = 40 × 0.70 = 28

- Offered traffic = 28 × 3 Mbps = 84 Mbps

- Usable capacity of 100 Mbps at 70% = 70 Mbps. 84 \> 70, so it is
  inadequate (utilisation would be 84%).

- Minimum capacity = 84 / 0.70 = 120 Mbps. Recommend 1 Gbps (utilisation
  8.4%), which leaves room for growth.

Alternative (100 Mbps hub): all 40 ports form one collision domain and
work in half duplex using CSMA/CD. Only one device can send at a time;
simultaneous sends collide and are retransmitted after back-off. The
ideal share is 100 / 28 = 3.57 Mbps per active system, and real
throughput is lower because of collisions and overhead. A switch gives
each port its own collision domain and full-duplex 100 Mbps or 1 Gbps,
so there are no collisions; the shared limit becomes the uplink.
