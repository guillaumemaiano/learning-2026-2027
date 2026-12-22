## Encryption Fundamentals & Algorithms

* **Core Terms**
  * **Encryption:** Converting readable data into an encoded format.
  * **Cipher:** An algorithm that performs encryption.
  * **PKI (Public Key Infrastructure):** Framework securing online information exchange and digital certificates.

* **Encryption Types**
  * **Symmetric:** Uses one shared secret key for encryption and decryption; fast, requires secure key exchange.
  * **Asymmetric:** Uses a key pair (public key to encrypt, private key to decrypt); slower, handles key exchange and identity well.
  * **Hybrid Use (Standard Practice):** Web apps often use asymmetric encryption for initial handshakes/credentials, then switch to symmetric encryption for session throughput.

* **Key Length Trade-offs**
  * Longer keys increase brute-force resistance (trial-and-error guessing) at the cost of higher compute/latency.

* **Common Algorithms**
  * **Symmetric:**
    * **3DES (Triple DES):** Block cipher applying DES three times (effective 168-bit key from 56-bit DES keys); legacy/backwards-compatibility only due to throughput/security limits.
    * **AES:** Modern standard (128-, 192-, or 256-bit keys); strong resistance to brute-force attacks.
  * **Asymmetric:**
    * **RSA:** Early public/private key algorithm (commonly 1,024, 2,048, or 4,096 bits) for sensitive data and key exchange.
    * **DSA:** NIST asymmetric standard (e.g., 2,048-bit) used alongside RSA in PKI contexts.

* **Key Generation & Patching**
  * **OpenSSL:** Open-source CLI tool for generating keys and verifying PKI certificates (among alternatives).
  * **Patch Discipline:** Unpatched libraries carry severe risk—e.g., the **Heartbleed** bug (2014) exposed application memory until patched.

* **Design & Compliance**
  * **Kerckhoff’s Principle (Security by Obscurity):** A system should remain secure even if its algorithm is public; only the key must stay secret. Custom/secret algorithms frequently fail once scrutinized.
  * **Regulatory Alignment:** Frameworks and mandates such as **FIPS 140-3** and **GDPR** govern cryptographic/data handling expectations for partner and regulatory trust.

## Hashing Fundamentals, Algorithms & Password Protection

* **Hashing Basics**
  * Converts variable-size input into a fixed-size, irreversible digest to verify data integrity and authenticity.
  * **MD5:** Early 1990s algorithm producing a 128-bit digest (32 hex characters); deprecated/vulnerable to collision attacks (distinct inputs producing the same hash).

* **SHA Family (NIST)**
  * Includes **SHA-1** (legacy/weak) and the **SHA-2** family (**SHA-224, SHA-256, SHA-384, SHA-512**).
  * Larger digest sizes (e.g., SHA-256+) improve collision resistance and reduce spoofing/impersonation risk.

* **Password Hardening & Salting**
  * Hashing credentials avoids plaintext exposure during database breaches, but unsalted hashes remain vulnerable to precomputed lookup/rainbow tables.
  * **Salting:** Appending a unique, random value per input prior to hashing produces distinct digests for identical passwords, defeating rainbow tables.
