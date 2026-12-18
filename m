Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=35.155.198.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601532;
	b=IGE0SNRNGZf4vQP/q1wtQ+GAFNdRVQREqaGHtl4flqi6WCazzI4UjkrOj5wrbvnfYFSc
	 5kjJfztHp+p5Dc6UVbex7WR5E4vzIaEW35NrQLC4LLy6QNMxieWuVMYKVa1yl14IZKzv3
	 MYwe2uuBDu51eiVsayouzY8Uo6RsDbOo+zqIaPWw1c9XU3TKqMcilP8y4DfbObtVHcTk3
	 CEFIeQophwYUQjN2Eu9mans4BthtudwTF31NJYjwhoitOcZA5ackeJyUf/7LdMZ9rfQnB
	 TH15qrLBeufGm1tiYk60o5Lqs6qIm6o3tHA0v6haWw1vGBQi/88zDrqy2R46+5HWqww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601532;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:X-Originating-IP:X-ClientProxiedBy:Content-Type:
	 Content-Transfer-Encoding;
	bh=JR+2ByXb1P9NHN1ZU8kLPF31upWKlJ8vux42XGwEHag=;
	b=ID9URFhw7F95RHjd4IamYRPc1rgjcETBSH5vtuO29S9BCqge7wQ1oE+97Wa/aY+zog44
	 WCmJehyY5HbXCmqTtkXEXjuUqKYizh0F++UIMoYroHhBE7UeXfhags/90Dc9BmEDRezYJ
	 gFoBn+2jWA+N8iW8Yz39LqW2+M31MkQ2PM4B2BCkvcK9rTzXzZNP2tD2DoI99ElH2zhXL
	 jVcJkbNKryy1JyifRw21jszdYnCMgGV6ml8L8pySkhQlxHpwt34uUye5JhTCnIy1GC0XQ
	 E6pJWTheHGwB6YKJyVWdrBiLKR1O1UcisRBA5EPrWZnDTx7gjRJmqB+WFhRnYg+qp7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.com;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=q7Fjzelo;
	arc=none smtp.remote-ip=35.155.198.111
Received: from pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com [35.155.198.111])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F41E606A32F;
	Fri, 18 Dec 2026 13:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F41E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=q7Fjzelo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797601532; x=1829137532;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=JR+2ByXb1P9NHN1ZU8kLPF31upWKlJ8vux42XGwEHag=;
  b=q7FjzeloHjd0rds5NVzIOYcztgZ3HJNiAK8JjKAaF+wpvK5e51bGW78t
   4Nxto19ptB7B0peCiRD6Fva/xGAg1OlM92RVqYaxvJ7WtokrwBCTVd+zf
   VjJtDCRBEs4FXzW2W09HyMFqEJlj3tBHuaqqioNixyFkD9LH8dEgAfyNz
   JfCX0S/yHTAqIiFCPK9ciomJL53R3xnnLVIHsZ5Z+odSJD+SA2WBWH3ip
   FRZquGTpEw2vuCnPRNJ4/k5dQh4YwOtBXxkybjTmQadjhvuM7ja/auSBU
   GIykc83uZbLAOa6GSt1adhO1a4jequ6eoJn1pPMLxnupPE5Fo5EOj+COt
   A==;
X-CSE-ConnectionGUID: uKt3zFXDQgqXKV1tf0vYEA==
X-CSE-MsgGUID: ThqInG2ER/qgr1r1jBysZA==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37292240"
Received: from ip-10-5-6-203.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.6.203])
  by internal-pdx-out-009.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 13:45:30 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:22567]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.40.20:2525] with esmtp (Farcaster)
 id d008b540-95f4-47ca-8766-f757783eb11a; Fri, 18 Dec 2026 13:45:30 +0000 (UTC)
X-Farcaster-Flow-ID: d008b540-95f4-47ca-8766-f757783eb11a
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 13:45:29 +0000
Received: from dev-dsk-sieberf-metal-1a-7543e84d.eu-west-1.amazon.com
 (172.19.116.227) by EX19D001UWA001.ant.amazon.com (10.13.138.214) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57; Fri, 18 Dec 2026
 13:45:27 +0000
From: Fernand Sieber <sieberf@amazon.com>
To: Bjorn Helgaas <bhelgaas@google.com>
CC: Lukas Wunner <lukas@wunner.de>, =?UTF-8?q?Ilpo=20J=C3=A4rvinen?=
	<ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>,
	Priyank Rathod <rathodpriyank@google.com>, <linux-pci@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <nh-open-source@amazon.com>, "Hendrik
 Borghorst" <hborghor@amazon.de>, Fernand Sieber <sieberf@amazon.com>
Subject: [PATCH v2 1/2] PCI: pciehp: Power on an occupied slot whose power control reads off
Date: Fri, 18 Dec 2026 15:45:00 +0200
Message-ID: <20261218134501.3198-2-sieberf@amazon.com>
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
X-ClientProxiedBy: EX19D031UWA001.ant.amazon.com (10.13.139.88) To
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

