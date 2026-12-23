Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.34.181.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038246;
	b=ArLhFaGsqeRokTV9LCahctmy+wZ7BmPTmPo4s1DzTuWkRg0FaQYjLPPnMX+LgAghhUN3
	 n2rGRp2ooF0JSsMHSCV37z58X7/gnlhyblO74PKIGsggYVL5/CPXQo9gEL4M8Uww/Mr9u
	 FaSZhSjoi1VsVp1NViaLxth2SGALh+NMSabbXHoEGxtuUOVx+fZM4Tb3uZeePL1Bu/SJ/
	 WZ9nD1bxBxGq/pNUaOGDqjBnZzwQs9X/vh5/VCvmwVKM4kT4FPU94LjQK6FXipnbI+zvt
	 v0GBW+N4Igbks93M3DIDhjVukCuv1s2RXDICDSBRRiuen+H73KXPoyE6+XqoAScjrfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038246;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=ULtuHcyOXy59iaCvoCcHV5OJcpAe5NtwvQdw89+L3o0=;
	b=sitjnlXaxGz/9mHEoQaaQC+++jmw1uge3/LPTpstfUxQCU5d9atxPXyDNBNtkGXkkhBx
	 lM4JFrSwfXi2GUj9GwDD0IEhcenYoFd8NtbZHnoeiwZgF0EEg/v2yUYKpXvZ8Z1YdtFbM
	 dNyACMWrwv3kqW40amVXp+VHoXQbOUrDRNMUCQjJa5YkC2BE4wx/0R/iLg6GFN92oP9di
	 4klPxD6JZ4gQmwb6Jp8raFXoHbJXn47ovIOuJVjeZ/3UeiORFxS5Qmg3vhso1UQJuyIVf
	 kGPqJPo3dD49DzWxroPpPfDbSaWBy/YS/VH7Wjk3SXhEcinKg0mSBv/2ZWzyH/mvuJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fvRgHZK7;
	arc=none smtp.remote-ip=52.34.181.151
Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A5B0606A31A;
	Wed, 23 Dec 2026 15:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A5B0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=fvRgHZK7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1798038246; x=1829574246;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=ULtuHcyOXy59iaCvoCcHV5OJcpAe5NtwvQdw89+L3o0=;
  b=fvRgHZK7hcmgzLm/oShin4vd+qbTU+FlOjBp4CAaaib47qyuCGZ95rbV
   Q68l2geM933Y8gYmuRUHheNamkwWEEwoOKxIQhHYvGhlDXAiYiLII7+ih
   rPrn22Q3YMA8qUh1VxzyWSJx7PpugMKFcabRP9Fjc189+MMOEC5PfiOEd
   ImFVF/dZOcNL4dYMeXv1g6mVbjWNv/GSoRGtWRetCdO/wmI/2/jif1SbH
   Av3Lpv2T0Nfzop5gSwBC6hnY0Fn2rmw89zrqgOJ6PCbN1YP/ZyuEXmVAY
   wU4gSD3JfOiytSHy4Ax7ZOsPqXJlnXM+ukGb+d2V4wF2LzUFQrvWTUpoM
   A==;
X-CSE-ConnectionGUID: KUfWtk3+TQ6+x8n90aII8w==
X-CSE-MsgGUID: qitTE4tCQzqUHo43bmIpQg==
X-IronPort-AV: E=Sophos;i="6.29,122,1794873600"; 
   d="scan'208";a="37788578"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 15:04:03 +0000
Received: from EX19MTAUWA002.ant.amazon.com [205.251.233.234:25743]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.28.70:2525] with esmtp (Farcaster)
 id 630d5d77-2bd4-432a-bcee-c2cdfd92a251; Wed, 23 Dec 2026 15:04:03 +0000 (UTC)
X-Farcaster-Flow-ID: 630d5d77-2bd4-432a-bcee-c2cdfd92a251
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWA002.ant.amazon.com (10.250.64.202) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 23 Dec 2026 15:04:03 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.58; Wed, 23 Dec 2026
 15:04:01 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v4 1/3] PCI: pciehp: Power on an occupied slot whose power control reads off
Date: Wed, 23 Dec 2026 17:03:35 +0200
Message-ID: <20261223150337.65562-2-sieberf@amazon.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223150337.65562-1-sieberf@amazon.com>
References: <20261223150337.65562-1-sieberf@amazon.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ClientProxiedBy: EX19D031UWA003.ant.amazon.com (10.13.139.47) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit

pcie_init() derives the slot state from enumeration: a slot with a
device below it starts in ON_STATE.  Power Controller Control is not
consulted, although it has no defined default value and system firmware
or the OS is responsible for initializing it (PCIe r5.0, sec 7.5.3.10).
A populated slot handed over with it set to off thus keeps a working
device while reading powered off, with the power indicator off.

A virtualized platform has been seen handing over a populated slot with
power control off; this change makes the driver robust against any
platform that does so.

At probe, turn on power and the power indicator if the slot is in
ON_STATE, occupied and its MRL closed, but reads power off.  A port
that reads all ones is not occupied and is left alone.  Then clear the
presence and link changes the write may have latched, so they aren't
taken for a surprise removal once notifications are enabled.

Link: https://lore.kernel.org/all/20261217131140.84093-1-sieberf@amazon.com/
Signed-off-by: Fernand Sieber <sieberf@amazon.com>
Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
---
 drivers/pci/hotplug/pciehp_hpc.c | 34 +++++++++++++++++++++++++++++---
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/pci/hotplug/pciehp_hpc.c b/drivers/pci/hotplug/pciehp_hpc.c
index 4c62140a3cb44..3bb4d882f5164 100644
--- a/drivers/pci/hotplug/pciehp_hpc.c
+++ b/drivers/pci/hotplug/pciehp_hpc.c
@@ -423,6 +423,15 @@ void pciehp_get_latch_status(struct controller *ctrl, u8 *status)
 	*status = !!(slot_status & PCI_EXP_SLTSTA_MRLSS);
 }
 
+static bool pciehp_latch_open(struct controller *ctrl)
+{
+	u8 latch_open = 0;
+
+	if (MRL_SENS(ctrl))
+		pciehp_get_latch_status(ctrl, &latch_open);
+	return latch_open;
+}
+
 /**
  * pciehp_card_present() - Is the card present
  * @ctrl: PCIe hotplug controller
@@ -1008,6 +1017,7 @@ struct controller *pcie_init(struct pcie_device *dev)
 	struct controller *ctrl;
 	u32 slot_cap, slot_cap2;
 	u8 poweron;
+	int occupied;
 	struct pci_dev *pdev = dev->port;
 	struct pci_bus *subordinate = pdev->subordinate;
 
@@ -1074,14 +1084,32 @@ struct controller *pcie_init(struct pcie_device *dev)
 		pdev->broken_cmd_compl ? " (with Cmd Compl erratum)" : "");
 
 	/*
-	 * If empty slot's power status is on, turn power off.  The IRQ isn't
-	 * requested yet, so avoid triggering a notification with this command.
+	 * If empty slot's power status is on, turn power off.  If a device was
+	 * enumerated below an occupied slot with a closed latch but the slot's
+	 * power status is off, turn power on so that Power Controller Control
+	 * agrees with ctrl->state.  The IRQ isn't requested yet, so avoid
+	 * triggering a notification with these commands, and discard any
+	 * presence or link change that turning power on may have latched.
 	 */
 	if (POWER_CTRL(ctrl)) {
 		pciehp_get_power_status(ctrl, &poweron);
-		if (!pciehp_card_present_or_link_active(ctrl) && poweron) {
+		occupied = pciehp_card_present_or_link_active(ctrl);
+		if (!occupied && poweron) {
 			pcie_disable_notification(ctrl);
 			pciehp_power_off_slot(ctrl);
+		} else if (ctrl->state == ON_STATE && occupied > 0 &&
+			   !poweron && !pciehp_latch_open(ctrl)) {
+			u16 cmd = PCI_EXP_SLTCTL_PWR_ON, mask = PCI_EXP_SLTCTL_PCC;
+
+			if (PWR_LED(ctrl)) {
+				cmd |= PCI_EXP_SLTCTL_PWR_IND_ON;
+				mask |= PCI_EXP_SLTCTL_PIC;
+			}
+			ctrl_info(ctrl, "Slot #%d: Device present but power off, turning power on\n",
+				  PSN(ctrl));
+			pcie_disable_notification(ctrl);
+			pcie_write_cmd(ctrl, cmd, mask);
+			pcie_clear_hotplug_events(ctrl);
 		}
 	}
 
-- 
2.47.3




Amazon Development Centre (South Africa) (Proprietary) Limited
29 Gogosoa Street, Observatory, Cape Town, Western Cape, 7925, South Africa
Registration Number: 2004 / 034463 / 07

