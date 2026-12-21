Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.42.203.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868477;
	b=AGj8r3nUwikTqM8mqdtCfNXfLL/mUAS5tScPB9OlCmftaLSwuf9vhjv0d+5X1/o8Zm/K
	 ho1+d2V5n4Zupsm+qWt129JR92+B4JubawM6LEzmimjyij+/ccVZxQ0s7U1V69S7nFa+y
	 H0Q7ODiXaI3FquYB2XXYL2/5RjqwqPwm/9nrrrjxA1HrNJ9C9KrhlLQfnSetV5ewKNkQE
	 74KrZBhWm/TT04nJLBuvqXqzL6UdOJhouwDPQGRgKj/GIyv6AWUq/dHjGOmrXMDjd5Ye/
	 ANyhWA0r8bytZd5WohTkMst+rOTiVqQYP93xZssNUzKaKJ3cZFtUg3IS+4ygx3eO3fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868477;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y4NSQ38hkKPaQEu5MQQ7ksi9LphmxfSoLUoAHTu7xS4=;
	b=RvLOpEYeLmopcahmGh7YnxQ2003F5lpG566QMdEuilAmz4ylkvsPCRJmSVfFAYa6mr0O
	 tBaMOLW8ltKZKC3sFfOjE34He//8v0FYZaYxYYA9hG2K65jsIx3OPrPljF0gOET/2M8MQ
	 0WDn0dW3TdMW2kOq1rdYQecOaltBB9DnrmbUFVFOPLnsiljGhmfWS5yid00j+OMXcneAu
	 QaUnsSgznSm9O96qhfg8S57Pi3DDnzLRArNRb8GMeS9TZca+BMXm77IGJD8wQC7hs/M74
	 9OlT6liTxj1G7PD7iu5fBm9DRaRKtUhsootpcQGXQH7HlqiL86jATq7HkmHjQzzFvOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=c5DAJ1Ev;
	arc=none smtp.remote-ip=52.42.203.116
Received: from pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.42.203.116])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D64606A31A;
	Mon, 21 Dec 2026 15:54:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=c5DAJ1Ev
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797868477; x=1829404477;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Y4NSQ38hkKPaQEu5MQQ7ksi9LphmxfSoLUoAHTu7xS4=;
  b=c5DAJ1EvImxzQJ57THv8VdyBBk6f9DoFF8oKhAMYjRVGqtRItYhW5gAZ
   03BsCILzH9cEOww3yQri0S2JmpkalviooXS9dA2i0d4mjCicklUbbXQWC
   60atOWyZZTWPrzq/A3+bEZgX5AaMerHDZwAACR/iDyrWTD7I6j9cyejlf
   3TC3Yaxp8u6lwNVo1+PdVxvDf3/8PnQsy7hZq1jbaFI6C7u63w3lvKlsG
   cbkBMrTudmpW3hRLWvd0rEHch3XcuxJAyNskw6h+p9QmTNHWT14wkgyRL
   joEzu9Irr9GiGe8qNkaGkwBWSNVqDFrh1+0htOp0lkODdTVN+X9VW5gR6
   A==;
X-CSE-ConnectionGUID: Scv1pK2HT6exqazye6YtpQ==
X-CSE-MsgGUID: ugeDKvcyRfWeNnd1rDFPrg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794873600"; 
   d="scan'208";a="37631148"
Received: from ip-10-5-0-115.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.0.115])
  by internal-pdx-out-008.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 15:54:36 +0000
Received: from EX19MTAUWA001.ant.amazon.com [205.251.233.182:4075]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.10.47:2525] with esmtp (Farcaster)
 id fa53db6f-6767-4d3c-8f6a-6c6848d59208; Mon, 21 Dec 2026 15:54:36 +0000 (UTC)
X-Farcaster-Flow-ID: fa53db6f-6767-4d3c-8f6a-6c6848d59208
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA001.ant.amazon.com (10.250.64.218) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Mon, 21 Dec 2026 15:54:36 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Mon, 21 Dec 2026
 15:54:34 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v3 3/3] PCI: pciehp: Remove devices below a slot whose power control reads off
Date: Mon, 21 Dec 2026 17:53:32 +0200
Message-ID: <20261221155332.92609-4-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261221155332.92609-1-sieberf@amazon.com>
References: <20261221155332.92609-1-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

__pciehp_disable_slot() returns early when Power Controller Control
reads off, on the assumption that nothing is enumerated below a slot
without power.  Power Controller Control only reflects the last value
written, so the assumption fails when the platform hands over a
populated slot with it set to off.  A removal request, whether from the
Attention Button, sysfs or a presence or link change, then logs
"Already disabled" and leaves the devices bound, and
pciehp_disable_slot() still moves the slot to OFF_STATE.  The driver
keeps a device that may be gone, and I/O to it doesn't complete.

Skip the early return while devices are enumerated below the slot, and
remove them as for a slot that reads powered on.

Link: https://lore.kernel.org/all/20261218134501.3198-1-sieberf@amazon.com/
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
---
 drivers/pci/hotplug/pciehp_ctrl.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pciehp_ctrl.c
index 780dd864e557b..0b7b9773041ef 100644
--- a/drivers/pci/hotplug/pciehp_ctrl.c
+++ b/drivers/pci/hotplug/pciehp_ctrl.c
@@ -363,17 +363,29 @@ static int pciehp_enable_slot(struct controller *ctrl)
 
 static int __pciehp_disable_slot(struct controller *ctrl, bool safe_removal)
 {
+	struct pci_bus *parent = ctrl->pcie->port->subordinate;
 	u8 getstatus = 0;
 	int ret;
+	bool empty;
 
 	if (POWER_CTRL(ctrl)) {
 		ret = pciehp_get_power_status(ctrl, &getstatus);
 		if (ret)
 			return ret;
 		if (!getstatus) {
-			ctrl_info(ctrl, "Slot(%s): Already disabled\n",
-				  slot_name(ctrl));
-			return -EINVAL;
+			/*
+			 * Power Controller Control only reflects the last
+			 * write, so devices may still be enumerated below a
+			 * slot that reads off.  Remove them nonetheless.
+			 */
+			down_read(&pci_bus_sem);
+			empty = list_empty(&parent->devices);
+			up_read(&pci_bus_sem);
+			if (empty) {
+				ctrl_info(ctrl, "Slot(%s): Already disabled\n",
+					  slot_name(ctrl));
+				return -EINVAL;
+			}
 		}
 	}
 
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

