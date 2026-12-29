Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798529348;
	b=TdnSvmG8aC4L2QtwhHD0Fb688j0j8jYyUrVSatYifMEp4apiOH+xipePy5LaH9OC0hBx
	 rA7oao/QiGz68B2PQ8fQRfyXFkxU2QxY2TNPl7Nf51iGLMZcGeUc0DBSIUhlydmq7shYP
	 epVpvx5fkiImlepZAzuW1mVbNFO0Y2VYk/I7wyYxg4h2ElGV81nj3jHt1zkImDRFzieMP
	 keyWi68kEREYporctkXHyJcd/SbUYox+pzg60AZDLtQLysUMReC8EANiXhEYoQInlYbM+
	 VQY+CzJCDIuRMrRORakBRKtx6KcHJDKgLWdCtdfiI12NpGTH/icN+ktXdddiSS89yzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529348;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=6+qpFqpQmcoBx8tqFSGmaU+7W9heePBpfK+U4MOSvmU=;
	b=KluBzzUSpaHNut0BhmWnhORnVpFm6ahzPsOrFWouIEIjuf9ydk9TaFlhoCm79+qENZk/
	 ZfgM4ljkdoE2ImvIq/EWlIMX7SQCaG5a/tDnCPxgB+pAOwQ3wYTRffc346LjXTZII4Qx1
	 ciu9tcSWWVF0tWRXsY2yfmnQbAc1JHXDW5nHtxWNU08fCSnTQzT4Fgx3DJinqzQBqGUGP
	 pHhQnRZHRH9wwCP3dlacl72cbYDbtiWVq+REGS1qdr+xW3uMEO321FrLBxRT/wTrT8ARm
	 B/VJYoz1QQ10t93lhVxgY6mypmkcMgSWEdTorrwU3zOYmx4+17nSykH6AnbBueQU9GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=e33IgMAB;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EC0606A682;
	Tue, 29 Dec 2026 07:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3EC0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=e33IgMAB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798529347; x=1830065347;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=6+qpFqpQmcoBx8tqFSGmaU+7W9heePBpfK+U4MOSvmU=;
  b=e33IgMAB3yNTd3hkcsLKn8CERwcfF+46/8s9V04PfHPhEBZFqhAqlSaN
   G8jbiBkRL6e0d/aeNRAwnUgKCx3Zea08qXiKJjX88KiL4yc0JZKQCAhCR
   Ao4Ts0k/IILjJ9DfZ/b9sHowTesEypSHxhqjbafr8xwfpug42b8v797xj
   o8x7Ytf8kf1czwrJsXsCPpV0eMqc71wVkIOOWNHRZ53IDtzviAf4GT2hW
   BMShq5WOLlXg93BLJL5hD8+pDGi0/5iRoZweALAQy8VxYEazcw5XiblXV
   ol2/owubDQjKE3Ca+x9sDWd9c8+5rHVMxsKT0lNTvM/evCpFnkMxLN0aV
   Q==;
X-CSE-ConnectionGUID: 6LlXAmCeQFCNOBrqEqOHHw==
X-CSE-MsgGUID: Ll0/r2hrS9GJ8nUqLbMhsw==
X-IronPort-AV: E=Sophos;i="6.29,133,1794873600"; 
   d="scan'208";a="38313689"
Received: from ip-10-5-12-219.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.12.219])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 07:29:05 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:21031]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.39.158:2525] with esmtp (Farcaster)
 id 0ed3dd9e-eaa0-443a-9c70-787d36e91aae; Tue, 29 Dec 2026 07:29:05 +0000 (UTC)
X-Farcaster-Flow-ID: 0ed3dd9e-eaa0-443a-9c70-787d36e91aae
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 07:29:04 +0000
Received: from dev-dsk-avivb-1a-8cc559d6.eu-west-1.amazon.com (172.19.102.34)
 by EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58;
 Tue, 29 Dec 2026 07:29:03 +0000
From: Aviv Bakal <avivb@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, "Lukas
 Wunner" <lukas@wunner.de>, Kuppuswamy Sathyanarayanan
	<sathyanarayanan.kuppuswamy@linux.intel.com>, Bjoern Doebel
	<doebel@amazon.de>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, Zeev Zilberman <zeev@amazon.com>,
	<stable@vger.kernel.org>
Subject: [PATCH v4 1/2] PCI/PM: Keep hotplug ports out of D3 if they can't signal PME from D3hot
Date: Tue, 29 Dec 2026 09:28:53 +0200
Message-ID: <20261229072854.2096869-2-avivb@amazon.com>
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
 drivers/pci/pci.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 7c6f2aba8144..495f84673d11 100644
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
@@ -3279,6 +3286,8 @@ void pci_pm_init(struct pci_dev *dev)
 		pci_pme_active(dev, false);
 	}
 
+	dev->bridge_d3 = pci_bridge_d3_possible(dev);
+
 poweron:
 	pci_update_current_state(dev, PCI_UNKNOWN);
 	if (dev->current_state == PCI_D0) {
-- 
2.50.1

