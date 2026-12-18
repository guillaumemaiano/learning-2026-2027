# Wi-Fi Security Protocols: WEP, WPA, WPA2 and WPA3

## 1. Side-by-Side Technical Comparison

| Protocol | Year | Cipher / Encryption | Integrity / Authentication | Key Exchange / Handshake | Status |
| --- | --- | --- | --- | --- | --- |
| **WEP** | 1997 (ratified 1999) | RC4 (stream cipher) + 24-bit IV (separate from 40-bit or 104-bit secret key) | CRC-32 (not cryptographic); Open System or Shared Key authentication | Static shared key; no modern key exchange | Broken; never use |
| **WPA** | 2003 | RC4 via TKIP (per-packet key mixing) | Michael MIC + 48-bit sequence counter for replay protection | 4-way handshake; PSK or 802.1X/EAP | Deprecated; insecure |
| **WPA2** | 2004 | AES with CCMP (typically 128-bit) | CCMP: AES-CTR encryption + CBC-MAC authentication and integrity | 4-way handshake; PSK or 802.1X/EAP | Still widely deployed; secure with appropriate configuration and updates |
| **WPA3** | 2018 | AES-CCMP-128 (Personal and standard Enterprise); GCMP-256 (Enterprise 192-bit mode) | CCMP (authenticated encryption) for Personal/standard Enterprise; GCMP-256 + BIP-GMAC-256 for Enterprise 192-bit; PMF required in WPA3-only operation | SAE (Dragonfly) for Personal; 802.1X/EAP for Enterprise | Preferred target for new deployments |

### Terminology & Core Distinctions

- **Authentication vs. encryption:** PSK, SAE, and 802.1X/EAP are authentication and key-management approaches. RC4, AES-CCMP, and AES-GCMP are data-protection mechanisms.
- **4-way handshake:** Confirms possession of key material and establishes session keys; it is not the same thing as the initial user authentication mechanism.
- **Ciphers & modes:** AES is a block cipher; RC4 is a stream cipher. CCMP (AES-CTR encryption + CBC-MAC integrity) and GCMP are AES-based protection/authenticated-encryption protocols. TKIP is a legacy protection protocol built around RC4 that improves key handling and replay protection without replacing RC4 with AES.
- **Checksums vs. MACs:** CRC-32 is an error-detection checksum, not a cryptographic integrity mechanism. MIC means Message Integrity Code.
- **PMF:** Protected Management Frames.

---

## 2. What Each Protocol Actually Does (and Fails)

### 2.1 WEP (Wired Equivalent Privacy)

**How it works:**

- Originated in the 1997 IEEE 802.11 standard (ratified in 1999).
- Encrypts frames using RC4.
- Combines a secret key (commonly 40-bit or 104-bit) with a separate 24-bit Initialization Vector (IV) to form RC4 key material per frame.
- Uses CRC-32 for frame integrity.
- Supports Open System and Shared Key authentication.

**Why it's broken:**

- **IV reuse and collisions:** The 24-bit IV space is small. On busy networks, IVs repeat increasingly often. Reusing the same RC4 keystream can expose relationships between plaintexts.
- **Weak key scheduling:** Known biases in RC4's key-scheduling algorithm allow statistical key-recovery attacks from captured traffic. Examples include FMS, KoreK, and PTW attacks.
- **CRC-32 isn't a MAC:** CRC-32 is linear and not cryptographically keyed. An attacker can modify encrypted frame contents and adjust the checksum without knowing the encryption key.
- **Shared Key authentication weakness:** Its challenge-response mechanism exposes information that can help an attacker recover the keystream.
- **Static key management:** WEP lacks robust modern key exchange and per-session key management.

**Security status:** WEP is cryptographically broken and must not be used.

### 2.2 WPA (TKIP)

**How it works:**

- Introduced in 2003 as an interim improvement over WEP.
- Designed to retain compatibility with legacy RC4-based hardware.
- Uses TKIP to mix temporal key material with packet-specific information, producing per-packet RC4 keys—improving key handling and replay protection, but not replacing RC4 with AES.
- Uses a 48-bit sequence counter for replay protection.
- Uses Michael as a lightweight Message Integrity Code.
- Supports PSK and 802.1X/EAP authentication.
- Uses the 4-way handshake (separate from initial user authentication) to confirm key possession and establish session keys.

**Why it's still weak:**

- **RC4 remains the core cipher:** TKIP did not replace RC4 with a modern encryption algorithm.
- **Michael is weak:** It was designed for low computational cost and has limited cryptographic strength.
- **Countermeasures:** MIC failure countermeasures, including temporary transmission restrictions, can create denial-of-service opportunities.
- **Legacy design:** TKIP lacks the security properties and efficiency of modern authenticated-encryption schemes.

**Security status:** WPA with TKIP is deprecated and insecure for modern deployment.

### 2.3 WPA2 (CCMP)

**How it works:**

- Introduced in 2004.
- Replaces RC4 and TKIP with AES-based CCMP—where AES is the cipher and CCMP is the protocol combining AES in Counter Mode (CTR) for encryption with CBC-MAC for authentication and integrity protection.
- Authenticates protected frame contents and associated header information.
- Provides confidentiality, integrity, and authenticity for protected data frames.
- Uses the 4-way handshake (distinct from initial user authentication) to confirm key possession and establish session keys.

**Personal vs. Enterprise (the real difference):**

**Personal (PSK):**

- Devices share a Pre-Shared Key or passphrase-derived Pairwise Master Key (PMK).
- The 4-way handshake confirms possession of key material without sending the Wi-Fi password in cleartext.
- The handshake derives and installs session-specific keys for protected communication.
- **Failure modes and limitations:** Captured handshake material can enable offline dictionary attacks against weak passphrases; PMKID-based attacks may also permit offline password guessing in applicable configurations. Sharing a Wi-Fi password means all authorized users possess the same network credential. Sharing a credential does not inherently enable direct client-to-client access—client isolation depends on access-point configuration, network segmentation, and policy.

**Enterprise (802.1X / EAP):**

- Uses 802.1X authentication and an Extensible Authentication Protocol (EAP) method.
- Authentication commonly involves a RADIUS server.
- EAP-TLS can provide certificate-based mutual authentication.
- Other EAP methods have different security properties and should be assessed individually.
- Each authenticated session receives key material derived through the authentication process.
- Individual credentials can be managed and revoked centrally, though overall security still depends on the selected EAP method, certificate validation, server configuration, and credential management.

**KRACK (2017):**

- KRACK stands for Key Reinstallation Attack.
- It targeted weaknesses in the 4-way handshake and related key-installation processes—it was not an attack that simply substitutes an arbitrary encryption key.
- Attackers manipulated and replayed handshake messages to cause a victim to reinstall an already-used key.
- Reinstallation could reset associated nonce and replay-counter state, potentially enabling traffic decryption, replay, or injection depending on the cipher and implementation.
- The research affected WPA and WPA2 implementations, including configurations using AES.
- The practical impact depended on the protocol, implementation, and available mitigations.
- Updates to affected clients and access points addressed implementation vulnerabilities.

**Security status:** WPA2 remains widely deployed and can provide strong security when configured correctly, using AES-CCMP, strong credentials or enterprise authentication, and updated implementations.

### 2.4 WPA3

**How it works:**

- Introduced in 2018.
- Strengthens authentication and security requirements over WPA2.
- Requires Protected Management Frames (PMF) in WPA3-only operation.
- Retains AES-based authenticated encryption.
- Support depends on both client and infrastructure capabilities; transition modes can preserve compatibility, but they may retain weaker options.

**WPA3-Personal:**

- Uses SAE (Simultaneous Authentication of Equals), based on the Dragonfly password-authenticated key exchange.
- Replaces the traditional WPA2-PSK authentication approach.
- Typically uses CCMP-128 for data protection (GCMP-256 is associated with higher-security configurations, primarily WPA3-Enterprise 192-bit mode rather than WPA3-Personal).
- Improves resistance to offline dictionary attacks against captured authentication exchanges.
- Still requires strong passwords to resist guessing and other attacks.

**WPA3-Enterprise:**

- Uses 802.1X/EAP authentication.
- Standard WPA3-Enterprise commonly uses AES-CCMP-128.
- Higher-security configurations can use GCMP-256 (an AES-based authenticated-encryption protocol) and stronger authentication and cryptographic requirements.

**WPA3-Enterprise 192-bit security mode:**

- Uses GCMP-256 for data protection.
- Uses BIP-GMAC-256 for group management frame protection.
- Requires stronger cryptographic parameters and certificate-based EAP-TLS authentication.
- Implements a higher security profile intended for environments with stricter cryptographic requirements.

**Security status:** WPA3 is the preferred target for new deployments. Compatibility, client support, and configuration requirements should be considered when migrating existing networks.

---

## 3. References

### 3.1 Wi-Fi Security Standards

- **[IEEE 802.11 – Wireless LAN Standards](https://standards.ieee.org/ieee/802.11/1163/):** IEEE 802.11 wireless networking and security framework.
- **[IEEE 802.11b – 1999 Revision](https://standards.ieee.org/ieee/802.11b/1164/):** Historical revision of the 802.11 standard.
- **[Wi-Fi Alliance – WPA3 Security](https://www.wi-fi.org/discover-wi-fi/security):** Wi-Fi security features and deployment context.
- **[RFC 7664 – Dragonfly Key Exchange](https://www.rfc-editor.org/rfc/rfc7664):** Password-authenticated key exchange underlying SAE.

### 3.2 Cryptographic Protocols

- **[RFC 3610 – Counter with CBC-MAC (CCM)](https://www.rfc-editor.org/rfc/rfc3610):** Authenticated-encryption mode combining counter-mode encryption and CBC-MAC.
- **[NIST FIPS 197 – Advanced Encryption Standard (AES)](https://csrc.nist.gov/pubs/fips/197/final):** AES block cipher specification.
- **[NIST SP 800-38A – Block Cipher Modes of Operation](https://csrc.nist.gov/pubs/sp/800/38/a/final):** Defines modes including Counter Mode (CTR).
- **[NIST SP 800-38C – CCM Mode](https://csrc.nist.gov/pubs/sp/800/38/c/final):** CCM authenticated-encryption specification.

### 3.3 WEP and WPA Weaknesses

- **[Fluhrer, Mantin, and Shamir – Weaknesses in the Key Scheduling Algorithm of RC4](https://www.crypto.com/papers/others/rc4_ksaproc.pdf):** Foundational analysis of RC4 key-scheduling weaknesses.
- **[Aircrack-ng Documentation](https://www.aircrack-ng.org/doku.php):** Practical wireless security testing and WEP attack context.

### 3.4 KRACK

- **[KRACK Attacks – Key Reinstallation Attacks: Breaking WPA2](https://www.krackattacks.com/):** Original research describing KRACK and its technical impact.
- **[Vanhoef and Piessens – Key Reinstallation Attacks: Forcing Nonce Reuse in WPA2](https://www.cs.cmu.edu/~rdriley/330/papers/krack-ccs2017.pdf):** Academic paper presented at ACM CCS 2017.
- **[CERT-EU – KRACK Security Advisory](https://cert.europa.eu/publications/security-advisories/2017-021/):** Security advisory describing handshake manipulation and key reinstallation.
- **[CERT/CC – Vulnerability Note VU#228519](https://www.kb.cert.org/vuls/id/228519):** Technical description and impact of WPA handshake manipulation.

### 3.5 WPA3 Enterprise

- **[WPA3-Enterprise – HPE Aruba Networking Technical Documentation](https://arubanetworking.hpe.com/techdocs/aos/wifi-design-deploy/security/modes/wpa3-enterprise/):** WPA3-Enterprise modes, GCMP-256, and 192-bit security configuration.
- **[WPA3-Enterprise – Zebra Technical Documentation](https://docs.zebra.com/us/en/mobile-computers/software/zebra-wpa3-ig-cisco-wlan-infrastructure/c-about-wpa3/c-wpa3-enterprise.html):** Enterprise security modes, PMF, and 192-bit configuration requirements.
- **[Zebra WPA3 Cisco WLAN Infrastructure Guide (PDF)](https://www.zebra.com/content/dam/support-dam/en/documentation/unrestricted/guide/software/zebra-wpa3-cisco-ig-en.pdf):** Deployment and configuration guidance.
