# Protocols Essential Tables

## 1. Private vs. Public IP Addresses

| Attribute | Private IP Addresses | Public IP Addresses |
| :--- | :--- | :--- |
| Assignment | Assigned by the router (typically via DHCP; RFC 1918 ranges) | Assigned by ISP / RIRs (allocated via IANA) |
| Uniqueness / Scope | Unique only within the local/private network | Globally unique across the public internet |
| Cost | No cost to use | Typically leased/billed (IPv4 scarcity) |
| Address ranges | `10.0.0.0–10.255.255.255`<br>`172.16.0.0–172.31.255.255`<br>`192.168.0.0–192.168.255.255` | `1.0.0.0–9.255.255.255`<br>`11.0.0.0–126.255.255.255`<br>`128.0.0.0–172.15.255.255`<br>`172.32.0.0–192.167.255.255`<br>`192.169.0.0–233.255.255.255` |

## 2. Common Network Protocols and Ports

| Protocol | Port / Transport | Notes |
| :--- | :--- | :--- |
| DHCP | UDP 67 (server), UDP 68 (client) | Dynamic IP assignment |
| ARP | None (Layer 2) | IP-to-MAC resolution; no transport port |
| Telnet | TCP 23 | Unencrypted remote terminal |
| SSH | TCP 22 | Encrypted remote terminal |
| POP3 | TCP 110 (plain), TCP 995 (POP3S, TLS) | Mail retrieval (course text lists TCP/UDP) |
| IMAP | TCP 143 (plain), TCP 993 (IMAPS, TLS) | Mailbox sync |
| SMTP | TCP 25 (relay/submission), TCP 587 (submission, STARTTLS) | Mail transfer (course text lists TCP/UDP; legacy SMTPS is TCP 465) |

## 3. Mail Protocols Comparison (POP3 vs. IMAP vs. SMTP)

| Attribute | POP3 | IMAP | SMTP |
| :--- | :--- | :--- | :--- |
| Full name | Post Office Protocol 3 | Internet Message Access Protocol | Simple Mail Transfer Protocol |
| Purpose | Retrieve emails | Retrieve and synchronise emails | Send emails |
| Direction | Server → client | Server ↔ client | Client → server → recipients |
| Storage | Primarily local | Primarily server-side | Not applicable |
| Synchronisation | Limited | Full mailbox synchronisation | Not applicable |
| Multiple devices | Poor | Excellent | Independent of receiving |
| Typical ports | `995` (TLS), `110` | `993` (TLS), `143` | `465` (TLS), `587` (STARTTLS) |
| Practical summary | Download your mail | Access and synchronise your mailbox across devices | Send your mail |

# References

## 1. IP Addressing

- [RFC 1918 – Address Allocation for Private Internets](https://www.rfc-editor.org/rfc/rfc1918)
  - Defines the three private IPv4 address ranges.
- [IANA – IPv4 Special-Purpose Address Registry](https://www.iana.org/assignments/iana-ipv4-special-registry)
  - Official registry of reserved and special-purpose IPv4 addresses.
- [RFC 6890 – Special-Purpose IP Address Registries](https://www.rfc-editor.org/rfc/rfc6890)
  - Defines the special-purpose address registries.
- [RFC 5736 – IANA IPv4 Special Purpose Address Registry](https://www.rfc-editor.org/rfc/rfc5736)
  - Establishes the IPv4 special-purpose registry.
- [IANA – Number Resources](https://www.iana.org/numbers)
  - Information about global Internet number allocation.

## 2. Network Protocols

- [RFC 2131 – Dynamic Host Configuration Protocol (DHCP)](https://www.rfc-editor.org/rfc/rfc2131)
  - DHCP operation and address assignment.
- [RFC 826 – An Ethernet Address Resolution Protocol (ARP)](https://www.rfc-editor.org/rfc/rfc826)
  - IP-to-MAC address resolution.
- [RFC 854 – Telnet Protocol Specification](https://www.rfc-editor.org/rfc/rfc854)
  - Telnet protocol specification.
- [RFC 4251 – The Secure Shell (SSH) Protocol Architecture](https://www.rfc-editor.org/rfc/rfc4251)
  - SSH architecture and security model.

## 3. Email Protocols

- [RFC 1939 – Post Office Protocol (POP3)](https://www.rfc-editor.org/rfc/rfc1939)
  - POP3 protocol specification.
- [RFC 9051 – Internet Message Access Protocol (IMAP4rev2)](https://www.rfc-editor.org/rfc/rfc9051)
  - Modern IMAP protocol specification.
- [RFC 5321 – Simple Mail Transfer Protocol (SMTP)](https://www.rfc-editor.org/rfc/rfc5321)
  - SMTP message transfer.
- [RFC 6409 – Message Submission for Mail](https://www.rfc-editor.org/rfc/rfc6409)
  - Distinguishes message submission from message relay.
- [RFC 8314 – Cleartext Considered Obsolete: Use of TLS for Email Submission and Access](https://www.rfc-editor.org/rfc/rfc8314)
  - TLS for POP3, IMAP and SMTP submission.

## 4. Port Assignments

- [IANA – Service Name and Transport Protocol Port Number Registry](https://www.iana.org/assignments/service-names-port-numbers/service-names-port-numbers.xhtml)
  - Official TCP and UDP port assignments.
- [RFC 6335 – Internet Assigned Numbers Authority (IANA) Procedures for the Management of the Service Name and Transport Protocol Port Number Registry](https://www.rfc-editor.org/rfc/rfc6335)
  - Port registration procedures.

## 5. Technical Clarifications and Corrections

### 1. Private vs. Public IP Addresses

- **Public IPv4 ranges:** Public addresses cannot be defined simply as the complement of RFC 1918 private ranges. Other IPv4 ranges are reserved for special purposes, including loopback, link-local communication, multicast, documentation and other uses.
- **Private IPv4 ranges:** The three RFC 1918 ranges are:
  - `10.0.0.0/8`
  - `172.16.0.0/12`
  - `192.168.0.0/16`
- **Address allocation:** IANA allocates address blocks to Regional Internet Registries (RIRs), which subsequently allocate them to ISPs and other organisations.
- **Global uniqueness:** Public IP addresses are globally unique in their allocation and routing context. Anycast is an exception to the assumption that one address necessarily identifies one physical endpoint.
- **Cost:** Public IP addresses are not inherently billed separately. Pricing depends on the ISP and service agreement.
- **Notation:** CIDR notation (`/8`, `/12`, `/16`) is preferred over expanded address ranges.

### 2. Common Network Protocols and Ports

- **POP3, IMAP and SMTP transport:** These protocols use TCP, not UDP. References to UDP for these protocols should be treated as incorrect.
- **SMTP port 25:** Primarily used for message relay between mail servers.
- **SMTP port 587:** Used for message submission, typically with STARTTLS to establish encryption.
- **SMTP port 465:** Used for message submission with implicit TLS.
- **ARP:** Operates directly over the local link-layer protocol. It does not use TCP or UDP and therefore has no transport-layer port.

### 3. Mail Protocols Comparison

- **POP3 storage:** Messages are typically downloaded to the client, but POP3 can also leave copies on the server depending on client configuration.
- **IMAP synchronisation:** Synchronises mailbox contents and state, including messages, folders and flags, across multiple devices.
- **SMTP purpose:** Handles message submission and transfer. It does not retrieve or synchronise received mailboxes.
- **SMTP direction:** Message delivery involves client-to-server submission and server-to-server relay towards the recipient's mail server.

## 6. Technical References

The following references provide additional technical context and clarify certain protocol specifications, address ranges, and port assignments.

# References

## 1. IP Addressing

- [RFC 1918 – Address Allocation for Private Internets](https://www.rfc-editor.org/rfc/rfc1918)
  - Defines the three private IPv4 address ranges.
- [IANA – IPv4 Special-Purpose Address Registry](https://www.iana.org/assignments/iana-ipv4-special-registry)
  - Official registry of reserved and special-purpose IPv4 addresses.
- [RFC 6890 – Special-Purpose IP Address Registries](https://www.rfc-editor.org/rfc/rfc6890)
  - Defines the special-purpose address registries.
- [RFC 5736 – IANA IPv4 Special Purpose Address Registry](https://www.rfc-editor.org/rfc/rfc5736)
  - Establishes the IPv4 special-purpose registry.
- [IANA – Number Resources](https://www.iana.org/numbers)
  - Information about global Internet number allocation.

## 2. Network Protocols

- [RFC 2131 – Dynamic Host Configuration Protocol (DHCP)](https://www.rfc-editor.org/rfc/rfc2131)
  - DHCP operation and address assignment.
- [RFC 826 – An Ethernet Address Resolution Protocol (ARP)](https://www.rfc-editor.org/rfc/rfc826)
  - IP-to-MAC address resolution.
- [RFC 854 – Telnet Protocol Specification](https://www.rfc-editor.org/rfc/rfc854)
  - Telnet protocol specification.
- [RFC 4251 – The Secure Shell (SSH) Protocol Architecture](https://www.rfc-editor.org/rfc/rfc4251)
  - SSH architecture and security model.

## 3. Email Protocols

- [RFC 1939 – Post Office Protocol (POP3)](https://www.rfc-editor.org/rfc/rfc1939)
  - POP3 protocol specification.
- [RFC 9051 – Internet Message Access Protocol (IMAP4rev2)](https://www.rfc-editor.org/rfc/rfc9051)
  - Modern IMAP protocol specification.
- [RFC 5321 – Simple Mail Transfer Protocol (SMTP)](https://www.rfc-editor.org/rfc/rfc5321)
  - SMTP message transfer.
- [RFC 6409 – Message Submission for Mail](https://www.rfc-editor.org/rfc/rfc6409)
  - Distinguishes message submission from message relay.
- [RFC 8314 – Cleartext Considered Obsolete: Use of TLS for Email Submission and Access](https://www.rfc-editor.org/rfc/rfc8314)
  - TLS for POP3, IMAP and SMTP submission.

## 4. Port Assignments

- [IANA – Service Name and Transport Protocol Port Number Registry](https://www.iana.org/assignments/service-names-port-numbers/service-names-port-numbers.xhtml)
  - Official TCP and UDP port assignments.
- [RFC 6335 – Internet Assigned Numbers Authority (IANA) Procedures for the Management of the Service Name and Transport Protocol Port Number Registry](https://www.rfc-editor.org/rfc/rfc6335)
  - Port registration procedures.

## 5. Additional Reference

- [RFC Editor – RFC Index](https://www.rfc-editor.org/rfc-index/)
  - Searchable index of published RFC documents.