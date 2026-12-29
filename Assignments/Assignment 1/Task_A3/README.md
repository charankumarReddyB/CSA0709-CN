## A3.1 Transmission media

| **Criterion**              | **UTP (Cat 6)**                              | **Coaxial**                      | **Optical fibre**            | **Wireless**                                |
|----------------------------|----------------------------------------------|----------------------------------|------------------------------|---------------------------------------------|
| Distance                   | 100 m channel                                | Hundreds of m (system dependent) | Hundreds of m to many km     | Depends on radio and line of sight          |
| Bandwidth                  | 1 Gbps; 10 Gbps up to about 55 m (6A: 100 m) | Moderate to high                 | Very high                    | Shared, variable                            |
| EMI / attenuation          | Susceptible; higher loss                     | Shielded                         | Immune; very low loss        | Interference, obstacles, rain at high bands |
| Security                   | Moderate                                     | Moderate                         | Hard to tap                  | Needs WPA3                                  |
| Install / maintenance cost | Low / low                                    | Medium / medium                  | Higher / low, skilled repair | Low cabling / needs tuning                  |

| **Connection**                 | **Choice**                                      | **Reason**                                                     |
|--------------------------------|-------------------------------------------------|----------------------------------------------------------------|
| Lab, 70 m                      | Cat 6 UTP                                       | Within 100 m, cheap, supports 1 Gbps                           |
| Data centre to building, 500 m | Single-mode fibre                               | Beyond copper reach; EMI and electrical isolation; upgradeable |
| Temporary outdoor event        | Wireless (outdoor APs or point-to-point bridge) | Cabling impractical; quick to remove                           |

## A3.2 Ethernet frame and 1 Gbps link

| **Field**                  | **Bytes** | **Purpose**                                |
|----------------------------|-----------|--------------------------------------------|
| Preamble + start delimiter | 7 + 1     | Clock synchronisation and frame start      |
| Destination MAC            | 6         | Receiving interface on this link           |
| Source MAC                 | 6         | Sending interface                          |
| EtherType / length         | 2         | Payload protocol (0x0800 = IPv4) or length |
| Payload                    | 46–1500   | Upper-layer data                           |
| Frame check sequence       | 4         | CRC-32 to detect errors                    |

A MAC address is a 48-bit layer-2 address identifying an interface on
the local link. Full duplex allows sending and receiving at once.

Payload time = (1500 × 8) / 10^9 = 12 × 10^-6 s = 12 µs.

On the wire a full frame uses 8 + 14 + 1500 + 4 + 12 (inter-frame gap) =
1538 byte times = 12.304 µs. With 20-byte IP and 20-byte TCP headers, at
most 1460/1538 × 1000 ≈ 949 Mbps is application data. Disk and CPU
speed, TCP windowing and congestion control, retransmissions, other
users, and a link negotiated at 100 Mbps reduce it further.

## A3.3 5G

eMBB gives high data rates; URLLC gives very low latency with high
reliability; mMTC connects very large numbers of low-power devices.
Campus uses: (1) AR/VR digital-learning classes (eMBB, low latency); (2)
energy, water and safety sensors (mMTC). 5G uses cellular spectrum, a
SIM/eSIM identity and a 5G core with managed handover; campus Wi-Fi uses
unlicensed spectrum and local APs. 5G is only the access network: base
stations are still fed by fibre or Ethernet, and data still uses IP,
TCP/UDP and application protocols.

## Alternative: fibre versus 5G link for 500 m

| **Measure**                 | **Optical fibre**             | **5G wireless**                                     |
|-----------------------------|-------------------------------|-----------------------------------------------------|
| Capacity                    | 10 Gbps and upward, dedicated | Variable, shared                                    |
| Latency                     | About 2.5 µs propagation      | Typically milliseconds                              |
| Interference / mobility     | None / none                   | Possible / supports mobility                        |
| Deployment / recurring cost | Slower, trenching / low       | Fast / subscription or spectrum cost                |
| Resilience                  | Risk of cable cut             | Independent of the duct; weather and load affect it |

Recommendation: fibre as primary; 5G as a backup path for essential
traffic.
