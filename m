Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.121.32.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513966;
	b=0ZGBT84v5+USBm7xQWZZUdL8VJQyonAyhDYL+SfQWW8sySWOccQWTvDf0He8BUWJduT7
	 YpEzLQ71ViLum5s/FYkb1E9DAwagUVJx2ycVdIcg9jVGb0QvSq84bH69MpwkRh9E2BOan
	 S9uOezBH0ADTBAXgkVzshnvOLx9eOFaA9dQZLIxktpXJu9o2ZAsDKd3z6Wt/dVaMRr744
	 oK+SJ5lZmBq88ksJhmVt0sBgf35eM0AHE2lYkoS7siKNTwfya+tw07wr06gVuMoQBnl+d
	 5TjNVLacPpyO2Q6hImrd+PoJcTNyzkGWdrwXD+i7GfeIeKZf4twceo7ftnBoqF33gZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513966;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:Received:DKIM-Filter:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2MVi7dRKHBThF0H1srlCGj4odpyk52W9dVrbwmeHqsI=;
	b=Su1Tt7CdBYQmTK2xrLdUJZB6MgPJiC2bGkWmNbCDT6u6hv2QbtiDy5c/8H9qZmv/ZHiY
	 xFKSSBwiJJ9nR6ggijjJ2uRFNxQPqxoDPwARsm3pccJn9R0AFCz4PNtOrGYehozxVYT/E
	 tq9ZimkUtdYUmXcwnD38LhTzpRmFbBSTH1EpRCFXIXIcaSOIS9DMi0rw4RFdlfrQLx+wM
	 9R2Czq3BDAy6qlf8W0+p+ckOVC9WCn+IuJrvoAFjsg16bZdxqwcfP5NE/x9ZEexYXQgYi
	 Bed66qqpjrPNgjGHCBYhZZUG4oVBJfUFZoYlppm8FqliSsXRDCz7Wjo4dSopbezfR+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=T1+h3sWl;
	arc=none smtp.remote-ip=92.121.32.55
Received: from inva130.nxp.com (inva130.nxp.com [92.121.32.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5BF0606A332;
	Thu, 17 Dec 2026 13:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5BF0606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=nselector2 header.b=T1+h3sWl
Received: from localhost (localhost [127.0.0.1])
	by inva130.nxp.com (Postfix) with ESMTP id 705676000F1B;
	Thu, 17 Dec 2026 14:26:04 +0100 (CET)
X-Virus-Scanned: amavis at nxp.com
Received: from inva130.nxp.com ([127.0.0.1])
 by localhost (inva130.nxp.com [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ggz_btaa4P7; Thu, 17 Dec 2026 14:26:01 +0100 (CET)
Received: from inva024.eu-rdc02.nxp.com (inva024.eu-rdc02.nxp.com [134.27.226.22])
	by inva130.nxp.com (Postfix) with ESMTP id 087D86000F29;
	Thu, 17 Dec 2026 14:26:01 +0100 (CET)
DKIM-Filter: OpenDKIM Filter v2.11.0 inva130.nxp.com 087D86000F29
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com;
	s=nselector2; t=1797513961;
	bh=2MVi7dRKHBThF0H1srlCGj4odpyk52W9dVrbwmeHqsI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=T1+h3sWlYZ6L55jK2BUO63A1qgbs2bbfIkyTjGh3Z2QFJxaA30yuxV9+vJgcpeuNJ
	 xhAnOyReIRPntVKGn2PrBVRHG/WmGDtXaOTswWHPxVJKlZHe8KkyPXwOFdT4WlbEAP
	 4Bi/D8FxxKt8nJxY5xqwDHaed3oIrY0L0dqGSGYwzbndITGxGvcZBE9YqnQT5TEXhg
	 Ck1eZGZhIJ7lY+YrQhSVtMzJzvxGKLaQ79+gfM4ZJCLyKPy6ND/JUVy3LH/iXkFSnY
	 GoBw8dfJf5o02mqFiDgn+bxLvLYoz3QF7edGGEKXLX2nyyTDvqqN5gcj88EfbfUYnk
	 Ehw/+O62NJBFA==
Received: from lsv15141.swis.ro-buh01.nxp.com (lsv15141.swis.ro-buh01.nxp.com [10.162.246.138])
	by inva024.eu-rdc02.nxp.com (Postfix) with ESMTP id 194CA20316;
	Thu, 17 Dec 2026 14:26:00 +0100 (CET)
From: Claudiu Manoil <claudiu.manoil@nxp.com>
To: linux-pci@vger.kernel.org,
	netdev@vger.kernel.org
Cc: bhelgaas@google.com,
	vladimir.oltean@nxp.com,
	wei.fang@nxp.com,
	xiaoning.wang@nxp.com,
	imx@lists.linux.dev,
	s32@nxp.com
Subject: [PATCH net-next v2 1/2] PCI: Add reset quirk for NXP ENETC v4 VFs (erratum ERR053454)
Date: Thu, 17 Dec 2026 15:25:57 +0200
Message-Id: <20261217132558.2526772-2-claudiu.manoil@nxp.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
References: <20261217132558.2526772-1-claudiu.manoil@nxp.com>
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

On NXP ENETC v4 devices with a hardware coherent interconnect (currently
only S32N7), a VSI FLR loads the Station Interface Buffer Cache
Attribute Register (SIBCAR, offset 0x40) and the Station Interface
Command Cache Attribute Register (SICCAR, offset 0x48) with the reset
values from the register map, instead of the values programmed in the
corresponding IERB registers. With the wrong cache attributes the DMA
accesses of the VF do not match the coherency setup of the interconnect
and the VF does not work.

This is erratum ERR053454. The workaround is to read SIBCAR and SICCAR
before the FLR and write the values back after it. The registers are
not applicable on devices with a non-coherent interconnect, so restoring
them there has no effect.

Implement the workaround as a device-specific reset method, so that it
applies to every VF reset that goes through the PCI core, including VFIO
device assignment and the sysfs "reset" attribute, where the host has no
ENETC driver bound to the VF.

The quirk matches the ENETC VF device ID and revision 4 only. PFs are
not affected, because a PSI FLR loads the IERB values.

Signed-off-by: Claudiu Manoil <claudiu.manoil@nxp.com>
---
 drivers/pci/quirks.c | 43 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 6ecc38b4b3c7..eab66a1fb4c9 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -4380,6 +4380,47 @@ static int reset_qualcomm_modem(struct pci_dev *pdev, bool probe)
 	return 0;
 }
 
+#define PCI_DEVICE_ID_NXP_ENETC_VF	0xef00
+#define NXP_ENETC_REV4			0x4
+#define NXP_ENETC_SIBCAR		0x40
+#define NXP_ENETC_SICCAR		0x48
+
+/*
+ * NXP ENETC v4 VFs (erratum ERR053454): a VSI FLR loads SIBCAR and SICCAR,
+ * the VSI buffer and command BD ring cache attribute registers, with the
+ * register map reset values instead of the values programmed in the IERB.
+ * Save both registers before the FLR and restore them afterwards.
+ */
+static int reset_nxp_enetc4_vf(struct pci_dev *pdev, bool probe)
+{
+	u32 sibcar, siccar;
+	void __iomem *bar;
+	int ret;
+
+	if (pdev->revision != NXP_ENETC_REV4)
+		return -ENOTTY;
+
+	if (probe)
+		return pcie_reset_flr(pdev, PCI_RESET_PROBE);
+
+	bar = pci_iomap(pdev, 0, NXP_ENETC_SICCAR + sizeof(u32));
+	if (!bar)
+		return -ENOMEM;
+
+	sibcar = ioread32(bar + NXP_ENETC_SIBCAR);
+	siccar = ioread32(bar + NXP_ENETC_SICCAR);
+
+	ret = pcie_reset_flr(pdev, PCI_RESET_DO_RESET);
+	if (!ret) {
+		iowrite32(sibcar, bar + NXP_ENETC_SIBCAR);
+		iowrite32(siccar, bar + NXP_ENETC_SICCAR);
+	}
+
+	pci_iounmap(pdev, bar);
+
+	return ret;
+}
+
 static const struct pci_dev_reset_methods pci_dev_reset_methods[] = {
 	{ PCI_VENDOR_ID_INTEL, PCI_DEVICE_ID_INTEL_82599_SFP_VF,
 		 reset_intel_82599_sfp_virtfn },
@@ -4398,6 +4439,8 @@ static const struct pci_dev_reset_methods pci_dev_reset_methods[] = {
 	{ PCI_VENDOR_ID_QCOM, 0x0308, reset_qualcomm_modem }, /* SDX62/SDX65 modems */
 	{ PCI_VENDOR_ID_QCOM, 0x1103, reset_qualcomm_wlan },  /* WCN6855 WLAN */
 	{ PCI_VENDOR_ID_QCOM, 0x1107, reset_qualcomm_wlan },  /* WCN7850 WLAN */
+	{ PCI_VENDOR_ID_PHILIPS, PCI_DEVICE_ID_NXP_ENETC_VF,
+		reset_nxp_enetc4_vf },
 	{ 0 }
 };
 
-- 
2.34.1

