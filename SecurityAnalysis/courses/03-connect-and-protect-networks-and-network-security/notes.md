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