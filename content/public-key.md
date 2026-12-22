---
title: "Public encryption keys"
description: "Download Deokgon Kim's OpenPGP public key or X.509 certificate to encrypt messages and files."
draft: false
---

Use my OpenPGP key with GPG or my X.509 certificate with Windows PowerShell
or OpenSSL. Before sending sensitive information, confirm the fingerprint
with me through a separate trusted channel.

## OpenPGP (GPG)

[Download dgkim.asc](/dgkim.asc) (ASCII-armored public key for `dgkim@dgkim.net`)

[Try GPG encryption in your browser](https://public.dgkim.net/gpg/) with a sample message.

Check the primary key fingerprint before importing the key.

```sh
gpg --show-keys --fingerprint dgkim.asc
```

The primary key fingerprint should match this value.

```text
CC7A 2D95 FE2E 6612 70D0  F836 B74C 119E 0ADF 6438
```

Import the verified key and encrypt your file. Replace `message.txt` with
your file name and send me `message.gpg`.

```sh
gpg --import dgkim.asc
gpg --output message.gpg --encrypt --recipient CC7A2D95FE2E661270D0F836B74C119E0ADF6438 message.txt
```

## X.509 certificate (CMS)

[Try CMS encryption in your browser](https://public.dgkim.net/cms/) with a sample message.

Download the certificate for your tool and send me the resulting `message.cms` file.

- [Download dgkim.cer for Windows PowerShell](/dgkim.cer) (DER)
- [Download dgkim.pem for OpenSSL](/dgkim.pem) (PEM)

Both files contain the same self-signed RSA 3072-bit certificate for
document encryption (CN=dgkim). It expires on **21 December 2027 at 23:30 UTC**.

### Verify the certificate

Compare the SHA-256 fingerprint with the value below.

```text
39:CC:40:F2:0A:B1:94:29:DD:E3:11:34:93:AF:7A:54:
1E:67:9E:98:8F:B2:EF:F5:63:D8:00:D3:AF:39:16:A0
```

### Windows PowerShell

Check the DER file hash against the fingerprint above, ignoring colons.

```powershell
(Get-FileHash .\dgkim.cer -Algorithm SHA256).Hash
```

Encrypt a short message using the downloaded certificate directly.

```powershell
Protect-CmsMessage -To .\dgkim.cer -Content 'Hello' |
    Set-Content message.cms -Encoding ascii
```

### OpenSSL

Check the certificate fingerprint.

```sh
openssl x509 -in dgkim.pem -noout -fingerprint -sha256
```

Encrypt a file, replacing `message.txt` with your file name.

```sh
openssl cms -encrypt -aes256 -binary -outform PEM \
    -in message.txt -out message.cms dgkim.pem
```
