param(
    [Parameter(Mandatory)][string]$CertificatePath,
    [Parameter(Mandatory, ParameterSetName='Text')][string]$Message,
    [Parameter(Mandatory, ParameterSetName='File')][string]$Path
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Security

$certPath = (Resolve-Path -LiteralPath $CertificatePath).ProviderPath
$cert = [Security.Cryptography.X509Certificates.X509Certificate2]::new($certPath)

if ($PSCmdlet.ParameterSetName -eq 'File') {
    $bytes = [IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $Path).ProviderPath)
} else {
    $bytes = [Text.Encoding]::UTF8.GetBytes($Message)
}

$content = [Security.Cryptography.Pkcs.ContentInfo]::new($bytes)
$algorithm = [Security.Cryptography.Pkcs.AlgorithmIdentifier]::new(
    [Security.Cryptography.Oid]::new('2.16.840.1.101.3.4.1.42')
)
$cms = [Security.Cryptography.Pkcs.EnvelopedCms]::new($content, $algorithm)
$cms.Encrypt([Security.Cryptography.Pkcs.CmsRecipient]::new($cert))

'-----BEGIN CMS-----'
[Convert]::ToBase64String($cms.Encode(), [Base64FormattingOptions]::InsertLineBreaks)
'-----END CMS-----'
