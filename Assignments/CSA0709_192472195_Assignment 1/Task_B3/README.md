## B3.1 Wired versus Wi-Fi

| **Link / position**  | **Band**   | **Signal** | **Distance** | **Avg RTT**    | **Throughput** | **Loss**   |
|----------------------|------------|------------|--------------|----------------|----------------|------------|
| Wired                | –          | –          | –            | Not tested     | Not tested     | Not tested |
| Wi-Fi (one position) | 5 GHz      | -55 dBm    | Not recorded | 5 ms (gateway) | Not tested     | 0%         |
| Wi-Fi far            | Not tested | Not tested | Not tested   | Not tested     | Not tested     | Not tested |

What to look for: moving away raises attenuation, so the adapter picks a
lower data rate; interference and contention add retransmissions, which
raise RTT and jitter and lower throughput.

## B3.2 Link negotiation

Record LinkSpeed and duplex from Get-NetAdapter (or ethtool
\<interface\>). Auto-negotiation picks the best mode both ends support:
a 100 Mbps link caps near 95 Mbps of data, 1 Gbps near 949 Mbps. A
forced speed mismatch usually leaves the link down. A duplex mismatch
keeps it up but causes late collisions, CRC errors and very low
throughput under load. A damaged pair or bad connector can drop a
gigabit link to 100 Mbps or cause errors. In Packet Tracer, set “speed
100” and “duplex full/half” on lab switch ports only and record the
result.

| **Case**             | **Speed**   | **Duplex**          | **Link state** | **Effect observed** |
|----------------------|-------------|---------------------|----------------|---------------------|
| Auto (Wi-Fi adapter) | 390 Mbps Tx | Half (shared radio) | Up             | 0% loss to gateway  |
| 100 Mbps both ends   | Not tested  | Not tested          | Not tested     | Not tested          |
| Duplex mismatch      | Not tested  | Not tested          | Not tested     | Not tested          |

## B3.3 Delay and loss

Use two machines in an isolated setup. On Windows, the free tool Clumsy
can add lag and drop; on Linux use: sudo tc qdisc replace dev \<if\>
root netem delay 80ms loss 1% (remove with sudo tc qdisc del dev \<if\>
root). Impairment is applied on one end, so RTT rises by about the set
delay.

| **Delay** | **Loss** | **Model TCP ceiling (Mbps)** | **Measured RTT** | **Measured loss** | **Measured TCP** |
|-----------|----------|------------------------------|------------------|-------------------|------------------|
| 20 ms     | 0%       | Set by window / link         | Not tested       | Not tested        | Not tested       |
| 20 ms     | 1%       | 7.12                         | Not tested       | Not tested        | Not tested       |
| 20 ms     | 3%       | 4.11                         | Not tested       | Not tested        | Not tested       |
| 80 ms     | 0%       | Set by window / link         | Not tested       | Not tested        | Not tested       |
| 80 ms     | 1%       | 1.78                         | Not tested       | Not tested        | Not tested       |
| 80 ms     | 3%       | 1.03                         | Not tested       | Not tested        | Not tested       |
| 150 ms    | 0%       | Set by window / link         | Not tested       | Not tested        | Not tested       |
| 150 ms    | 1%       | 0.95                         | Not tested       | Not tested        | Not tested       |
| 150 ms    | 3%       | 0.55                         | Not tested       | Not tested        | Not tested       |

The model column is calculated, not measured: Mathis approximation, rate
≈ 1.22 × MSS / (RTT × √p), with MSS 1460 bytes, one Reno-style flow and
RTT taken as the set delay. Modern congestion control can do better.
Higher delay mainly hurts interactive voice, video and remote control;
loss with long delay sharply slows bulk TCP, which still completes.

## B3.4 Media trade-off and Wi-Fi versus private 5G

Values here are researched characteristics, not measurements (sources:
IEEE 802.3 and 802.11 standards; 3GPP 5G service categories).

| **Use**           | **Recommend**     | **Bandwidth**   | **Reliability** | **Mobility** | **Cost**    |
|-------------------|-------------------|-----------------|-----------------|--------------|-------------|
| Dense laboratory  | UTP Cat 6         | 1 Gbps per port | High            | None         | Low         |
| Building backbone | Single-mode fibre | 10 Gbps+        | Very high       | None         | Medium–high |
| Temporary event   | Wi-Fi 6           | Shared          | Moderate        | High         | Low         |

| **Criterion**        | **Wi-Fi**                     | **Private 5G**                                             |
|----------------------|-------------------------------|------------------------------------------------------------|
| Spectrum             | Unlicensed                    | Licensed or specially allotted; check current Indian rules |
| Coverage / mobility  | Small cells, basic roaming    | Wider cells, managed handover                              |
| Device compatibility | Nearly all laptops and phones | Needs 5G devices, SIM and supported band                   |
| Latency / capacity   | Varies with contention        | Scheduled, more predictable                                |
| Cost / management    | Lower, familiar               | Higher, needs core network skills                          |

Keep Wi-Fi for the crowded area; consider private 5G for mobile or
critical applications. Actual performance depends on spectrum, radio
conditions, architecture and configuration.
