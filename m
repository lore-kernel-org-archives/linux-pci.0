Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.218.115.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529349;
	b=StuwiBACOOJyzkoN9R3S7Qdun1GtFDC6+w+8F/Ced7bcyl6jBGfI2dAe48EJ/0+5AAC5
	 4TyMcY+lIOHOltCrBlp6vn311EeLZMUlFL3D8CZsxPNu4g80maRKWOzKwdA+RcGaEcLia
	 kEvU/V3qPzfMTh3ZTAk122+l+alH2JaVop+rrWvvlzddHb59zEqcNC3IIv65awP8peDeA
	 Tya7ALXEYHmXstaA7MnxiubI0PAUYJrzWSQFPguLdFuddCzecte+nS2HQKjvLetnJ1z++
	 e+LpA21w1BP1Q0j0ElMLW03qLhGwtnV6t0qXLofSfBkhClUe9/FZ9XWwvl18MsIx1PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=8/gm9wN1wifL+18V4tx6ezDFTTwUWSNBeT6x++SePbM=;
	b=ILXvH7/r/EMef1Jw7fNb0mvdcsHZLSeMWygJTd3xQYKbD00WluHnf2OQA0r43rMlQXZb
	 zhkXURl9VklNXLggsDW6HA5pGZ25sN8AkSCftA9liqU/yw8A9dmWCrCDTHZ91kZnZiUhF
	 bsmqO0i7GzdJqXXQ/N4q52SR0bkwUV2Z8vH/lpfhNwxFsXcvkba9BP+axYT92t5/1ir8R
	 0yKUw12C9YOVAzdrmgQ7azP2RT3wE7datE3B5rTIKy6Lb+ZfG4BQDar9f9xYqZnk6CN9i
	 GdoxWRQhATX8O35OCWpdrRfqhrIwYYqTdysCqV+E+GOJKdk2ctWFugIFdbJWspKtXLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=J2ddNvMQ;
	arc=none smtp.remote-ip=34.218.115.239
Received: from pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com [34.218.115.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47496606A683;
	Tue, 29 Dec 2026 07:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47496606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=J2ddNvMQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798529349; x=1830065349;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=8/gm9wN1wifL+18V4tx6ezDFTTwUWSNBeT6x++SePbM=;
  b=J2ddNvMQKC98mpBwv4TSZP5ZMgyokCXqtcOEDepX4kHtFdOs5zYdIX6W
   t7F5z017kn0+nx26/khzKqSfs3PawKdiQacr3vsniQD6NQmd/jBcENq5T
   CagoryUiIQVhXOhxXZJGS+uloIelHDC4jcYZrLExJzbvxqm8bmse8DoSN
   nnbG3PaXGeveSO99gFOAcxES6UEZuUrPyM/Fv6qqd3rvNxMkwlPZSsCiC
   1RSszTHclEnwS6FAfl7mAQ86/rYwW0SAdkJRYiuWsgeFVttKqP53BKcbw
   qQnzb9RpvmXoHrvQbB7JHvo+44S3pC+voLPYlHjMMPPatdj0XJUo/MkpY
   Q==;
X-CSE-ConnectionGUID: 3g6cK1+pSYyTbCuOQw7rRQ==
X-CSE-MsgGUID: x2RjRU1ySjWu9AEc64DQwQ==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38167295"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-013.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:29:07 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:16988]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.54.169:2525] with esmtp (Farcaster)
 id 4ffdb039-1a76-46c2-b917-a7fbbb70b185; Tue, 29 Dec 2026 07:29:06 +0000 (UTC)
X-Farcaster-Flow-ID: 4ffdb039-1a76-46c2-b917-a7fbbb70b185
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 07:29:06 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 07:29:04 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, "Lukas
 Wunner" <lukas@wunner.de>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v4 2/2] PCI: Add quirk to ignore PME from D3 on Amazon PCIe switch ports
Date: Tue, 29 Dec 2026 09:28:54 +0200
Message-ID: <20261229072854.2096869-3-avivb@amazon.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261229072854.2096869-1-avivb@amazon.com>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261229072854.2096869-1-avivb@amazon.com>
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
X-ClientProxiedBy: EX19D031UWC001.ant.amazon.com (10.13.139.241) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

The PCIe switch ports on AWS instances (vendor 0x1d0f) advertise PME
from D3hot and D3cold but do not send it. Since commit d4c79b63d82d ("PCI:
Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")
these ports runtime suspend to D3hot on non-x86 platforms, and hotplug
events such as an ENI attach are lost.

Clear PME from D3hot and D3cold in pme_support of these ports and
recompute bridge_d3, so pci_bridge_d3_possible() keeps them out of D3.
Match the class rather than device IDs, since the device IDs of these
ports are configurable.

Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")
Cc: stable@vger.kernel.org # 7.3.x
Suggested-by: Lukas Wunner <lukas@wunner.de>
Co-developed-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Aviv Bakal <avivb@amazon.com>
---
 drivers/pci/quirks.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 7f1f47ea2ee4..df86239f5bd8 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -1476,6 +1476,21 @@ DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_AL, PCI_ANY_ID,
 DECLARE_PCI_FIXUP_CLASS_EARLY(PCI_VENDOR_ID_VIA, PCI_ANY_ID,
 				PCI_CLASS_STORAGE_IDE, 8, quirk_no_ata_d3);
 
+/*
+ * Amazon 1d0f PCIe switch ports (e.g. 1d0f:cec2) on AWS instances
+ * advertise PME# from D3hot and D3cold but never assert it, so hotplug
+ * events on a port in D3 are lost. bridge_d3 was computed in
+ * pci_pm_init(), so recompute it after dropping the D3 bits.
+ */
+static void quirk_no_pme_d3(struct pci_dev *pdev)
+{
+	pdev->pme_support &= ~((PCI_PM_CAP_PME_D3hot | PCI_PM_CAP_PME_D3cold) >>
+				PCI_PM_CAP_PME_SHIFT);
+	pdev->bridge_d3 = pci_bridge_d3_possible(pdev);
+}
+DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMAZON, PCI_ANY_ID,
+			      PCI_CLASS_BRIDGE_PCI, 8, quirk_no_pme_d3);
+
 /*
  * This was originally an Alpha-specific thing, but it really fits here.
  * The i82375 PCI/EISA bridge appears as non-classified. Fix that.
-- 
2.50.1

