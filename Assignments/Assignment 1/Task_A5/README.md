## A5.1 Copper 1 Gbps (X) versus fibre 10 Gbps (Y), 500 m

| **Criterion**              | **X: copper**                                           | **Y: fibre**                                   |
|----------------------------|---------------------------------------------------------|------------------------------------------------|
| Supported distance         | 1000BASE-T is limited to 100 m: not valid at 500 m      | 10GBASE-LR on single-mode supports up to 10 km |
| Bandwidth / upgrade        | 1 Gbps, little headroom                                 | 10 Gbps, upgradeable by changing optics        |
| EMI / electrical isolation | Susceptible; conductive, surge risk between buildings   | Immune; fully isolating                        |
| Installation cost          | Lower cable cost but needs powered repeaters / switches | Higher optics and splicing cost                |
| Maintenance                | Extra active points to power and repair                 | Low; specialist splicing                       |

Checks before buying: IEEE 802.3 PHY type, single-mode fibre grade,
wavelength, SFP+ compatibility with the switch vendor, connector type
(LC/SC), optical loss budget and post-installation certification. Note
that 10GBASE-SR on multimode fibre reaches only about 300 m (OM3) or 400
m (OM4), so it does not fit this run. Choose Y.

## A5.2 Final recommendation

Hierarchical tree with star access; single-mode fibre backbone; Cat 6
access; managed full-duplex switching with VLANs; controller-based Wi-Fi
6; 5G for mobility, IoT and backup only.

| **Rank** | **Improvement**                                                                     | **Problem addressed** | **Confirm by measuring**                |
|----------|-------------------------------------------------------------------------------------|-----------------------|-----------------------------------------|
| 1        | Repair or replace faulty / over-length building links with fibre and add redundancy | Loss of communication | Interface errors, link flaps, ping loss |
| 2        | Upgrade oversubscribed uplinks to 10 Gbps                                           | Evening slowdown      | Uplink utilisation above 70% at peak    |
| 3        | Wi-Fi site survey, more 5 GHz APs, channel plan                                     | Unstable Wi-Fi        | Signal, channel utilisation, retries    |

Alternative (wireless bridge instead of fibre): before approval measure
line of sight and Fresnel clearance, signal-to-noise ratio, channel
utilisation and interference, TCP/UDP throughput at peak, latency,
jitter, loss, and behaviour in monsoon rain. Accept it as backup if it
carries essential traffic within limits. Do not accept it as primary
because capacity is shared and depends on weather and interference.
