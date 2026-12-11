# Common Cyber Tools

> Oh that's gonna be so disappointing. What's the chance they don't even mention Kali? My bet: wireshark and tcpdump.

## Logs and SIEM Tools

A log records system events (like employee sign-ins), providing the critical data needed to detect potential security breaches.
Security Information and Event Management (SIEM) tools collect and analyze log data in real time, alerting analysts to threats so they do not have to manually review massive volumes of data.

## Common SIEM Solutions

Splunk Enterprise is a data analysis and log-management platform (commonly deployed on-premises or self-managed, alongside Splunk Cloud) used to retain, search, and analyze an organization's log data.
Google Chronicle (now part of Google Security Operations / Google SecOps) is a cloud-native SIEM platform designed to store and analyze large volumes of security telemetry with rapid feature and detection updates.

## Playbooks and Network Protocol Analyzers

Playbooks are step-by-step manuals that guide analysts on how to respond to operational tasks and security incidents before, during, and after they occur.
Network protocol analyzers (packet sniffers), such as tcpdump and Wireshark, capture and inspect network traffic to help identify risks.

> Playbooks are part of why AI is powering through replacing humans.

## Software Transparency and Supply Chain Context

> "Software isn't written, it's assembled. What's it assembled out of? More software." — Allan Friedman, SecurityWeek Podcast (November 2026)

Tracking dependencies through a Software Bill of Materials (SBOM), pairing it with Vulnerability Exploitability eXchange (VEX) to filter out non-exploitable noise, and extending visibility to AI BOMs helps defenders connect log and incident data back to actual software and runtime exposure.

> Bottom line: SBOMs and AI BOMs are data inputs, not standalone security fixes; security comes from connecting them to response playbooks, exploitability context, and continuous risk decisions.