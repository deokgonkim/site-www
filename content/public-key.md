---
title: "Public encryption key"
description: "Download Deokgon Kim's public X.509 certificate for CMS encryption."
draft: false
---

To send me an encrypted message or file, download my public certificate and
use it to encrypt your content. Send me the resulting `message.cms` file.

- [Download dgkim.cer for Windows PowerShell](/dgkim.cer) (DER)
- [Download dgkim.pem for OpenSSL](/dgkim.pem) (PEM)

Both files contain the same self-signed RSA 3072-bit certificate for
document encryption (CN=dgkim). It expires on **21 December 2027 at 23:30 UTC**.

## Verify the certificate

Before sending sensitive information, confirm this SHA-256 fingerprint
with me through a separate trusted channel.

```text
39:CC:40:F2:0A:B1:94:29:DD:E3:11:34:93:AF:7A:54:
1E:67:9E:98:8F:B2:EF:F5:63:D8:00:D3:AF:39:16:A0
```

## Windows PowerShell

Check the DER file hash against the fingerprint above, ignoring colons.

```powershell
(Get-FileHash .\dgkim.cer -Algorithm SHA256).Hash
```

Encrypt a short message using the downloaded certificate directly.

```powershell
Protect-CmsMessage -To .\dgkim.cer -Content 'Hello' |
    Set-Content message.cms -Encoding ascii
```

## OpenSSL

Check the certificate fingerprint.

```sh
openssl x509 -in dgkim.pem -noout -fingerprint -sha256
```

Encrypt a file, replacing `message.txt` with your file name.

```sh
openssl cms -encrypt -aes256 -binary -outform PEM \
    -in message.txt -out message.cms dgkim.pem
```
