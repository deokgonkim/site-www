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

## Sectigo S/MIME certificate (CMS)

[Try CMS encryption in your browser](https://public.dgkim.net/cms/) with a sample message.

Download the certificate for your tool and send me the resulting `message.cms` file.

- [Download dgkim.cer for Windows PowerShell](/dgkim.cer) (DER)
- [Download dgkim.pem for OpenSSL](/dgkim.pem) (PEM)

Both files contain the same RSA 3072-bit certificate for `dgkim@dgkim.net`,
issued by **Sectigo Public Email Protection CA R36**. It expires on
**25 December 2027 at 23:59:59 UTC**.

To send an encrypted email, import the certificate for `dgkim@dgkim.net`
in your S/MIME-capable mail client and enable S/MIME encryption when
composing the message.

### Verify the certificate

Compare the SHA-256 fingerprint with the value below.

```text
D7:C3:BE:CB:AC:98:31:92:4B:B4:5C:E0:72:8E:0C:DC:
3D:4C:6F:95:23:58:FD:02:77:63:A8:14:EC:E0:F2:5F
```

### Windows PowerShell

Check the DER file hash against the fingerprint above, ignoring colons.

```powershell
(Get-FileHash .\dgkim.cer -Algorithm SHA256).Hash
```

Download [encrypt-envelopedcms.ps1](/encrypt-envelopedcms.ps1). It uses
.NET's `EnvelopedCms` and reads the downloaded certificate directly. Encrypt
a short message or a file and send me the resulting CMS file.

```powershell
.\encrypt-envelopedcms.ps1 -CertificatePath .\dgkim.cer -Message 'Hello' |
    Set-Content message.cms -Encoding ascii

.\encrypt-envelopedcms.ps1 -CertificatePath .\dgkim.cer -Path .\input.zip |
    Set-Content file.cms -Encoding ascii
```

To decrypt a message addressed to you, use
[decrypt-envelopedcms.ps1](/decrypt-envelopedcms.ps1) with the matching
certificate and private key in your Windows certificate store. Use
`-OutFile` to restore a binary file.

```powershell
.\decrypt-envelopedcms.ps1 -Path .\message.cms
.\decrypt-envelopedcms.ps1 -Path .\file.cms -OutFile .\restored.zip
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
