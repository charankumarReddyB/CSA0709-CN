## A2.1 Topologies

| **Topology** | **Single failure effect**                             | **Fault isolation / scaling** | **Cabling and cost** | **Performance**           |
|--------------|-------------------------------------------------------|-------------------------------|----------------------|---------------------------|
| Bus          | Backbone break stops the segment                      | Poor / poor                   | Least                | Falls with load           |
| Star         | One cable: one node. Central switch: all              | Good / good to port limit     | Moderate             | High when switched        |
| Ring         | One break stops a basic ring; protected rings recover | Moderate / moderate           | Moderate             | Predictable               |
| Mesh         | Traffic takes another path                            | Very good / costly to scale   | Highest              | High                      |
| Tree         | Branch or parent link failure isolates that branch    | Good / very good              | Moderate             | Good if uplinks are sized |

Decision: star for each laboratory floor; hierarchical tree (core,
distribution, access) between buildings, with two core switches and two
fibre paths in separate ducts for critical buildings. A full mesh is not
justified on cost.

## A2.2 Laptop to network printer through the OSI layers

| **Layer**      | **Function**                             | **Example**                   | **Data unit** |
|----------------|------------------------------------------|-------------------------------|---------------|
| 7 Application  | Service to the user application          | IPP printing                  | Data          |
| 6 Presentation | Format, compression, encryption          | PDF / PCL, TLS                | Data          |
| 5 Session      | Manages the dialogue                     | Print job session             | Data          |
| 4 Transport    | Reliable end-to-end delivery, ports      | TCP (port 631)                | Segment       |
| 3 Network      | Logical addressing and routing           | IPv4                          | Packet        |
| 2 Data link    | Framing, MAC addressing, error detection | Ethernet 802.3 / Wi-Fi 802.11 | Frame         |
| 1 Physical     | Sends signals on the medium              | Copper voltages, light, radio | Bits          |

Encapsulation: each layer adds its header (the data link layer also adds
a trailer) on the way down. Decapsulation removes them in reverse at the
printer. Routers on the path open the frame up to layer 3 and build a
new frame for the next link. Ethernet framing is at layer 2; physical
signalling is at layer 1.

## A2.3 Protocols, standards and models

A protocol is a set of rules and message formats for communication (TCP,
IP). A standard is an agreed, published specification that products
follow; it may define a protocol, cable or interface. ISO publishes
international standards including the OSI model; IEEE defines 802.3
Ethernet and 802.11 Wi-Fi; the IETF publishes internet RFCs such as IP
and TCP. Interoperability standards let switches, routers, PCs and APs
from different vendors work together and avoid vendor lock-in.

| **TCP/IP layer**      | **OSI layers** |
|-----------------------|----------------|
| Application           | 7, 6, 5        |
| Transport             | 4              |
| Internet              | 3              |
| Link (network access) | 2, 1           |

Alternative (TCP/IP only): troubleshooting uses four layers, so cable
and framing faults are both treated as “link” faults and application,
presentation and session faults are grouped. It is quicker but less
precise. Examples: physical fault – unplugged cable, seen by a dark port
light; network fault – wrong gateway, local ping works but remote ping
fails; application fault – print service stopped, ping works but port
631 refuses. Testing from the lowest layer upward narrows the location.
