## B4.1 Expansion to 60 PCs

- Active = 60 × 0.70 = 42

- Offered traffic = 42 × 3 = 126 Mbps (A1.3: 84 Mbps, +50%)

- Minimum capacity = 126 / 0.70 = 180 Mbps (A1.3: 120 Mbps)

- Recommend 1 Gbps (12.6% used); 10 Gbps fibre on the building uplink
  that aggregates several labs.

## B4.2 Validation

| **Requirement**              | **Method**                                             | **Expected**                  | **Observed** |
|------------------------------|--------------------------------------------------------|-------------------------------|--------------|
| End-to-end connectivity      | Ping PC1 to server                                     | 0% loss after ARP             | Not tested   |
| Correct gateway              | Set PC1 gateway to 192.168.20.1, then restore          | Remote ping fails, then works | Not tested   |
| Resilience to a link failure | Add a second lab uplink as an EtherChannel; unplug one | Traffic continues             | Not tested   |

Limitations: the simulator does not prove real capacity or radio
behaviour, and measurements from one PC at a few times do not represent
the whole campus.

## B4.3 Final architecture and priorities

Core: two L3 switches in the data centre. Distribution: one switch per
building on 10 Gbps single-mode fibre. Access: managed PoE Gigabit
switches, Cat 6, auto-negotiated full duplex. Wi-Fi 6 APs placed by site
survey, using 5 GHz first. 5G for backup, mobile and sensor use.

| **Urgency** | **Action**                                  | **Evidence**                           | **Rough cost (assumed, get quotes)** |
|-------------|---------------------------------------------|----------------------------------------|--------------------------------------|
| 1           | Fix inter-building links and add redundancy | Copper limited to 100 m; failure tests | ₹5–10 lakh                           |
| 2           | Upgrade uplinks                             | 126 Mbps lab load exceeds 100 Mbps     | ₹4–8 lakh                            |
| 3           | Wi-Fi redesign                              | Site survey still needed               | ₹6–12 lakh                           |

Future expansion: keep spare fibre cores and ports, and review
utilisation each semester.

## Alternative: wireless bridges for one year

Risk: several buildings depend on weather- and interference-sensitive
shared links. Cost is lower at first but may be paid twice when fibre
follows. Monitor continuously with these proposed thresholds:
availability below 99.5% a month, peak utilisation above 70%, loss above
1%, RTT across the bridge above 10 ms, jitter above 30 ms, or signal
margin below 15 dB. Migrate to fibre if a threshold is breached
repeatedly (for example three times in a month), if traffic growth
exceeds bridge capacity, or if critical services move onto the link.
