Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422691;
	b=cgEvfH2BAxWi1vdF3R4wS63UIXfXGMfcKUewJFc0XwF9MltUa/al7jeij5vX7xaes/Ey
	 M6VJb9dStaU2VSG+rMMPmqktLN/TYiPej4hwpdKPWFwd4DtOJEkktw5D1f2jQ5lv9lucN
	 RnvvTi8gmi+3fqxoQj29l65j4Ff2HvNDWo+eJC9+G6QoS5py5FG3DvjswrVM9fSSnrI9p
	 ZNsoAi0thHCEyl9xVoczPaHOkm8AHefvSTA1ysZUR/BSbk84YS5+RFV0BeZVWpL9MSan0
	 xdJ/+/uiK0Fd9zSforbDrKsa5z5EdyK8ZIEXgIpL5ZbjIlPfkIXcN3La0uARq0hc8jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422691;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=WC3025YmPBQztS8lRbYqVqr3exbnqXlXP3yMi9tqwQE=;
	b=4pk8mrwqGwnZtA6UN3CCWzrAGPirIgc/jR/ZP1HpsE5LbJWD5btjN80mSMOpZO6oaNLd
	 mYIv8t6y4LDnun1PJFZgBz4fg5Sn6fTbYBMTg2H/AY+BnJO3zkTC55CiUN6r3+neCEIO8
	 VSQhUcKAYvFNYwP1gUbxPh4R7XyWYpElRRRoKJWTfh/mMRGkUakzlAhUcfhrJVNcNEby9
	 JgmJQb0cdqs+0H6rGpqGEk2U8AAPEm0S97FeKc9YPQTCCym1saMq2394jW/HqiT3QxDFE
	 AFS1lUNH8w5XroUd8Uc0UzQuo4mUDKvuDBhd9WqzRdtLIhrlJtQrRJnkjJsQZkOslrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=F7GxgOVL;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE09606A68F;
	Wed, 16 Dec 2026 12:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE09606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=F7GxgOVL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797422691; x=1828958691;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=WC3025YmPBQztS8lRbYqVqr3exbnqXlXP3yMi9tqwQE=;
  b=F7GxgOVL+N4hdp6QnGjjzYVpqYP7PJ3SbqPUorzze3o3EEPY3E1i8DXV
   gKmcnuUjPtfzRoLwZpEWiVnxPR8N+gCgTdao+/fPPGw8+FqSAr0rpdzH/
   k8ModCCtCa8flwwHa8jQT3dpJX4OoAvruBYKfqXfNVbDRSKAPh1V7/D5C
   HI1B+Hu38Ep5ZZof4PQgID2nuf+PNyAQ5oq2bHrLliPGjq5jW8py5TTvA
   h4NSi0mov9HgZtQ4tGkN1/anu7kwsF3qU79cqRgIP6uzc/tJeg5rTScwO
   fIMG4zeskG54ww4e+wPA1TVT908/mKUilnMWK2wDdprq1dqAhmN+f+Zkw
   w==;
X-CSE-ConnectionGUID: //DzoxJ7QumtV+KfojOPIw==
X-CSE-MsgGUID: sAGHLrVEQRutrIGzAQn14g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36660750"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:04:48 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:7306]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.249:2525] with esmtp (Farcaster)
 id ef218a60-27b5-49cc-9154-5b1ef7f429b4; Wed, 16 Dec 2026 12:04:48 +0000 (UTC)
X-Farcaster-Flow-ID: ef218a60-27b5-49cc-9154-5b1ef7f429b4
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:48 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:46 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, "Lukas
 Wunner" <lukas@wunner.de>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v3 2/3] PCI/PM: Let EARLY fixups mark PME from D3hot/D3cold as broken
Date: Wed, 16 Dec 2026 14:04:35 +0200
Message-ID: <20261216120436.3025160-3-avivb@amazon.com>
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

Some devices advertise PME from D3hot or D3cold but do not send it.
pci_pm_init() reads PME_Support after the EARLY fixups and computes
bridge_d3 from it, so a FINAL fixup that clears pme_support comes too
late: bridge_d3 has already been computed from the advertised value.

Add a no_pme_d3 bit that an EARLY fixup can set, and have
pci_pm_init() drop the D3hot and D3cold bits when it reads PME_Support
for a device that has it set.

Suggested-by: Lukas Wunner <lukas@wunner.de>
Cc: stable@vger.kernel.org # 7.3.x
Co-developed-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Aviv Bakal <avivb@amazon.com>
---
 drivers/pci/pci.c   | 2 ++
 include/linux/pci.h | 1 +
 2 files changed, 3 insertions(+)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 20eedbce0029..77c5f6da5d9a 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3268,6 +3268,8 @@ void pci_pm_init(struct pci_dev *dev)
 	}
 
 	pmc &= PCI_PM_CAP_PME_MASK;
+	if (dev->no_pme_d3)
+		pmc &= ~(PCI_PM_CAP_PME_D3hot | PCI_PM_CAP_PME_D3cold);
 	if (pmc) {
 		pci_info(dev, "PME# supported from%s%s%s%s%s\n",
 			 (pmc & PCI_PM_CAP_PME_D0) ? " D0" : "",
diff --git a/include/linux/pci.h b/include/linux/pci.h
index aa3765a20a96..fefc82ef8d0b 100644
--- a/include/linux/pci.h
+++ b/include/linux/pci.h
@@ -419,6 +419,7 @@ struct pci_dev {
 	unsigned int	d2_support:1;	/* Low power state D2 is supported */
 	unsigned int	no_d1d2:1;	/* D1 and D2 are forbidden */
 	unsigned int	no_d3cold:1;	/* D3cold is forbidden */
+	unsigned int	no_pme_d3:1;	/* PME from D3hot/D3cold doesn't work */
 	unsigned int	bridge_d3:1;	/* Allow D3 for bridge */
 	unsigned int	d3cold_allowed:1;	/* D3cold is allowed by user */
 	unsigned int	mmio_always_on:1;	/* Disallow turning off io/mem
-- 
2.50.1

