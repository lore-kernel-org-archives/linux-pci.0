Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.246.1.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422689;
	b=BTb4FATi0SFNTJGj5ZSaBOlr/fWG55YG+1Xol6ysu2Xt5TVRbJGqKxVoYDBG3W/6ccFa
	 DZrR8djoVk7GGzjqwEt41iI7tWtG+pB1OJ/L6e8SnZ6Oid3YJiiTvuNLNegTBmdwg/8tr
	 zg+y6jWYBVCbxgww6neRDKc6My8fJcOVtH+2YKPQrdJOZON3k8AAQbeb0SmTiYuHsFCjI
	 nC+Eyf9oqevQD2gwxhvjd0r4eZ0zjlKNseAFb8S9PlpdNSpcAGVHvLNcFbhKxNx5SEyDf
	 8WF77QN2cxtC7SAOSJUvmjdWXyLQdRr0ORkHEzAX5LJMPHxLgZ/IQgS6LhOSfih3agA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=CuscwB6EAnZkA3/5K+ppw8J30Hdo0kQ/r02kiGw/zk0=;
	b=n8rtp/OjGhqKf5n4Y0BGx1U036vJUCyaxwE3SwXXJKtNuasgIBhVlIQIVMncqgvmGAm8
	 BY8zqeRgh4HluXYaAtrsDIIrwy7kes7pCmzaZ6WN01SJkkj9IuOJ2dCA+V/CEfUiz9LB3
	 hrZvVTSACbhGtzHIGU1Yn1DXXR24qUuY7ALs+PykUlx0ZSmGR/RqTUsdStGRb9kESbN4q
	 dZfV3aJJROAIKdfttVgB2I8szvKd1Vx/05Q8RMrBYxIJw9l6s92bWQPLIKtK/QFJDN/pS
	 r2rtvH0ceXlRNLPh5J9cLl0hhtzgkgZcXXAH8wdgphY+4LOgkcquix9ESBK0UQACKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UKSeDEqI;
	arc=none smtp.remote-ip=44.246.1.125
Received: from pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.246.1.125])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 597C9606A685;
	Wed, 16 Dec 2026 12:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 597C9606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=UKSeDEqI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797422689; x=1828958689;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=CuscwB6EAnZkA3/5K+ppw8J30Hdo0kQ/r02kiGw/zk0=;
  b=UKSeDEqIJTd2js64Eaxa9lUi05Z+tdULgqPMxufRKERz762/0P+lkQcU
   MDRc/h8fOQXoCaUEMHG2aJ7wdz+7KwaV164FB2Q9ssGahnqJelqwdZVrD
   3AOk0DgBUAFEFltood4sjJP2rDi1BbYLhgVLZVKvXYLxeVDJ6yHgrhDc0
   d1fWHAQ4QPrTkK+3N0FAWfTBba+ntjNHg7uSDuTc3MUdutbIE1OSSYR47
   qmO9Lc1xRVfG1qdlFXGcVK6Fxj1TUlFBPeaECrzJLBpafah3OFG4dWbSR
   rTgm4SBKymip2UCQEiVFX6etb3Z4pa0ZvR7q1xxDAfdqyOAAHvm3ps5S8
   Q==;
X-CSE-ConnectionGUID: /Ljx/F6wS4SUgEAW4MIBLA==
X-CSE-MsgGUID: wHStsKIQSqukKVfk+tdfqg==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37131174"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-002.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 12:04:47 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:18508]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id 3e368e8c-f0b2-450d-a432-0396acf7e85c; Wed, 16 Dec 2026 12:04:46 +0000 (UTC)
X-Farcaster-Flow-ID: 3e368e8c-f0b2-450d-a432-0396acf7e85c
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:46 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 12:04:44 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, "Lukas
 Wunner" <lukas@wunner.de>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v3 1/3] PCI/PM: Keep hotplug ports out of D3 if they can't signal PME from D3hot
Date: Wed, 16 Dec 2026 14:04:34 +0200
Message-ID: <20261216120436.3025160-2-avivb@amazon.com>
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

On runtime suspend pciehp masks the hotplug interrupt and relies on
PME to resume the port on a slot event. pci_bridge_d3_possible() does
not check whether the port can signal PME from D3hot, so a port that
cannot is not resumed by slot events.

Return false from pci_bridge_d3_possible() for such native hotplug
ports. pci_pm_init() computes bridge_d3 before it reads PME_Support,
so move that assignment after dev->pme_support is set.

Fixes: d4c79b63d82d ("PCI: Allow D3 for native hotplug-capable Root Ports on non-x86 platforms")
Cc: stable@vger.kernel.org # 7.3.x
Co-developed-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Zeev Zilberman <zeev@amazon.com>
Signed-off-by: Aviv Bakal <avivb@amazon.com>
---
 drivers/pci/pci.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..20eedbce0029 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -3077,6 +3077,14 @@ bool pci_bridge_d3_possible(struct pci_dev *bridge)
 		if (platform_pci_bridge_d3(bridge))
 			return true;
 
+		/*
+		 * pciehp masks the hotplug interrupt on runtime suspend and
+		 * relies on PME to resume the port on a slot event. A port
+		 * that cannot signal PME from D3hot is not resumed.
+		 */
+		if (bridge->is_pciehp && !pci_pme_capable(bridge, PCI_D3hot))
+			return false;
+
 		/*
 		 * Hotplug ports handled natively by the OS on x86 platforms
 		 * were not validated by vendors for runtime D3 at least until
@@ -3243,7 +3251,6 @@ void pci_pm_init(struct pci_dev *dev)
 	dev->pm_cap = pm;
 	dev->d3hot_delay = PCI_PM_D3HOT_WAIT;
 	dev->d3cold_delay = PCI_PM_D3COLD_WAIT;
-	dev->bridge_d3 = pci_bridge_d3_possible(dev);
 	dev->d3cold_allowed = true;
 
 	dev->d1_support = false;
@@ -3279,6 +3286,9 @@ void pci_pm_init(struct pci_dev *dev)
 		pci_pme_active(dev, false);
 	}
 
+	/* pci_bridge_d3_possible() looks at pme_support */
+	dev->bridge_d3 = pci_bridge_d3_possible(dev);
+
 poweron:
 	pci_update_current_state(dev, PCI_UNKNOWN);
 	if (dev->current_state == PCI_D0) {
-- 
2.50.1

