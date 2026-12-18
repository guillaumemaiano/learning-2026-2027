# Wi-Fi Security Protocols (WEP, WPA, WPA2, WPA3)

- **Comparison:** WEP (1997/1999) uses RC4 + CRC-32; WPA (2003) uses RC4/TKIP + Michael; WPA2 (2004) uses AES-CCMP; WPA3 (2018) uses AES-CCMP-128 (or GCMP-256 in 192-bit Enterprise).
- **Core distinctions:** Authentication/key management (PSK, SAE, 802.1X/EAP) ≠ data protection (RC4, CCMP, GCMP); 4-way handshake derives keys, not initial auth.
- **Primitives:** AES is a block cipher; RC4 is a stream cipher; CCMP (CTR + CBC-MAC) and GCMP are AES protection modes; TKIP is legacy RC4; CRC-32 is not a MAC.
- **WEP (broken):** Combines 40/104-bit key + 24-bit IV for RC4 with CRC-32 checksums and static keys.
- **WEP failures:** Fast IV reuse, RC4 key-scheduling biases (FMS, KoreK, PTW), linear CRC-32 forging, and weak Shared Key auth.
- **WPA/TKIP (deprecated):** Adds per-packet RC4 mixing, 48-bit replay counter, and Michael MIC for backward compatibility.
- **WPA failures:** Retains RC4, weak Michael integrity, and MIC-failure DoS lockouts.
- **WPA2/CCMP (baseline):** Replaces RC4/TKIP with AES-CTR encryption and CBC-MAC integrity over headers and payloads.
- **WPA2-Personal (PSK):** Shared passphrase/PMK; vulnerable to offline dictionary and PMKID attacks; client isolation is AP/policy-driven.
- **WPA2-Enterprise (802.1X/EAP):** RADIUS/EAP (e.g., EAP-TLS) gives per-session keys and central revocation; security depends on EAP and cert checks.
- **KRACK (2017):** Handshake key-reinstallation flaw affecting WPA/WPA2 (resetting nonces/counters), not arbitrary key injection.
- **WPA3-Personal:** Replaces PSK with SAE (Dragonfly) + CCMP-128, resisting offline dictionary guessing; still needs strong passwords.
- **WPA3-Enterprise:** Uses 802.1X/EAP with CCMP-128 standard, or GCMP-256 + BIP-GMAC-256 (EAP-TLS) in 192-bit mode.
- **WPA3 requirements:** Mandates Protected Management Frames (PMF); transition modes keep compatibility at the cost of weaker options.
- **Standards refs:** IEEE 802.11, Wi-Fi Alliance WPA3, RFC 7664 (Dragonfly), RFC 3610, NIST FIPS 197, SP 800-38A/38C.
- **Attack/audit refs:** Fluhrer-Mantin-Shamir (RC4), Aircrack-ng, Vanhoef & Piessens (KRACK/CCS 2017), CERT-EU, CERT/CC VU#228519.
- **Enterprise refs:** HPE Aruba and Zebra WPA3-Enterprise documentation on CCMP/GCMP, PMF, and 192-bit profiles.
- **Takeaway:** Never deploy WEP or TKIP; prefer WPA3/PMF for new networks and keep WPA2-CCMP patched where legacy clients remain.