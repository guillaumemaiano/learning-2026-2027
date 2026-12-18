# Network Layer Operations and IP Packet Architecture

## 1. Hop-by-Hop Routing and Addressing
At the network layer (OSI Layer 3), the primary responsibility is moving packets across interconnected networks from a source to a destination. Unlike link-layer delivery—which relies on hardware addresses such as MAC addresses within an individual network link—network-layer forwarding relies on logical IP addresses.

Routers make forwarding decisions by examining packet headers, consulting their routing tables, and forwarding packets toward the next hop until they reach the destination network. At each hop, the router typically encapsulates the IP packet in a new link-layer frame appropriate for the outgoing interface. The IP packet generally retains its source and destination addresses, although fields such as TTL and the IPv4 header checksum change during forwarding.

IP headers contain information identifying the source and destination, the packet's size, fragmentation information, and the protocol encapsulated in the payload.

## 2. Anatomy of an IPv4 Packet
An IPv4 packet (datagram) consists of a variable-length header followed by a payload (data) section. Its maximum theoretical total size—header plus payload—is 65,535 bytes.

- **Header (20 to 60 bytes):** The first 20 bytes form the fixed base header (five 32-bit words). Optional fields can extend the header by up to 40 bytes.
- **Payload (variable):** Carries the encapsulated data, such as a TCP segment, UDP datagram, or ICMP message. Its practical size depends on the packet size and the MTU of the network path. IPv4 fragmentation can be used when necessary and permitted.

### Header Fields
- **Version (VER):** 4-bit indicator identifying the IP version (4 for IPv4).
- **Internet Header Length (IHL / HLEN):** Length of the header in 32-bit words. It indicates where the header ends and the payload begins. A minimum-length header has IHL = 5 (20 bytes); the maximum is 15 (60 bytes).
- **Type of Service (ToS):** Historical name for the 8-bit field now used as the Differentiated Services (DS) field. Its six DSCP bits support traffic classification and differentiated forwarding, while its two ECN bits support Explicit Congestion Notification.
- **Total Length:** Full size of the IPv4 datagram in bytes, including both header and payload, up to 65,535.
- **Identification:** 16-bit identifier used to associate fragments belonging to the same original datagram during reassembly. According to RFC 6864, this field is meaningful for fragmented datagrams, not ordinary unfragmented traffic.
- **Flags:** Three control bits: one reserved bit, Don't Fragment (DF), and More Fragments (MF). DF prevents fragmentation; MF indicates that additional fragments follow.
- **Fragment Offset:** Position of a fragment's payload within the original datagram's payload, measured in 8-byte units. This allows the receiver to reconstruct the original datagram.
- **Time to Live (TTL):** 8-bit field used to prevent packets from circulating indefinitely. Historically expressed in seconds, it operates in practice as a hop counter: each forwarding router decrements it by at least one. When it reaches zero, the packet is discarded and the router typically sends an ICMP Time Exceeded message to the source.
- **Protocol:** Identifies the encapsulated protocol, allowing the receiving system to deliver the payload to the appropriate handler. Examples include ICMP (1), TCP (6), and UDP (17).
- **Header Checksum:** Integrity check covering the IPv4 header only, not the payload. It must be recalculated whenever the header changes, including when TTL is decremented. Invalid headers are discarded.
- **Source IP Address:** 32-bit address identifying the packet's source.
- **Destination IP Address:** 32-bit address identifying the packet's intended destination.
- **Options:** Variable-length extensions present when IHL > 5. Examples include record route, timestamps, and source-routing instructions. These options are rarely used in ordinary Internet traffic.

## 3. IPv4 vs. IPv6: Addressing and Header Design
IPv6 was developed primarily to address IPv4 address-space exhaustion, while also introducing changes to packet processing, extensibility, and network-layer functionality.

| Property | IPv4 | IPv6 |
| :--- | :--- | :--- |
| Address width | 32 bits (4 bytes) | 128 bits (16 bytes) |
| Textual format | Dotted decimal (0–255 per octet), e.g., `198.51.10.10` | Colon-separated hexadecimal groups (up to 4 hex digits each); `::` compresses consecutive zero groups, e.g., `2001:db8::ff21:23:1234` |
| Address space | Approximately 4.3 billion addresses | Approximately 340 undecillion addresses ($3.4 \times 10^{38}$) |
| Header structure | Variable (20–60 bytes); includes IHL, Identification, Flags, Fragment Offset, and header checksum | Fixed 40-byte base header; removes IHL, the base-header fragmentation fields, and the header checksum; introduces Flow Label |
| Fragmentation | Source hosts and intermediate routers can fragment packets, subject to the DF flag | Only source hosts fragment packets, using a Fragment extension header |
| Address conservation | Private addressing and NAT are widely used | Vast address space reduces the need for NAT solely for address conservation |

IPv6 simplifies the base header by moving optional functionality into extension headers.

The base header includes a Flow Label (20 bits), which allows a source to identify sequences of packets belonging to the same flow. Network devices can use this information to provide consistent handling, although it does not itself guarantee a particular route or quality of service.

IPv6 also changes fragmentation behaviour. Unlike IPv4, intermediate routers cannot fragment oversized packets. They discard them and send an ICMPv6 Packet Too Big message to the source, which can then adjust its packet size. When fragmentation is necessary, the source inserts a Fragment extension header.

IPv6 also retains a Traffic Class field, providing functionality corresponding to the IPv4 Differentiated Services and ECN fields.

## 4. Path Tracing in Practice (`traceroute`)
Active path probes such as `traceroute` demonstrate TTL expiration, routing asymmetry, and load-balancing behavior directly on the wire.

```text
traceroute 8.8.8.8
traceroute to 8.8.8.8 (8.8.8.8), 30 hops max, 60 byte packets
 1  _gateway (192.168.1.1)  2.093 ms  4.798 ms  4.753 ms
 2  * * *
 3  198.254.69.86.rev.sfr.net (86.69.254.198)  11.379 ms  11.670 ms  11.629 ms
 4  51.146.6.194.rev.sfr.net (194.6.146.51)  15.895 ms  15.560 ms  15.520 ms
 5  61.11.128.77.rev.sfr.net (77.128.11.61)  13.319 ms  12.952 ms *
 6  108.170.235.235 (108.170.235.235)  15.539 ms * *
 7  dns.google (8.8.8.8)  8.927 ms  11.362 ms 142.250.224.95 (142.250.224.95)  11.943 ms
```

- **Hop 1 (`192.168.1.1`):** Local LAN default gateway; baseline RTT ~2.1–4.8 ms.
- **Hop 2 (`* * *`):** Silent intermediate hop (dropped/rate-limited TTL-expired responses or blocked return ICMP); does not prove forwarding failure.
- **Hops 3–5 (`*.rev.sfr.net`):** ISP transit hops (`86.69.254.198` → `194.6.146.51` → `77.128.11.61`); RTT ~11.4–16.0 ms with one lost probe at hop 5.
- **Hop 6 (`108.170.235.235`):** Edge/handoff hop; partial timeouts with ~15.5 ms on the responding probe.
- **Hop 7 (`8.8.8.8` / `142.250.224.95`):** Destination plus a second responding IP in the load-balanced/anycast set (~8.9–11.9 ms), illustrating multi-path/ECMP variance and why lower-RTT replies can appear after a slightly higher-RTT intermediate sample.

## 5. Security and Analyst Takeaways
- **Incident scoping:** Source and destination IP addresses help identify communicating endpoints. The IP Protocol field identifies the encapsulated transport or control protocol. TCP and UDP ports, found in their respective transport headers, provide additional service-level context. Remember that IP addresses can be spoofed, translated, or obscured by tunnelling.
- **TTL and Hop Limit analysis:** Unusual values can help identify unexpected routing paths, estimate hop distances, and investigate routing loops. TTL alone is not reliable proof of spoofing or malicious activity.
- **Fragmentation risks:** Overlapping, malformed, or inconsistently handled fragments have historically been used to evade stateless inspection and exploit weaknesses in packet reassembly. Fragment validation and consistent reassembly policies matter at both network boundaries and monitoring sensors.
- **Dual-stack visibility:** Monitoring must cover both IPv4 and IPv6. Incomplete IPv6 logging, filtering, or firewall policies can create blind spots and provide alternative paths for lateral movement.
- **Header inspection:** Security analysts should understand which fields are modified during forwarding, which identify upper-layer protocols, and which are relevant only when fragmentation occurs. This is essential when correlating packet captures collected at different points in a network.
- **Path-telemetry hygiene:** Treat reverse DNS (`PTR`) labels as advisory, account for silent hops and ECMP/anycast IP shifts in `traceroute`, and corroborate suspicious hops with routing/ASN records rather than hostnames alone.

## References
- [RFC 791 — Internet Protocol (IPv4)](https://www.rfc-editor.org/info/rfc791/)
- [RFC 8200 — IPv6 Specification](https://datatracker.ietf.org/doc/html/rfc8200)
- [RFC 6864 — IPv4 Identification](https://www.rfc-editor.org/info/rfc6864/)
- [RFC 6437 — IPv6 Flow Label Specification](https://www.rfc-editor.org/info/rfc6437/)