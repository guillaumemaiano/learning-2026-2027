# Networks

## Transmission Control Protocol (TCP)

- Connects two devices and manages the streaming of data across a network by organizing information into packets.
- Ensures reliable delivery by verifying that data packets successfully reach their intended destination.

## Internet Protocol (IP)

- Establishes standard rules for addressing and routing data packets between devices across different networks.
- Relies on IP addresses to serve as network locations, similar to finding a specific building address.

## Network Ports and Port Numbers

- Function as software-based locations that segment network traffic according to the specific service or application being accessed.
- Provide instructions that help receiving devices identify and prioritize data, with common examples including port 25 for email, port 443 for secure web traffic, and port 20 for file transfers.

## The TCP/IP Model

A four-layer framework that helps security professionals visualize how data is organized and transmitted across a network to effectively identify and monitor risks.

| Group | Layer | Function |
| :--- | :--- | :--- |
| **Infrastructure & Routing** | **Network access layer** | Manages the creation of data packets and their physical transmission via hardware, cables, and switches. |
| ↳ | **Internet layer** | Attaches IP addresses to data packets to specify sender and receiver locations and determines packet routing between local and remote networks. |
| **Host-to-Host & Service Exchange** | **Transport layer** | Controls traffic flow, handles error control for smooth data transmission, and uses protocols to permit or deny device communications. |
| ↳ | **Application layer** | Uses protocols to govern how data packets interact with receiving devices, supporting functions like email services and file transfers. |

### Technical outlook

| Layer | Protocols / Technologies |
| :--- | :--- |
| **Application Layer** | `HTTP`, `TLS`, `DNS` |
| **Transport Layer** | `TCP`, `UDP` |
| **Internet Layer** | `IP (v4, v6)` |
| **Network Access Layer** | `Ethernet`, `Wireless LAN` |

| TCP/IP Layer | Examples | OSI Layer(s) |
| :--- | :--- | :--- |
| **Application Layer** | `HTTP`, `TLS`, `DNS` | Application, Presentation, Session |
| **Transport Layer** | `TCP`, `UDP` | Transport |
| **Internet Layer** | `IP (v4, v6)` | Network |
| **Network Access Layer** | `Ethernet`, `Wireless LAN` | Data Link, Physical |


----

## TCP/IP Model & Protocol Suite

- **Network protocol (internet protocol):** Standards for routing and addressing data packets between devices across a network.
- **TCP/IP protocol suite:** Supporting protocols built around the main TCP/IP protocol; the [TCP/IP model](#the-tcpip-model) is a four-layer conceptual framework used by security professionals and engineers to visualize packet organization/transmission, troubleshoot incidents, and locate disruptions or threats.

### Layers

#### Network Access Layer (Data Link)
- Handles packet creation and physical transmission; maps IP addresses to MAC addresses for local-network host identification.

> Hardware/media: hubs, modems, cables, wiring. Protocol: ARP.

#### Internet Layer (Network)
- Attaches sender/receiver IP addresses, selects the delivery protocol, and ensures delivery to destination hosts (including across different networks).
- **IP:** Routes packets between networks; relies on TCP/UDP for service delivery.
- **ICMP:** Shares packet error/status updates (dropped/missing packets, connectivity issues, router redirects) for diagnostics.

> Protocols: IP, ICMP (retransmission behavior noted here for TCP).

#### Transport Layer
- Delivers data between systems/networks and controls traffic flow.
- **TCP:** Connection-oriented streaming with reliable delivery and destination port numbers in the TCP header; retransmits lost or corrupt data.
- **UDP:** Connectionless, lower-tracking delivery for latency-sensitive/real-time traffic.

> TCP example: reliable service streaming. UDP example: real-time video streaming.

#### Application Layer
- Governs requests/responses, accessible services/applications, and packet-to-device interaction; depends on lower layers for transport.

> Protocols: HTTP, SMTP, SSH, FTP, DNS.

### TCP/IP vs. OSI
- Both are conceptual, layered networking guidelines used to communicate about issues and security risks.
- **TCP/IP (4 layers)** is a simplified model that merges OSI layers (e.g., Application maps to OSI Application, Presentation, and Session); **OSI (7 layers)** provides finer-grained visual separation.

### Models and Frameworks
- The OSI model is a 7-layer standardized framework, while the TCP/IP model is a condensed 4-layer framework; both help professionals conceptualize network processes and identify where disruptions or attacks occur.
- Organizations may prefer one framework over the other, making familiarity with both essential for security analysts.

#### Upper Layers (Layers 7–5)
- Application Layer (Layer 7): Handles direct user interaction with network applications.
- Presentation and Session Layers (Layers 6–5): Layer 6 manages formatting, compression, and encryption, while Layer 5 establishes, maintains, and checkpoints connections between devices.

> Application: HTTP/HTTPS, SMTP, DNS. Presentation: SSL.

#### Lower Layers (Layers 4–1)
- Transport and Network Layers (Layers 4–3): Layer 4 segments data and controls transfer flow, while Layer 3 routes data packets across different networks using IP addresses.
- Data Link and Physical Layers (Layers 2–1): Layer 2 manages communication within a single local network, while Layer 1 transmits raw binary data (0s and 1s) over physical hardware.

> Transport: TCP, UDP. Data Link: switches, network cards. Physical: cables, modems.