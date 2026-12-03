Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309488;
	b=U/aHHm9jkOvdmrbBPUKjcoWk0Exc8k0+OKrVFVjCMGn8+HC/60bynGRgaVuaj27WhQgz
	 PYcR7BNFQW49xHt9naJbWg2Avk4m7QpBwPjwM2ML5NdAPx2lAtDH+Q/GcMmCXXN0u8Ooy
	 1+2FfiDK/q8gTjifEa+elnOeY6ebbBIQ1RTfNK0sGJSrENGkMSb4pKnpPEOyo28JvkHTA
	 Q9kojhHVubVoXJu2RNIiRqWorB6XhFPNrpaSRflyLoFvJVEBjXEerygeq/vAYJ/yKMvEp
	 HZ4ruG3dhg3DhEbaYiiX3nO7Y7bRqdnKMhxbRnzInNU7KpPGfVqrv169z95MLH3ciNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
	b=JYlS0LSV1PFwT1u7fBdhXK/Zn9UY0p+kY+lWH2Daw9xAiJzqhDq+mtWd6X5cze5bl6V1
	 bZQrvygRsyMH/gQ1u61hiBqzHCBnPYvZ7EhoGFjjUw27Ax3OkPxZGbIom6jjKrz4jy1hZ
	 VPSWKTIjN1RyA3efU5KocuvV7PnwA1Dc/C6gYBzfkJ7eR2yktbLzi3afwDZch3i2trmPJ
	 FS5OKnwJBsLclmu+Q1D5jN9G9AEcjFh7eCKvTuY1tnA1iBB9zNDjrB9ymIvdQob3STWor
	 A1eraP8ELEO4ep6dX9IBlw2uMEr63CzhGoPr/sSqA08JQuu7o0xtCWgNXTdSCqianiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGZplFIX;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A64606A32C
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 14:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85A64606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jGZplFIX
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so9835517b3a.3
        for <linux-pci@vger.kernel.org>; Thu, 03 Dec 2026 06:51:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309488; x=1796914288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=jGZplFIXGZDL5JdS+uZoiSgoEIhC86lpCyk/zlDRk/kE/VJYUd9algMvIqZAiDiBX8
         hJJLceBT7htLbZV17bsFNoO2zfHARmdUgLptpQttdEqVh1FBEj1BbbJ/iHdH+r9Q/yrO
         KnOtuLVvJAvk5WAj+2LglXKjvhAD+KMRa9ECUPPMvZuYg3DEAoXIlfK6g+A0x2QcGEcf
         qiJN2OrRQK2wgLc7aVc0o4KFnehbrV0m7cSzyow6332CehHhKS90ahnBJcWc8tTm7Mwr
         oxgCYqLOW6IRFaclZFQUSfba8PrHJO6czOC9oFObWkWKDssHFIMbVQKZpY/u/SEN3bFD
         RoEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309488; x=1796914288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6X43hjraSQJsNTIAeZaJPdApkvxxSdmPVfI7Nt3dAsA=;
        b=AI9f83IDOIjqR8nibfcX18lklkqhhLtwYdsbFhsO7Q+YwmPc820M3SIme4Cq6+PHyt
         1YERkz2Y/ow2SyrB6hzzgCVApNc7a5rsFCztdGf8BqOqhxaxkuPPFV3Hd3zi+soUVA+Q
         CGdJTPfGIqTGmwQpBnVX4lpaBBQia140XU9abHQ6UWjtA+zJKsuiO+potOaPFrfk8uHU
         dpiOro4Fa2mp09jlrYcVnv75ycAZTdbzErwS/twbO5Jy5MdASGcDUeyIard0SaGGDHC4
         9G6lGZsjSLCicCIAeU4t+E6Ykq1n3GNHtLAkcYAYC4tGlBfHNtOfy32/0guX0Sx66BlD
         zbog==
X-Forwarded-Encrypted: i=1; AL+hErFxDk29XOQOr0dITu5s0ct9C7fz9qw/0J2B+oS3ah3Hk+4do4rX6ZDCBY+IpncUpSluulJR6CvdAkk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hjGbit4ZKVrrbV5Sbaz8wrKrrzY+JbovBIIKIYeco0aKKkHIp
	PYSzUoqRD1A1yEytPgIWG6dIBqeljP7grZhnBdOfwiWLnH25UkUY9HY=
X-Gm-Gg: AZFdTZfLIGrRswftGZNST8c0a2erT0qs28ZH9J00kgyFtT2EbzoVJ85UclOGXl4ihsz
	ugQB6z2OYaNvPPW+3eBD1bdCNz9bk/FScbcsVEe04B1JcrsiA2TXbbWeshC4LMslxfeZNHJase0
	jZEc8dMW3Ilpe73ZiaviQEkipC7X241Db0OoWBkGkzZu2R07e/9aDAOFZosFMlsBxFOl7yZ4SZ0
	Tla0OkE9E/zOzgfq/t1taobcS6qF6J2TdeqpAeCo0hRvmU6+brT5TaiHaKtc7db3qjMHxgfGMvO
	JiWiZ51AC4UndvnkBSyGYV+8vcO0NtBntr33//t8sjWABho5GoDGrVyswSlPyLiW+fAxMA2jqr7
	RRPXa9QO5Kp6St64XwdauWAYeJ03HNLnPchWMZHqaHtVXX5vquZsAHNWA+7OXxpoxGopU7BCkay
	GbitHZwbNu5P1F2BGg+DCsI115Uj2YzftaYPKjH0K+ETfgxPvFmvZ0rxyYTP/c6yfnmrEHC8lFt
	L6W4B8gT2SnDmApbpJWNJ9gwp296n0fIN21dteqT0WJFY2WmIft98U/Qzc9hqV0xhK/dqh/sNYZ
	UJnhEeHw8rhFwWakBtYPBx/4pAepDdKmOme7o4gl/NAO4ucnhMWLOjjBKZPciItL+z9F
X-Received: by 2002:a05:6a00:8a09:b0:8dc:926f:26e8 with SMTP id d2e1a72fcca58-8dc926f339cmr2077633b3a.10.1796309487677;
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cdfbe269b9sm18114545b3a.20.2026.12.03.06.51.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 06:51:27 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Sergio Paracuellos <sergio.paracuellos@gmail.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] PCI: mt7621: Release port reset controls on host registration failure
Date: Thu,  3 Dec 2026 22:51:20 +0800
Message-ID: <179630907465.68028.13430770028885227002.mt7621-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

mt7621_pcie_parse_port() takes an exclusive reset control for each
root port. If pci_host_probe() fails, mt7621_pcie_probe() returns the
error from mt7621_pcie_register_host() without releasing the reset
controls for the ports on pcie->ports. A subsequent probe can then
fail to acquire those controls.

Use the existing remove_resets path on host registration failure to
release the controls and return the original error.

Fixes: 2bdd5238e756 ("PCI: mt7621: Add MediaTek MT7621 PCIe host controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Drop the change to the device tree parsing error path, as requested
  by Sergio Paracuellos.

v1: https://lore.kernel.org/r/rc-b1-20261110-vc-184-61b6257957f3@gmail.com/
Review: https://lore.kernel.org/r/CAMhs-H_Yd4L9jyYvH+BJy5BDSPO8AQy6X5vFFaR50eqS_UxAkw@mail.gmail.com/

 drivers/pci/controller/pcie-mt7621.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/pcie-mt7621.c b/drivers/pci/controller/pcie-mt7621.c
index 79f973f8a605..9ee0961ef050 100644
--- a/drivers/pci/controller/pcie-mt7621.c
+++ b/drivers/pci/controller/pcie-mt7621.c
@@ -510,7 +510,11 @@ static int mt7621_pcie_probe(struct platform_device *pdev)
 		goto remove_resets;
 	}
 
-	return mt7621_pcie_register_host(bridge);
+	err = mt7621_pcie_register_host(bridge);
+	if (err)
+		goto remove_resets;
+
+	return 0;
 
 remove_resets:
 	list_for_each_entry(port, &pcie->ports, list)

base-commit: 630059a5a632377b9b7b487baccde92b7ae1dd47
