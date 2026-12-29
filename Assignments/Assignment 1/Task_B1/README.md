## B1.1 Interface configuration

ipconfig /all

netsh wlan show interfaces

Get-NetAdapter \| Format-Table Name,Status,LinkSpeed,FullDuplex
(PowerShell)

| **Item**        | **Expected**        | **Observed**                               | **Note**                                                                 |
|-----------------|---------------------|--------------------------------------------|--------------------------------------------------------------------------|
| IPv4 address    | Private range       | 172.25.88.200                              | Private (172.16.0.0/12)                                                  |
| Mask / prefix   | /24 typical         | 255.255.240.0 (/20)                        | Larger campus subnet than the /24 expected                               |
| Default gateway | Same subnet as host | 172.25.80.1                                | Inside 172.25.80.0/20                                                    |
| DNS servers     | Reachable           | 172.21.100.31, 172.21.100.133, 8.8.8.8     | Assigned on the Wi-Fi interface                                          |
| MAC address     | 48-bit              | 90-10-57-1E-65-4A                          | Intel Wi-Fi 6 AX203                                                      |
| Wired or Wi-Fi  | \-                  | Wi-Fi: SIMATS, 802.11ac, 5 GHz, channel 56 | Signal 85%, RSSI -55 dBm                                                 |
| Speed / duplex  | 1 Gbps full (wired) | Tx 390, Rx 520 Mbps; FullDuplex False      | Expected for Wi-Fi: shared, half-duplex radio; rate adapts to conditions |

Address assignment is by DHCP (server 172.21.100.1). The /20 subnet
holds up to 4094 hosts.

<img
src="1cb7f6678c73685108c9065bb5a0054a14d93584.png"
style="width:5.83333in;height:3.72917in" />

Figure: ipconfig output from my laptop on the college Wi-Fi.

## B1.2 Delay and path

ping -n 30 \<host\>

tracert \<host\>

Hosts: your gateway, www.iitd.ac.in (Delhi), www.mit.edu

| **Destination**                  | **Time**              | **Min ms** | **Avg ms** | **Max ms** | **Loss %** | **Hops**           |
|----------------------------------|-----------------------|------------|------------|------------|------------|--------------------|
| Gateway 172.25.80.1              | 24-12-2026, 14:04 run | 1          | 5          | 33         | 0          | 1                  |
| www.iitd.ac.in (103.27.9.24)     | Same run              | \-         | \-         | \-         | 100        | No end reply in 30 |
| www.mit.edu (Akamai 23.58.34.33) | Same run              | 4          | 15         | 88         | 0          | 10                 |

The gateway link is healthy (no loss, 5 ms average), with occasional
spikes to 33 ms. The IIT Delhi host did not answer any ping, while the
trace answered up to hop 11, which suggests ICMP is filtered; this run
cannot measure its RTT, so it is not counted as a reachable destination.
www.mit.edu resolved to an Akamai content-delivery server, and its low
RTT indicates a nearby server, so it does not represent an outside-India
path.

Interpretation: RTT is the round trip and includes propagation,
transmission, processing and queuing delay, so it exceeds one-way
propagation delay. Hops show \* when a router filters or rate-limits
ICMP while still forwarding traffic. Large websites may answer from a
nearby content-delivery server, so check the address and route before
calling a destination distant.

Raw output (run of 24-12-2026, 14:04):

24-12-2026 14:04:36.74

Windows IP Configuration

Host Name . . . . . . . . . . . . : LAPTOP-OMDBHPV8

Primary Dns Suffix . . . . . . . :

Node Type . . . . . . . . . . . . : Hybrid

IP Routing Enabled. . . . . . . . : No

WINS Proxy Enabled. . . . . . . . : No

Wireless LAN adapter Local Area Connection\* 1:

Media State . . . . . . . . . . . : Media disconnected

Connection-specific DNS Suffix . :

Description . . . . . . . . . . . : Microsoft Wi-Fi Direct Virtual
Adapter

Physical Address. . . . . . . . . : 90-10-57-1E-65-4B

DHCP Enabled. . . . . . . . . . . : Yes

Autoconfiguration Enabled . . . . : Yes

Wireless LAN adapter Local Area Connection\* 2:

Media State . . . . . . . . . . . : Media disconnected

Connection-specific DNS Suffix . :

Description . . . . . . . . . . . : Microsoft Wi-Fi Direct Virtual
Adapter \#2

Physical Address. . . . . . . . . : 92-10-57-1E-65-4A

DHCP Enabled. . . . . . . . . . . : No

Autoconfiguration Enabled . . . . : Yes

Wireless LAN adapter Wi-Fi:

Connection-specific DNS Suffix . : saveetha.net

Description . . . . . . . . . . . : Intel(R) Wi-Fi 6 AX203

Physical Address. . . . . . . . . : 90-10-57-1E-65-4A

DHCP Enabled. . . . . . . . . . . : Yes

Autoconfiguration Enabled . . . . : Yes

Link-local IPv6 Address . . . . . :
fe80::93ae:26b8:f308:84c6%11(Preferred)

IPv4 Address. . . . . . . . . . . : 172.25.88.200(Preferred)

Subnet Mask . . . . . . . . . . . : 255.255.240.0

Lease Obtained. . . . . . . . . . : 24 December 2026 12:11:57

Lease Expires . . . . . . . . . . : 26 December 2026 00:11:56

Default Gateway . . . . . . . . . : 172.25.80.1

DHCP Server . . . . . . . . . . . : 172.21.100.1

DHCPv6 IAID . . . . . . . . . . . : 93327447

DHCPv6 Client DUID. . . . . . . . :
00-01-01-00-32-07-1B-7C-90-10-57-1E-65-4A

DNS Servers . . . . . . . . . . . : 172.21.100.31

172.21.100.133

8.8.8.8

NetBIOS over Tcpip. . . . . . . . : Enabled

Ethernet adapter Bluetooth Network Connection:

Media State . . . . . . . . . . . : Media disconnected

Connection-specific DNS Suffix . :

Description . . . . . . . . . . . : Bluetooth Device (Personal Area
Network)

Physical Address. . . . . . . . . : 90-10-57-1E-65-4E

DHCP Enabled. . . . . . . . . . . : Yes

Autoconfiguration Enabled . . . . : Yes

There is 1 interface on the system:

Name : Wi-Fi

Description : Intel(R) Wi-Fi 6 AX203

GUID : 8455c3e1-0c37-4174-b173-5ed6d0630728

Physical address : 90:10:57:1e:65:4a

Interface type : Primary

State : connected

SSID : SIMATS

AP BSSID : f0:b0:52:28:b5:3c

Band : 5 GHz

Channel : 56

Connected Akm-cipher : \[ akm = 00-0f-ac:01, cipher = 00-0f-ac:04 \]

Network type : Infrastructure

Radio type : 802.11ac

Authentication : WPA2-Enterprise

Cipher : CCMP

Connection mode : Auto Connect

Receive rate (Mbps) : 520

Transmit rate (Mbps) : 390

Signal : 85%

Rssi : -55

Profile : SIMATS

QoS MSCS Configured : 0

QoS Map Configured : 0

QoS Map Allowed by Policy : 0

Name Status LinkSpeed FullDuplex MacAddress

---- ------ --------- ---------- ----------

Bluetooth Network Connection Disconnected 3 Mbps True 90-10-57-1E-65-4E

Wi-Fi Up 390 Mbps False 90-10-57-1E-65-4A

===== 172.25.80.1 =====

Pinging 172.25.80.1 with 32 bytes of data:

Reply from 172.25.80.1: bytes=32 time=8ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=8ms TTL=254

Reply from 172.25.80.1: bytes=32 time=8ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=5ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=8ms TTL=254

Reply from 172.25.80.1: bytes=32 time=24ms TTL=254

Reply from 172.25.80.1: bytes=32 time=33ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=3ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=2ms TTL=254

Reply from 172.25.80.1: bytes=32 time=6ms TTL=254

Reply from 172.25.80.1: bytes=32 time=3ms TTL=254

Reply from 172.25.80.1: bytes=32 time=1ms TTL=254

Reply from 172.25.80.1: bytes=32 time=4ms TTL=254

Reply from 172.25.80.1: bytes=32 time=20ms TTL=254

Ping statistics for 172.25.80.1:

Packets: Sent = 30, Received = 30, Lost = 0 (0% loss),

Approximate round trip times in milli-seconds:

Minimum = 1ms, Maximum = 33ms, Average = 5ms

Tracing route to 172.25.80.1 over a maximum of 30 hops

1 12 ms 7 ms 9 ms 172.25.80.1

Trace complete.

===== www.iitd.ac.in =====

Pinging www.iitd.ac.in \[103.27.9.24\] with 32 bytes of data:

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Request timed out.

Ping statistics for 103.27.9.24:

Packets: Sent = 30, Received = 0, Lost = 30 (100% loss),

Tracing route to www.iitd.ac.in \[103.27.9.24\]

over a maximum of 30 hops:

1 4 ms 2 ms 1 ms 172.25.80.1

2 2 ms 3 ms 45 ms 172.22.10.1

3 5 ms 2 ms 4 ms 14.139.187.225

4 \* \* \* Request timed out.

5 \* \* \* Request timed out.

6 \* \* \* Request timed out.

7 \* \* \* Request timed out.

8 \* \* \* Request timed out.

9 \* \* \* Request timed out.

10 39 ms 38 ms 41 ms 10.119.233.65

11 42 ms 43 ms 47 ms 10.119.233.66

12 \* \* \* Request timed out.

13 \* \* \* Request timed out.

14 \* \* \* Request timed out.

15 \* \* \* Request timed out.

16 \* \* \* Request timed out.

17 \* \* \* Request timed out.

18 \* \* \* Request timed out.

19 \* \* \* Request timed out.

20 \* \* \* Request timed out.

21 \* \* \* Request timed out.

22 \* \* \* Request timed out.

23 \* \* \* Request timed out.

24 \* \* \* Request timed out.

25 \* \* \* Request timed out.

26 \* \* \* Request timed out.

27 \* \* \* Request timed out.

28 \* \* \* Request timed out.

29 \* \* \* Request timed out.

30 \* \* \* Request timed out.

Trace complete.

===== www.mit.edu =====

Pinging e9566.dscb.akamaiedge.net \[23.58.34.33\] with 32 bytes of data:

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=6ms TTL=58

Reply from 23.58.34.33: bytes=32 time=6ms TTL=58

Reply from 23.58.34.33: bytes=32 time=10ms TTL=58

Reply from 23.58.34.33: bytes=32 time=6ms TTL=58

Reply from 23.58.34.33: bytes=32 time=7ms TTL=58

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=9ms TTL=58

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=4ms TTL=58

Reply from 23.58.34.33: bytes=32 time=6ms TTL=58

Reply from 23.58.34.33: bytes=32 time=13ms TTL=58

Reply from 23.58.34.33: bytes=32 time=6ms TTL=58

Reply from 23.58.34.33: bytes=32 time=10ms TTL=58

Reply from 23.58.34.33: bytes=32 time=7ms TTL=58

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=14ms TTL=58

Reply from 23.58.34.33: bytes=32 time=51ms TTL=58

Reply from 23.58.34.33: bytes=32 time=88ms TTL=58

Reply from 23.58.34.33: bytes=32 time=10ms TTL=58

Reply from 23.58.34.33: bytes=32 time=17ms TTL=58

Reply from 23.58.34.33: bytes=32 time=7ms TTL=58

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=75ms TTL=58

Reply from 23.58.34.33: bytes=32 time=62ms TTL=58

Reply from 23.58.34.33: bytes=32 time=9ms TTL=58

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=5ms TTL=58

Reply from 23.58.34.33: bytes=32 time=6ms TTL=58

Ping statistics for 23.58.34.33:

Packets: Sent = 30, Received = 30, Lost = 0 (0% loss),

Approximate round trip times in milli-seconds:

Minimum = 4ms, Maximum = 88ms, Average = 15ms

Tracing route to e9566.dscb.akamaiedge.net \[23.58.34.33\]

over a maximum of 30 hops:

1 35 ms 3 ms 3 ms 172.25.80.1

2 2 ms 14 ms 2 ms 172.22.10.1

3 4 ms 1 ms 3 ms 14.139.187.225

4 \* \* \* Request timed out.

5 \* \* \* Request timed out.

6 \* \* \* Request timed out.

7 \* \* \* Request timed out.

8 6 ms 6 ms 6 ms 103.218.247.2

9 \* \* \* Request timed out.

10 8 ms 13 ms 9 ms a23-58-34-33.deploy.static.akamaitechnologies.com
\[23.58.34.33\]

Trace complete.

## B1.3 Throughput

PC1: iperf3 -s

PC2: iperf3 -c \<PC1-IP\> -t 20

iperf3 -c \<PC1-IP\> -t 20 -P 4

iperf3 -c \<PC1-IP\> -u -b 50M -t 20

| **Link** | **TCP 1 stream** | **TCP -P 4** | **UDP jitter ms** | **UDP loss %** |
|----------|------------------|--------------|-------------------|----------------|
| Wired    | Not tested       | Not tested   | Not tested        | Not tested     |
| Wi-Fi    | Not tested       | Not tested   | Not tested        | Not tested     |

## B1.4 Against targets

Targets below are design assumptions for this campus.

| **Application** | **Target**                                           | **Observed**                                      | **Met?**             |
|-----------------|------------------------------------------------------|---------------------------------------------------|----------------------|
| File transfer   | ≥ 100 Mbps wired, loss \< 1%                         | Throughput not tested                             | Not assessed         |
| Web access      | RTT \< 100 ms in India, loss \< 1%                   | 15 ms, 0% loss to nearby CDN server (www.mit.edu) | Yes, for this server |
| Voice / video   | One-way delay \< 150 ms, jitter \< 30 ms, loss \< 1% | One-way delay and jitter not measured             | Not assessed         |
| Interface speed | 1 Gbps full duplex (wired)                           | Wi-Fi 390 Mbps Tx; wired not tested               | Not assessed         |

Completed code (Task_B1/ping_summary.py):

"""Summarise ping samples and calculate packet loss."""

RTT_MS = \[4.2, 5.1, 4.8, None, 6.0, 5.4, 4.9, None, 5.2, 4.4\]

def summarise(samples):

\# TODO 1: Count successful RTT samples, calculate packet-loss

\# percentage, and calculate average RTT of received samples.

\# Return (loss_percent, average_rtt).

received = \[x for x in samples if x is not None\]

loss = 100 \* (len(samples) - len(received)) / len(samples)

avg = sum(received) / len(received) if received else 0.0

return loss, avg

loss, avg = summarise(RTT_MS)

print(f"packet loss {loss:.1f} %")

print(f"average RTT {avg:.2f} ms")

Output on my Windows laptop:

<img
src="d2d59a8e390a7818dfea4435d5198ddff445fad5.png"
style="width:6.25in;height:1.95833in" />

After replacing the first None with 5.0:

<img
src="1a670cd3489d83561ecf7b7b5c9f5da966b68aad.png"
style="width:6.25in;height:0.52083in" />

Loss halves because only 1 of 10 probes is now lost. The average uses
received replies only, since a lost probe has no RTT; counting it as
zero would falsely lower delay. It stays 5.00 ms because the new value
equals the old average.

Alternative (active versus passive): ping and iperf3 inject traffic and
measure RTT, loss, jitter and achievable throughput; counters and
Wireshark observe existing traffic and show utilisation, errors,
retransmissions and protocol mix without adding load. Passive data
cannot show spare capacity on an idle link; a heavy iperf3 test can
worsen a congested link and distort the result.
