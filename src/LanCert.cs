using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Security.Cryptography;
using System.Security.Cryptography.X509Certificates;
using IO = System.IO;

// Tự tạo chứng chỉ HTTPS tự ký cho IP LAN, lưu lại để lần sau điện thoại không phải chấp nhận lại.
static class LanCert
{
    public static string Dir => IO.Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData), "HACHIHI AIR");

    public static X509Certificate2 LoadOrCreate(IEnumerable<IPAddress> ips, string? dir = null)
    {
        dir ??= Dir;
        IO.Directory.CreateDirectory(dir);
        var pfx = IO.Path.Combine(dir, "lan-auto.pfx");
        var meta = IO.Path.Combine(dir, "lan-auto.ips");
        var list = ips.Select(i => i.ToString()).Distinct().OrderBy(x => x, StringComparer.Ordinal).ToArray();
        var want = string.Join(",", list);
        try
        {
            if (IO.File.Exists(pfx) && IO.File.Exists(meta) && IO.File.ReadAllText(meta).Trim() == want)
            {
                var c = X509CertificateLoader.LoadPkcs12FromFile(pfx, null, X509KeyStorageFlags.DefaultKeySet);
                if (c.NotAfter > DateTime.Now.AddDays(30)) return c;
                c.Dispose();
            }
        }
        catch { /* tạo lại */ }

        using var rsa = RSA.Create(2048);
        var req = new CertificateRequest("CN=HACHIHI AIR", rsa, HashAlgorithmName.SHA256, RSASignaturePadding.Pkcs1);
        var san = new SubjectAlternativeNameBuilder();
        san.AddDnsName("localhost");
        foreach (var s in list) san.AddIpAddress(IPAddress.Parse(s));
        san.AddIpAddress(IPAddress.Loopback);
        req.CertificateExtensions.Add(san.Build());
        req.CertificateExtensions.Add(new X509BasicConstraintsExtension(false, false, 0, true));
        req.CertificateExtensions.Add(new X509KeyUsageExtension(X509KeyUsageFlags.DigitalSignature | X509KeyUsageFlags.KeyEncipherment, true));
        req.CertificateExtensions.Add(new X509EnhancedKeyUsageExtension(new OidCollection { new Oid("1.3.6.1.5.5.7.3.1") }, true));
        using var tmp = req.CreateSelfSigned(DateTimeOffset.UtcNow.AddDays(-1), DateTimeOffset.UtcNow.AddDays(365));
        var bytes = tmp.Export(X509ContentType.Pfx);
        try { IO.File.WriteAllBytes(pfx, bytes); IO.File.WriteAllText(meta, want); } catch { }
        return X509CertificateLoader.LoadPkcs12(bytes, null, X509KeyStorageFlags.DefaultKeySet);
    }
}
