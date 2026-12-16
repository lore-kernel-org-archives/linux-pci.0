Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422693;
	b=m2FJSpN/G5PaLMuLQaas8nvmNHlvvJ/lNA53eSqFl9e/6z3y3Ox2e8DS9IKTQW88IT8t
	 e2pOxGdmeHLKsqTnH2ehQYBEo6HmhjKFHCDGVUtUPPN380vDtMTuEBgE8UAfP0cjJcBO2
	 j60pHs5H8WGOBBt/1qXUCB8EX2Rd6iBno0JIBWumOqaTUvrI2IznAL3Wx+wIwedAO8anj
	 eSVUuygldcxlvGUDE5aFi6kXP8Xit//u8uWcOhT3tkc92vMoVDCTb0sdhfv3PKxythOfC
	 j+qO8sDSW7p+sUa7NC/601U36SW6VHmJVqiqhLNKYy1skPtRgurnVDzLu3E497t//AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422693;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=gcB/BZmnbvfD1ImLy8OplOHuFjRY50IO15MuGamBUWs=;
	b=lK5ksMD6AB2VjeYedj2cEdmbw+rfTJFXDgnRY3+PUaf8EBD0meJyj0+Y05su30nGbUaE
	 P0KrfTm8Fd5z2Ajw6vZNIDHfrWjThxL8msR4gydnFipJxI9BoLB7mL2Un7Q+q7LEahzVs
	 WrFAsZgSbKvWZINve30K50rcEaHOowrXRZTsRkLxrbiscvJ9mI28bX/5Mc9lAMKRB42l8
	 ClWr2fgI7P55Y02sCLqz8cQrCkfB3pmwHgdiSLYghjGhcS5n9kaw0b+4nr2GSvyefvND8
	 zkrLZ/5QASxBxS6RUzBqyC2zM95vBJtlkXL8B5NmwCvoEOOab6vxmtTJdWEAB5f6G3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=V8tD2ex7;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE48360A262E;
	Wed, 16 Dec 2026 12:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE48360A262E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=V8tD2ex7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797422692; x=1828958692;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=gcB/BZmnbvfD1ImLy8OplOHuFjRY50IO15MuGamBUWs=;
  b=V8tD2ex7h/BQlch7Z1z8KFgyh87WJEQakIq+Um0RDN2It0dN4c9r7c25
   nOYR5uBkzeHcyCYzjeV0+Trhb2Qv4NaPsfTOltTJ+DQe3X0jMcSqQEfyw
   j8fw7cp+QEZa8vCaqDN7G4rty0eBvtQJHNotFvmO3rFLD4ltYneTFt71x
   MZ/v/r2M0Q//XxKMMvN7wEoZabOOh+WFd4T3l+PqTUnZQBHQ7kl/VZeLp
   W+GCtdlJq3b6IzIcxC9a8rMOySxFcnwb2HMWz50GSMETdegU++++7lB89
   Kt//1fhHlgQoJMUckOvsdTtoRorX/MG/cTKnYO+vBTryX7vwsHJj4MGND
   g==;
X-CSE-ConnectionGUID: nhT2+WT6SwaRnxUnYgTAjw==
X-CSE-MsgGUID: 0TPlSh2USTWbYJtpdaFVSA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36962166"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:04:50 +0000
Received: from EX19MTAUWC002.ant.amazon.com [205.251.233.51:5023]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id b609554c-c9f0-4648-b0aa-03204c0f9dce; Wed, 16 Dec 2026 12:04:50 +0000 (UTC)
X-Farcaster-Flow-ID: b609554c-c9f0-4648-b0aa-03204c0f9dce
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC002.ant.amazon.com (10.250.64.143) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:49 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:48 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, "Lukas
 Wunner" <lukas@wunner.de>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v3 3/3] PCI: Add quirk to ignore PME from D3 on Amazon PCIe switch ports
Date: Wed, 16 Dec 2026 14:04:36 +0200
Message-ID: <20261216120436.3025160-4-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216120436.3025160-1-avivb@amazon.com>
References: <20261216120436.3025160-1-avivb@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWC003.ant.amazon.com (10.13.139.252) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The PCIe switch ports on AWS instances (vendor 0x1d0f) advertise PME
from D3hot and D3cold but do not send it. Since commit d4c79b63d82d ("PCI:
Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")
these ports runtime suspend to D3hot on non-x86 platforms, and hotplug
events such as an ENI attach are lost.

Set no_pme_d3 on these ports, so pci_pm_init() ignores their PME from
D3 and pci_bridge_d3_possible() keeps them out of D3. Match the class
rather than device IDs, since the device IDs of these ports are
configurable.

Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")
Cc: stable@vger.kernel.org # 7.3.x
Co-developed-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Aviv Bakal <avivb@amazon.com>
---
 drivers/pci/quirks.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 7f1f47ea2ee4..0d28db32759b 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -1476,6 +1476,20 @@ DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_AL, PCI_ANY_ID,
 DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_VIA, PCI_ANY_ID,
 				PCI_CLASS_STORAGE_IDE, 8, quirk_no_ata_d3);
 
+/*
+ * Amazon 1d0f PCIe switch ports (e.g. 1d0f:cec2) on AWS instances
+ * advertise PME# from D3hot and D3cold but never assert it, so hotplug
+ * events on a port in D3 are lost. pci_pm_init() reads PME_Support
+ * after the EARLY fixups, so mark the ports here and let pci_pm_init()
+ * drop the D3 bits.
+ */
+static void quirk_no_pme_d3(struct pci_dev *pdev)
+{
+	pdev->no_pme_d3 = 1;
+}
+DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_AMAZON, PCI_ANY_ID,
+			      PCI_CLASS_BRIDGE_PCI, 8, quirk_no_pme_d3);
+
 /*
  * This was originally an Alpha-specific thing, but it really fits here.
  * The i82375 PCI/EISA bridge appears as non-classified. Fix that.
-- 
2.50.1

