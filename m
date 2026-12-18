Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.245.243.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601551;
	b=ozAqFsSTRpFqIZX5q4Fc3I6FraHHjc1xvTdMgsDNpmV03s1jj/kcdnuepc0tRBH3SGzv
	 hTiCt4f6foHTvQrasEn5I+xSUn3WHxaMwAqcAH2pHhgTws7HHNAEqNhA//UXKVLRkQY0Z
	 V9jZHDPRjGZYJPFl7eMYG88azw8RlXMQj8iAAnI4pbyzT20qdF/L/FPQGXbgkx3wnbTAV
	 yxA9sxuCXpBSVqrEA3kF1PcWZurO2aA6cdIjIuhtSJNKkRDXeX3sshyDh65++vhkpeJIn
	 WdEn1SYe0rsd41FPB9HmcbhxqRGdK9jGGMbgrp94vN7lBUBWtnSx7n4X7y++DlDLm2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601551;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=35E48EyAgYdnWyz7NtGaS5EM+Rdm4+OKDB39w9oqaqk=;
	b=wTM/xy5QFsw1qYLt7cN7Dv7sFdpHxUh2ItewTYak3XFSKuikU8kDyWp0AtiyxKcc83g6
	 KT1z1vBcRmkNRdmCrqcYNQq4uWufdDQ2DG4YmzTvvddQz7HooZIDLRPyw+43jLDSEtMVv
	 6cGDU1EvLPMHvU/77AuxIGjOlosN/lHN4jEwcjC1BOUvCEhwoTBXr4MmAH9CjvOthn9wa
	 eCC/3uUTN92INQzXMRe+uDfctOrc6iz2KYdCAwJjEO3jbGHAsOitf0dYvjFkk58ijechT
	 D+Li9KCtP4TjjIz2pVPWNFfOzOcRT02EbgOHxBb/4e95sFQD/ZxXNkJ3w4P6OtXIygw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ltCqisZ+;
	arc=none smtp.remote-ip=44.245.243.92
Received: from pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com [44.245.243.92])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBFF606A32D;
	Fri, 18 Dec 2026 13:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=ltCqisZ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797601551; x=1829137551;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=35E48EyAgYdnWyz7NtGaS5EM+Rdm4+OKDB39w9oqaqk=;
  b=ltCqisZ+Yol/tHgjdpTLOPlIcTJ52aGxRkk8KzVgfdGg2roFIzWR2uLB
   10naMnHJ/x2O/dUJC/OFgJh+MqzvxoULTrEmz7hUF670WRwAjA0yN36m1
   Qq5I8m0Mw2i+1pigvByTbrz8LgZSF7ca2i3BhFbV1K2Tuv+gxgJ6bA9EB
   i4+428e+b9rvpFE2TFPCO6/yBNLyqedhzmFkPtWDlYdh+BWrwzdIOAjGy
   tc9hK1ReAAYiYAL5E3yPIwMY/EqVEeE4k5fRbIram6v2OZvRBwLrRIbpT
   /bMEkht6BeTtAn8PGhNCxvJreB4zgWYfcBQONTA+rYtgclbdUo1hI1IsR
   g==;
X-CSE-ConnectionGUID: 7wtU5S/iTxSgXmUMKkM2Sg==
X-CSE-MsgGUID: m1Mf1mT4TJmWYagsW66i+g==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="36887594"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-001.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:45:48 +0000
Received: from EX19MTAUWC001.ant.amazon.com [205.251.233.105:17531]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.51.75:2525] with esmtp (Farcaster)
 id 64931a0f-5a8a-407e-b75e-a1c5fb6dab11; Fri, 18 Dec 2026 13:45:48 +0000 (UTC)
X-Farcaster-Flow-ID: 64931a0f-5a8a-407e-b75e-a1c5fb6dab11
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWC001.ant.amazon.com (10.250.64.174) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 13:45:48 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Fri, 18 Dec 2026
 13:45:46 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v2 2/2] PCI: pciehp: Remove devices below a slot whose power control reads off
Date: Fri, 18 Dec 2026 15:45:01 +0200
Message-ID: <20261218134501.3198-3-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218134501.3198-1-sieberf@amazon.com>
References: <20261218134501.3198-1-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWA004.ant.amazon.com (10.13.139.19) To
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
remove them as for a slot that reads powered on.  The same applies to a
port that no longer responds, whose Slot Control reads all ones, which
decodes as power off.

Link: https://lore.kernel.org/all/20261217131140.84093-1-sieberf@amazon.com/
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
---
 drivers/pci/hotplug/pciehp_ctrl.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_ctrl.c b/drivers/pci/hotplug/pciehp_ctrl.c
index 7805f697a02ce..566759f220476 100644
--- a/drivers/pci/hotplug/pciehp_ctrl.c
+++ b/drivers/pci/hotplug/pciehp_ctrl.c
@@ -360,14 +360,26 @@ static int pciehp_enable_slot(struct controller *ctrl)
 
 static int __pciehp_disable_slot(struct controller *ctrl, bool safe_removal)
 {
+	struct pci_bus *parent = ctrl->pcie->port->subordinate;
 	u8 getstatus = 0;
+	bool empty;
 
 	if (POWER_CTRL(ctrl)) {
 		pciehp_get_power_status(ctrl, &getstatus);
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

